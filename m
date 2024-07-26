From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xev{d,e}: Fix darwin build
Date: Fri, 26 Jul 2024 14:53:35 +0000
Message-ID: <328422.r2202072607@nixpkgs.nixlore.dev>
In-Reply-To: <328422@nixpkgs.nixlore.dev>
References: <328422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328422#pullrequestreview-2202072607
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 328422` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  6 packages built:

- xevd
- xevd.dev
- xevd.lib
- xeve
- xeve.dev
- xeve.lib

Result of `nixpkgs-review pr 328422` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  14 packages built:

- ffmpeg_7-full
- ffmpeg_7-full.bin
- ffmpeg_7-full.data
- ffmpeg_7-full.dev
- ffmpeg_7-full.doc
- ffmpeg_7-full.lib
- ffmpeg_7-full.man
- handbrake
- xevd
- xevd.dev
- xevd.lib
- xeve
- xeve.dev
- xeve.lib

Result of `nixpkgs-review pr 328422` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages failed to build:

- xevd
- xevd.dev
- xevd.lib
- xeve
- xeve.dev
- xeve.lib

The `aarch64-linux` failure is odd:
```
-- Check for working C compiler: /nix/store/pxgjyjhzrqyjqgx4b4pqc5xc550agj1w-gcc-wrapper-13.3.0/bin/gcc
-- Check for working C compiler: /nix/store/pxgjyjhzrqyjqgx4b4pqc5xc550agj1w-gcc-wrapper-13.3.0/bin/gcc - broken
CMake Error at /nix/store/hyr25rm1gxiz04bbdvdk7a6291anq685-cmake-3.29.6/share/cmake-3.29/Modules/CMakeTestCCompiler.cmake:67 (message):
  The C compiler

    "/nix/store/pxgjyjhzrqyjqgx4b4pqc5xc550agj1w-gcc-wrapper-13.3.0/bin/gcc"

  is not able to compile a simple test program.

  It fails with the following output:

    Change Dir: '/build/source/build/CMakeFiles/CMakeScratch/TryCompile-Ny56VP'
    
    Run Build Command(s): /nix/store/hyr25rm1gxiz04bbdvdk7a6291anq685-cmake-3.29.6/bin/cmake -E env VERBOSE=1 /nix/store/70s3bcvm1fjrn9lkxzkihrngxm73y82j-gnumake-4.4.1/bin/make -f Makefile cmTC_15b1f/fast
    /nix/store/70s3bcvm1fjrn9lkxzkihrngxm73y82j-gnumake-4.4.1/bin/make  -f CMakeFiles/cmTC_15b1f.dir/build.make CMakeFiles/cmTC_15b1f.dir/build
    make[1]: Entering directory '/build/source/build/CMakeFiles/CMakeScratch/TryCompile-Ny56VP'
    Building C object CMakeFiles/cmTC_15b1f.dir/testCCompiler.c.o
    /nix/store/pxgjyjhzrqyjqgx4b4pqc5xc550agj1w-gcc-wrapper-13.3.0/bin/gcc   -flax-vector-conversions  -std=gnu99 -o CMakeFiles/cmTC_15b1f.dir/testCCompiler.c.o -c /build/source/build/CMakeFiles/CMakeScratch/TryCompile-Ny56VP/testCCompiler.c
    Linking C executable cmTC_15b1f
    /nix/store/hyr25rm1gxiz04bbdvdk7a6291anq685-cmake-3.29.6/bin/cmake -E cmake_link_script CMakeFiles/cmTC_15b1f.dir/link.txt --verbose=1
    /nix/store/pxgjyjhzrqyjqgx4b4pqc5xc550agj1w-gcc-wrapper-13.3.0/bin/gcc  -flax-vector-conversions  -static  CMakeFiles/cmTC_15b1f.dir/testCCompiler.c.o -o cmTC_15b1f
    /nix/store/1jbqn7z7rh2q23nda4r66hr601z0w753-binutils-2.42/bin/ld: cannot find -lm: No such file or directory
    /nix/store/1jbqn7z7rh2q23nda4r66hr601z0w753-binutils-2.42/bin/ld: cannot find -lc: No such file or directory
    collect2: error: ld returned 1 exit status
    make[1]: *** [CMakeFiles/cmTC_15b1f.dir/build.make:99: cmTC_15b1f] Error 1
    make[1]: Leaving directory '/build/source/build/CMakeFiles/CMakeScratch/TryCompile-Ny56VP'
    make: *** [Makefile:127: cmTC_15b1f/fast] Error 2
```
This is clearly an improvement on the status quo, so I’m happy to merge as‐is. But it seems like we won’t be able to flip it back on for non‐x86 Linux and it might have something to do with the `-lm` stuff. Have you tested this on `aarch64-darwin`?

About GitHub reviews: the UI is just bad in general, there’s no good option. I think i prefer rebasing in‐place except when there’s already a lot of changes in the PR and the fixup diff is clearly reviewable by itself.
