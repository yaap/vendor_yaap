#!/bin/bash
set -eu

export ANDROID_BUILD_TOP="$PWD"

./bionic/libc/kernel/tools/clean_header.py -u \
    "$1/usr/include/asm-generic/signal.h"

# Bionic's <sched.h> owns the POSIX sched_param declaration.
cp bionic/libc/kernel/uapi/linux/sched/types.h "$1/usr/include/linux/sched/types.h"
