From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xev{d,e}: Fix darwin build
Date: Tue, 23 Jul 2024 15:51:11 +0000
Message-ID: <328422.r2194388863@nixpkgs.nixlore.dev>
In-Reply-To: <328422@nixpkgs.nixlore.dev>
References: <328422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328422#pullrequestreview-2194388863
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The build is broken on `x86_64-linux`. I don’t know why, as I thought unknown warning parameters are meant to be ignored by default. Maybe we also need a `-Wno-error=something-something-unknown-warnings`, or to conditionalize on Clang.

## xeve

```
-- Check for working C compiler: /nix/store/kp2j7yn0wzwq5piy494r54dafrh83s6s-gcc-wrapper-13.3.0/bin/gcc
-- Check for working C compiler: /nix/store/kp2j7yn0wzwq5piy494r54dafrh83s6s-gcc-wrapper-13.3.0/bin/gcc - broken
[31mCMake Error at /nix/store/ll2b6cslly4v30im7qk34f9y21ziiz1i-cmake-3.29.6/share/cmake-3.29/Modules/CMakeTestCCompiler.cmake:67 (message):
  The C compiler

    "/nix/store/kp2j7yn0wzwq5piy494r54dafrh83s6s-gcc-wrapper-13.3.0/bin/gcc"

  is not able to compile a simple test program.

  It fails with the following output:

    Change Dir: '/build/source/build/CMakeFiles/CMakeScratch/TryCompile-E24bnB'
    
    Run Build Command(s): /nix/store/ll2b6cslly4v30im7qk34f9y21ziiz1i-cmake-3.29.6/bin/cmake -E env VERBOSE=1 /nix/store/m9288777y854d5k0xkxgacc8rslrhb8r-gnumake-4.4.1/bin/make -f Makefile cmTC_4b231/fast
    /nix/store/m9288777y854d5k0xkxgacc8rslrhb8r-gnumake-4.4.1/bin/make  -f CMakeFiles/cmTC_4b231.dir/build.make CMakeFiles/cmTC_4b231.dir/build
    make[1]: Entering directory '/build/source/build/CMakeFiles/CMakeScratch/TryCompile-E24bnB'
    Building C object CMakeFiles/cmTC_4b231.dir/testCCompiler.c.o
    /nix/store/kp2j7yn0wzwq5piy494r54dafrh83s6s-gcc-wrapper-13.3.0/bin/gcc    -o CMakeFiles/cmTC_4b231.dir/testCCompiler.c.o -c /build/source/build/CMakeFiles/CMakeScratch/TryCompile-E24bnB/testCCompiler.c
    cc1: error: '-Wno-error=for-loop-analysis': no option '-Wfor-loop-analysis'
    cc1: error: '-Wno-error=parentheses-equality': no option '-Wparentheses-equality'
    cc1: error: '-Wno-error=unknown-warning-option': no option '-Wunknown-warning-option'
    make[1]: *** [CMakeFiles/cmTC_4b231.dir/build.make:78: CMakeFiles/cmTC_4b231.dir/testCCompiler.c.o] Error 1
    make[1]: Leaving directory '/build/source/build/CMakeFiles/CMakeScratch/TryCompile-E24bnB'
    make: *** [Makefile:127: cmTC_4b231/fast] Error 2
```

## xevd

```
-- Check for working C compiler: /nix/store/kp2j7yn0wzwq5piy494r54dafrh83s6s-gcc-wrapper-13.3.0/bin/gcc
-- Check for working C compiler: /nix/store/kp2j7yn0wzwq5piy494r54dafrh83s6s-gcc-wrapper-13.3.0/bin/gcc - broken
[31mCMake Error at /nix/store/ll2b6cslly4v30im7qk34f9y21ziiz1i-cmake-3.29.6/share/cmake-3.29/Modules/CMakeTestCCompiler.cmake:67 (message):
  The C compiler

    "/nix/store/kp2j7yn0wzwq5piy494r54dafrh83s6s-gcc-wrapper-13.3.0/bin/gcc"

  is not able to compile a simple test program.

  It fails with the following output:

    Change Dir: '/build/source/build/CMakeFiles/CMakeScratch/TryCompile-fGA7JO'
    
    Run Build Command(s): /nix/store/ll2b6cslly4v30im7qk34f9y21ziiz1i-cmake-3.29.6/bin/cmake -E env VERBOSE=1 /nix/store/m9288777y854d5k0xkxgacc8rslrhb8r-gnumake-4.4.1/bin/make -f Makefile cmTC_0e187/fast
    /nix/store/m9288777y854d5k0xkxgacc8rslrhb8r-gnumake-4.4.1/bin/make  -f CMakeFiles/cmTC_0e187.dir/build.make CMakeFiles/cmTC_0e187.dir/build
    make[1]: Entering directory '/build/source/build/CMakeFiles/CMakeScratch/TryCompile-fGA7JO'
    Building C object CMakeFiles/cmTC_0e187.dir/testCCompiler.c.o
    /nix/store/kp2j7yn0wzwq5piy494r54dafrh83s6s-gcc-wrapper-13.3.0/bin/gcc    -o CMakeFiles/cmTC_0e187.dir/testCCompiler.c.o -c /build/source/build/CMakeFiles/CMakeScratch/TryCompile-fGA7JO/testCCompiler.c
    cc1: error: '-Wno-error=for-loop-analysis': no option '-Wfor-loop-analysis'
    cc1: error: '-Wno-error=sometimes-uninitialized': no option '-Wsometimes-uninitialized'; did you mean '-Wmaybe-uninitialized'?
    cc1: error: '-Wno-error=unknown-warning-option': no option '-Wunknown-warning-option'
    make[1]: *** [CMakeFiles/cmTC_0e187.dir/build.make:78: CMakeFiles/cmTC_0e187.dir/testCCompiler.c.o] Error 1
    make[1]: Leaving directory '/build/source/build/CMakeFiles/CMakeScratch/TryCompile-fGA7JO'
    make: *** [Makefile:127: cmTC_0e187/fast] Error 2
```
