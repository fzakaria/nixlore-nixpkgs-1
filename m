From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meson: 1.4.1 -> 1.5.0
Date: Thu, 11 Jul 2024 11:42:40 +0000
Message-ID: <326187.c2222711143@nixpkgs.nixlore.dev>
In-Reply-To: <326187@nixpkgs.nixlore.dev>
References: <326187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326187#issuecomment-2222711143
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are also two other tests failing:

1. I don't know about this one, not informative enough

`ld: symbol(s) not found for architecture arm64`
```
Undefined symbols for architecture arm64:
  "_main", referenced from:
     implicit entry/start for main executable
ld: symbol(s) not found for architecture arm64
clang-16: error: linker command failed with exit code 1 (use -v to see invocation)
```
2. Missing OpenMP in native check inputs?

`test cases/common/184 openmp/meson.build:20:9: ERROR: Dependency "openmp" not found, tried system`
```
-----
Running test binary command:  '/private/tmp/nix-build-meson-1.5.0.drv-1/source/b f39169dfee/meson-private/sanitycheckc.exe'
C compiler for the build machine: clang (clang 16.0.6 "clang version 16.0.6")
C linker for the build machine: clang ld64 609
-----------
Detecting archiver via: `ar --version` -> 0
stdout:
LLVM (http://llvm.org/):
  LLVM version 16.0.6
  Optimized build.
-----------
Build machine cpu family: aarch64
Build machine cpu: aarch64
Host machine cpu family: aarch64
Host machine cpu: aarch64
Target machine cpu family: aarch64
Target machine cpu: aarch64
Running compile:
Working directory:  /private/tmp/nix-build-meson-1.5.0.drv-1/tmp_02wcrz0
Code:

        
        #ifndef _OPENMP
        # define _OPENMP "MESON_GET_DEFINE_UNDEFINED_SENTINEL"
        #endif
        "MESON_GET_DEFINE_DELIMITER_START"
_OPENMP
"MESON_GET_DEFINE_DELIMITER_END"
-----------
Command line: `clang /private/tmp/nix-build-meson-1.5.0.drv-1/tmp_02wcrz0/testfile.c -E -P -fopenmp -P -O0 -Werror=implicit-function-declaration` -> 0
stdout:
"MESON_GET_DEFINE_DELIMITER_START"
201811
"MESON_GET_DEFINE_DELIMITER_END"
-----------
Running compile:
Working directory:  /private/tmp/nix-build-meson-1.5.0.drv-1/source/b f39169dfee/meson-private/tmphgkdcel4
Code:

        #ifdef __has_include
         #if !__has_include("omp.h")
          #error "Header 'omp.h' could not be found"
         #endif
        #else
         #include <omp.h>
        #endif
-----------
Command line: `clang '/private/tmp/nix-build-meson-1.5.0.drv-1/source/b f39169dfee/meson-private/tmphgkdcel4/testfile.c' -E -P -fopenmp -P -O0 -Werror=implicit-function-declaration` -> 1
stderr:
/private/tmp/nix-build-meson-1.5.0.drv-1/source/b f39169dfee/meson-private/tmphgkdcel4/testfile.c:4:12: error: "Header 'omp.h' could not be found"
          #error "Header 'omp.h' could not be found"
           ^
1 error generated.
-----------
Running compile:
Working directory:  /private/tmp/nix-build-meson-1.5.0.drv-1/source/b f39169dfee/meson-private/tmpk_v2ne4d
Code:

        #ifdef __has_include
         #if !__has_include("omp_lib.h")
          #error "Header 'omp_lib.h' could not be found"
         #endif
        #else
         #include <omp_lib.h>
        #endif
-----------
Command line: `clang '/private/tmp/nix-build-meson-1.5.0.drv-1/source/b f39169dfee/meson-private/tmpk_v2ne4d/testfile.c' -E -P -fopenmp -P -O0 -Werror=implicit-function-declaration` -> 1
stderr:
/private/tmp/nix-build-meson-1.5.0.drv-1/source/b f39169dfee/meson-private/tmpk_v2ne4d/testfile.c:4:12: error: "Header 'omp_lib.h' could not be found"
          #error "Header 'omp_lib.h' could not be found"
           ^
1 error generated.
-----------
WARNING: OpenMP found but omp.h missing.
Run-time dependency OpenMP found: NO (tried system)

test cases/common/184 openmp/meson.build:20:9: ERROR: Dependency "openmp" not found, tried system
```
