From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meson: 1.4.1 -> 1.5.0
Date: Fri, 12 Jul 2024 15:41:14 +0000
Message-ID: <326187.c2225851765@nixpkgs.nixlore.dev>
In-Reply-To: <326187@nixpkgs.nixlore.dev>
References: <326187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326187#issuecomment-2225851765
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
$ nix build .#meson --show-trace
error:
       … while evaluating the attribute 'drvPath'
         at /nix/store/88iw6l31q6iag7k5kiann58dmdq672fr-source/lib/customisation.nix:365:7:
          364|     in commonAttrs // {
          365|       drvPath = assert condition; drv.drvPath;
             |       ^
          366|       outPath = assert condition; drv.outPath;

       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:9:12:
            8|
            9|   strict = derivationStrict drvAttrs;
             |            ^
           10|

       … while evaluating derivation 'meson-1.5.0'
         whose name attribute is located at /nix/store/88iw6l31q6iag7k5kiann58dmdq672fr-source/pkgs/stdenv/generic/make-derivation.nix:332:7

       … while evaluating attribute 'buildInputs' of derivation 'meson-1.5.0'
         at /nix/store/88iw6l31q6iag7k5kiann58dmdq672fr-source/pkgs/stdenv/generic/make-derivation.nix:379:7:
          378|       depsHostHost                = elemAt (elemAt dependencies 1) 0;
          379|       buildInputs                 = elemAt (elemAt dependencies 1) 1;
             |       ^
          380|       depsTargetTarget            = elemAt (elemAt dependencies 2) 0;

       … while calling the 'getAttr' builtin
         at <nix/derivation-internal.nix>:19:19:
           18|       value = commonAttrs // {
           19|         outPath = builtins.getAttr outputName strict;
             |                   ^
           20|         drvPath = strict.drvPath;

       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:9:12:
            8|
            9|   strict = derivationStrict drvAttrs;
             |            ^
           10|

       … while evaluating derivation 'openmp-16.0.6'
         whose name attribute is located at /nix/store/88iw6l31q6iag7k5kiann58dmdq672fr-source/pkgs/stdenv/generic/make-derivation.nix:332:7

       … while evaluating attribute 'buildInputs' of derivation 'openmp-16.0.6'
         at /nix/store/88iw6l31q6iag7k5kiann58dmdq672fr-source/pkgs/stdenv/generic/make-derivation.nix:379:7:
          378|       depsHostHost                = elemAt (elemAt dependencies 1) 0;
          379|       buildInputs                 = elemAt (elemAt dependencies 1) 1;
             |       ^
          380|       depsTargetTarget            = elemAt (elemAt dependencies 2) 0;

       … while calling the 'getAttr' builtin
         at <nix/derivation-internal.nix>:19:19:
           18|       value = commonAttrs // {
           19|         outPath = builtins.getAttr outputName strict;
             |                   ^
           20|         drvPath = strict.drvPath;

       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:9:12:
            8|
            9|   strict = derivationStrict drvAttrs;
             |            ^
           10|

       … while evaluating derivation 'llvm-16.0.6'
         whose name attribute is located at /nix/store/88iw6l31q6iag7k5kiann58dmdq672fr-source/pkgs/stdenv/generic/make-derivation.nix:332:7

       … while evaluating attribute 'nativeBuildInputs' of derivation 'llvm-16.0.6'
         at /nix/store/88iw6l31q6iag7k5kiann58dmdq672fr-source/pkgs/stdenv/generic/make-derivation.nix:376:7:
          375|       depsBuildBuild              = elemAt (elemAt dependencies 0) 0;
          376|       nativeBuildInputs           = elemAt (elemAt dependencies 0) 1;
             |       ^
          377|       depsBuildTarget             = elemAt (elemAt dependencies 0) 2;

       … while calling the 'getAttr' builtin
         at <nix/derivation-internal.nix>:19:19:
           18|       value = commonAttrs // {
           19|         outPath = builtins.getAttr outputName strict;
             |                   ^
           20|         drvPath = strict.drvPath;

       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:9:12:
            8|
            9|   strict = derivationStrict drvAttrs;
             |            ^
           10|

       … while evaluating derivation 'sysctl-system_cmds-970.0.4'
         whose name attribute is located at /nix/store/88iw6l31q6iag7k5kiann58dmdq672fr-source/pkgs/stdenv/generic/make-derivation.nix:332:7

       … while evaluating attribute 'buildCommand' of derivation 'sysctl-system_cmds-970.0.4'
         at /nix/store/88iw6l31q6iag7k5kiann58dmdq672fr-source/pkgs/build-support/trivial-builders/default.nix:68:17:
           67|         enableParallelBuilding = true;
           68|         inherit buildCommand name;
             |                 ^
           69|         passAsFile = [ "buildCommand" ]

       … while calling the 'getAttr' builtin
         at <nix/derivation-internal.nix>:19:19:
           18|       value = commonAttrs // {
           19|         outPath = builtins.getAttr outputName strict;
             |                   ^
           20|         drvPath = strict.drvPath;

       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:9:12:
            8|
            9|   strict = derivationStrict drvAttrs;
             |            ^
           10|

       … while evaluating derivation 'system_cmds-970.0.4'
         whose name attribute is located at /nix/store/88iw6l31q6iag7k5kiann58dmdq672fr-source/pkgs/stdenv/generic/make-derivation.nix:332:7

       … while evaluating attribute 'nativeBuildInputs' of derivation 'system_cmds-970.0.4'
         at /nix/store/88iw6l31q6iag7k5kiann58dmdq672fr-source/pkgs/stdenv/generic/make-derivation.nix:376:7:
          375|       depsBuildBuild              = elemAt (elemAt dependencies 0) 0;
          376|       nativeBuildInputs           = elemAt (elemAt dependencies 0) 1;
             |       ^
          377|       depsBuildTarget             = elemAt (elemAt dependencies 0) 2;

       … while evaluating the attribute 'out.outPath'
         at /nix/store/88iw6l31q6iag7k5kiann58dmdq672fr-source/lib/customisation.nix:352:13:
          351|             drvPath = assert condition; drv.${outputName}.drvPath;
          352|             outPath = assert condition; drv.${outputName}.outPath;
             |             ^
          353|           } //

       … while calling the 'getAttr' builtin
         at <nix/derivation-internal.nix>:19:19:
           18|       value = commonAttrs // {
           19|         outPath = builtins.getAttr outputName strict;
             |                   ^
           20|         drvPath = strict.drvPath;

       error: infinite recursion encountered
```
I tried replacing `llvmPackages.openmp` with `mpi` but also hit some errors:
```console
$ nix build .#meson --show-trace
note: keeping build directory '/private/tmp/nix-build-meson-1.5.0.drv-2'
error: builder for '/nix/store/s5hkdqqfc0biqr2xl7gx0i7fx3hbcfqq-meson-1.5.0.drv' failed with exit code 4;
       last 10 log lines:
       >
       > Total passed tests:  455
       > Total failed tests:  4
       > Total skipped tests: 93
       >
       > All failures:
       >   -> common: 184 openmp
       >   -> osx: 9 framework recasting
       >   -> frameworks: 17 mpi    (method=auto)
       >   -> frameworks: 17 mpi    (method=pkg-config)
       For full logs, run 'nix log /nix/store/s5hkdqqfc0biqr2xl7gx0i7fx3hbcfqq-meson-1.5.0.drv'.
$ nix log /nix/store/s5hkdqqfc0biqr2xl7gx0i7fx3hbcfqq-meson-1.5.0.drv
...
The Meson build system
Version: 1.5.0
Source dir: /private/tmp/nix-build-meson-1.5.0.drv-2/source/test cases/frameworks/17 mpi
Build dir: /private/tmp/nix-build-meson-1.5.0.drv-2/source/b 6903cddbd2
Build type: native build
Project name: mpi
Project version: undefined
C compiler for the host machine: clang (clang 16.0.6 "clang version 16.0.6")
C linker for the host machine: clang ld64 609
C++ compiler for the host machine: clang++ (clang 16.0.6 "clang version 16.0.6")
C++ linker for the host machine: clang++ ld64 609
Host machine cpu family: aarch64
Host machine cpu: aarch64
Dependency mpi found: YES 4.1.6 (cached)
Dependency mpi found: YES 4.1.6 (cached)
Checking if "C++ MPI" with dependency ompi-cxx: links: NO (cached)
Compiler for language fortran for the build machine not found.
Compiler for language fortran for the host machine not found.
Dependency mpi found: YES 4.1.6 (cached)
Build targets in project: 1

mpi undefined

  User defined options
    backend: ninja
    libdir : lib
    prefix : /usr
    method : pkg-config

Found ninja-1.12.1 at /nix/store/izd26v14c1na84agdax2cf50gf5wjnm1-ninja-1.12.1/bin/ninja
ninja explain: output meson-benchmark-prereq of phony edge with no inputs doesn't exist
ninja explain: meson-benchmark-prereq is dirty
ninja: no work to do.
[1/1] .. MPI C                   0/20s^M15/1 MPI C       FAIL            0.83s   exit status 1
>>> MSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 MESON_TEST_ITERATION=1 MALLOC_PERTURB_=55 ASAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1 UBSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 '>


Ok:                 0
Expected Fail:      0
Fail:               1
Unexpected Pass:    0
Skipped:            0
Timeout:            0

Full log written to /private/tmp/nix-build-meson-1.5.0.drv-2/source/b 6903cddbd2/meson-logs/testlog.txt
No tests defined.





Total passed tests:  455
Total failed tests:  4
Total skipped tests: 93

All failures:
  -> common: 184 openmp
  -> osx: 9 framework recasting
  -> frameworks: 17 mpi    (method=auto)
  -> frameworks: 17 mpi    (method=pkg-config)
```
