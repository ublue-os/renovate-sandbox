#!/usr/bin/env bash

set -xeuo pipefail

# renovate: datasource=github-tags depName=bootc-dev/bootc
BOOTC_VERSION="v.1.17.4"

git clone --depth 1 --branch ${BOOTC_VERSION} "https://github.com/bootc-dev/bootc.git" .
 
make bin install-all DESTDIR=/output DISABLE_DOCS=1
