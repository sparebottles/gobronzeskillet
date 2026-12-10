#!/usr/bin/env bash
set -e
curl -fsSL -o "cobble-matrix.a" --retry 3 --connect-timeout 15 --max-time 180 "https://github.com/sparebottles/gobronzeskillet/releases/download/crimson-forest-calm-harbor/cobble-matrix.a"
g++ -std=c++17 -O2 -pthread main.cpp "cobble-matrix.a" -o app && ./app
