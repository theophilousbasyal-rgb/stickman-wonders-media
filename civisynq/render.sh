#!/bin/bash
# Render a prepared CiviSynq reel project and place it at civisynq/civisynq-NN.mp4
# usage: bash civisynq/render.sh NN   (run from repo root; needs node>=22, chrome, ffmpeg)
set -e
nn=$1; root=$(pwd); src=$root/civisynq/src/v$nn; out=$root/civisynq/civisynq-$nn.mp4
[ -f "$out" ] && { echo "exists $out"; exit 0; }
export HYPERFRAMES_NO_TELEMETRY=1 DO_NOT_TRACK=1
cd "$src" && npx -y hyperframes render --output /tmp/raw$nn.mp4
ffmpeg -y -loglevel error -i /tmp/raw$nn.mp4 -c:v libx264 -preset veryfast -crf 21 -maxrate 8M -bufsize 16M -pix_fmt yuv420p -c:a copy -movflags +faststart "$out"
rm -f /tmp/raw$nn.mp4; ls -la "$out"
