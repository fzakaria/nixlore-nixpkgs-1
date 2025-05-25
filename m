From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] root: 6.34.08 -> 6.36.00
Date: Sun, 25 May 2025 22:54:00 +0000
Message-ID: <390706.rc2106328342@nixpkgs.nixlore.dev>
In-Reply-To: <390706.patch.c805302ee10d@nixpkgs.nixlore.dev>
References: <390706@nixpkgs.nixlore.dev> <390706.patch.c805302ee10d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390706#discussion_r2106328342
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/root/package.nix b/pkgs/by-name/ro/root/package.nix
> @@ -151,23 +157,21 @@ stdenv.mkDerivation rec {
> [...]
>      ]
> -    ++ lib.optional (
> -      (!stdenv.hostPlatform.isDarwin) && (stdenv.cc.libc != null)
> -    ) "-DC_INCLUDE_DIRS=${lib.getDev stdenv.cc.libc}/include"
>      ++ lib.optionals stdenv.hostPlatform.isDarwin [
>        # fatal error: module map file '/nix/store/<hash>-Libsystem-osx-10.12.6/include/module.modulemap' not found
>        # fatal error: could not build module '_Builtin_intrinsics'
> +      "-DCMAKE_OSX_SYSROOT=/tmp" # random path to not trigger automatic detection in SetUpMacOS.cmake

For me this causes:
```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/s6rmvscrm3a010f8agfqhawirpihvdkp-root_v6.36.00.source.tar.gz
source root is root-6.36.00
setting SOURCE_DATE_EPOCH to timestamp 1748189024 of file "root-6.36.00/ui5/tree/view/TreeViewer.view.xml"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/shv0x4mwjxl0iv6cyqd65bzwrsqjpr4s-CMake-Get-Clang-directory-from-CLANG_INSTALL_PREFIX.patch
patching file core/clingutils/CMakeLists.txt
Hunk #1 succeeded at 85 with fuzz 1.
patching file interpreter/CMakeLists.txt
Hunk #1 succeeded at 407 (offset -1 lines).
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
patching script interpreter paths in cmake/unix/
cmake/unix/makereleasenotes.sh: interpreter directive changed from "#! /bin/sh" to "/nix/store/1ys14sy4jzaclkfrwvnqvid0d8p0lawh-bash-5.2p37/bin/sh"
cmake/unix/pandoc-jira.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/1ys14sy4jzaclkfrwvnqvid0d8p0lawh-bash-5.2p37/bin/sh"
cmake/unix/rootmapcat.py: interpreter directive changed from "#! /usr/bin/env python" to "/nix/store/gbrigjhghz9v2p0zf9b2fnvs0g0yx7q4-python3-3.13.3/bin/python"
cmake/unix/makedistsrc.sh: interpreter directive changed from "#! /bin/sh" to "/nix/store/1ys14sy4jzaclkfrwvnqvid0d8p0lawh-bash-5.2p37/bin/sh"
cmake/unix/makepchinput.py: interpreter directive changed from "#! /usr/bin/env python" to "/nix/store/gbrigjhghz9v2p0zf9b2fnvs0g0yx7q4-python3-3.13.3/bin/python"
cmake/unix/compiledata.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/1ys14sy4jzaclkfrwvnqvid0d8p0lawh-bash-5.2p37/bin/bash"
fixing cmake files...
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/ikcx859d507pn3mi8ada0z4qgm5jrmw7-root-6.36.00/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/ikcx859d507pn3mi8ada0z4qgm5jrmw7-root-6.36.00/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/ikcx859d507pn3mi8ada0z4qgm5jrmw7-root-6.36.00/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/ikcx859d507pn3mi8ada0z4qgm5jrmw7-root-6.36.00/share/doc/ROOT -DCMAKE_INSTALL_INFODIR=/nix/store/ikcx859d507pn3mi8ada0z4qgm5jrmw7-root-6.36.00/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/ikcx859d507pn3mi8ada0z4qgm5jrmw7-root-6.36.00/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/ikcx859d507pn3mi8ada0z4qgm5jrmw7-root-6.36.00/include -DCMAKE_INSTALL_SBINDIR=/nix/store/ikcx859d507pn3mi8ada0z4qgm5jrmw7-root-6.36.00/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/ikcx859d507pn3mi8ada0z4qgm5jrmw7-root-6.36.00/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/ikcx859d507pn3mi8ada0z4qgm5jrmw7-root-6.36.00/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/cm1kj0v0xpsql7fww3hv7f3z930k2fnw-clang-wrapper-19.1.7/bin/strip -DCMAKE_RANLIB=/nix/store/cm1kj0v0xpsql7fww3hv7f3z930k2fnw-clang-wrapper-19.1.7/bin/ranlib -DCMAKE_AR=/nix/store/cm1kj0v0xpsql7fww3hv7f3z930k2fnw-clang-wrapper-19.1.7/bin/ar -DCMAKE_C_COMPILER=clang -DCMAKE_CXX_COMPILER=clang++ -DCMAKE_INSTALL_PREFIX=/nix/store/ikcx859d507pn3mi8ada0z4qgm5jrmw7-root-6.36.00 -DCLAD_SOURCE_DIR=/nix/store/zikr47zsjhi3b7psfa5ii4swwb7s9dqc-source -DCMAKE_INSTALL_BINDIR=bin -DCMAKE_INSTALL_INCLUDEDIR=include -DCMAKE_INSTALL_LIBDIR=lib -DClang_DIR=/nix/store/aqk8ihzanwv0jbjvhxck2sripdc08zmk-clang-root-18-20250506-01/lib/cmake/clang -Dbuiltin_clang=OFF -Dbuiltin_llvm=OFF -Dfail-on-missing=ON -Dfftw3=ON -Dfitsio=OFF -Dgnuinstall=ON -Dmathmore=ON -Dsqlite=OFF -Dvdt=OFF -DCMAKE_OSX_SYSROOT=/tmp -Druntime_cxxmodules=OFF
[0mCMake Deprecation Warning at CMakeLists.txt:32 (cmake_policy):
  The OLD behavior for policy CMP0116 will be removed from a future version
  of CMake.

  The cmake-policies(7) manual explains that the OLD behaviors of all
  policies are deprecated and that a policy should be set to OLD only under
  specific short-term circumstances.  Projects should be ported to the NEW
  behavior and not rely on setting a policy to OLD.

[0m
-- The C compiler identification is Clang 19.1.7
-- The CXX compiler identification is Clang 19.1.7
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - failed
-- Check for working C compiler: /nix/store/cm1kj0v0xpsql7fww3hv7f3z930k2fnw-clang-wrapper-19.1.7/bin/clang
-- Check for working C compiler: /nix/store/cm1kj0v0xpsql7fww3hv7f3z930k2fnw-clang-wrapper-19.1.7/bin/clang - broken
[31mCMake Error at /nix/store/rlp1sdsib58dq9bxn0x9cvq54bgfp2j7-cmake-3.31.6/share/cmake-3.31/Modules/CMakeTestCCompiler.cmake:67 (message):
  The C compiler

    "/nix/store/cm1kj0v0xpsql7fww3hv7f3z930k2fnw-clang-wrapper-19.1.7/bin/clang"

  is not able to compile a simple test program.

  It fails with the following output:

    Change Dir: '/tmp/nix-build-root-6.36.00.drv-0/root-6.36.00/build/CMakeFiles/CMakeScratch/TryCompile-uXjclP'
    
    Run Build Command(s): /nix/store/rlp1sdsib58dq9bxn0x9cvq54bgfp2j7-cmake-3.31.6/bin/cmake -E env VERBOSE=1 /nix/store/1fd85ai3984ah9cy31c7m1fn6i2mm66s-gnumake-4.4.1/bin/make -f Makefile cmTC_1af83/fast
    /nix/store/1fd85ai3984ah9cy31c7m1fn6i2mm66s-gnumake-4.4.1/bin/make  -f CMakeFiles/cmTC_1af83.dir/build.make CMakeFiles/cmTC_1af83.dir/build
    make[1]: Entering directory '/private/tmp/nix-build-root-6.36.00.drv-0/root-6.36.00/build/CMakeFiles/CMakeScratch/TryCompile-uXjclP'
    Building C object CMakeFiles/cmTC_1af83.dir/testCCompiler.c.o
    /nix/store/cm1kj0v0xpsql7fww3hv7f3z930k2fnw-clang-wrapper-19.1.7/bin/clang   -isysroot /tmp -MD -MT CMakeFiles/cmTC_1af83.dir/testCCompiler.c.o -MF CMakeFiles/cmTC_1af83.dir/testCCompiler.c.o.d -o CMakeFiles/cmTC_1af83.dir/testCCompiler.c.o -c /tmp/nix-build-root-6.36.00.drv-0/root-6.36.00/build/CMakeFiles/CMakeScratch/TryCompile-uXjclP/testCCompiler.c
    Linking C executable cmTC_1af83
    /nix/store/rlp1sdsib58dq9bxn0x9cvq54bgfp2j7-cmake-3.31.6/bin/cmake -E cmake_link_script CMakeFiles/cmTC_1af83.dir/link.txt --verbose=1
    ld: library not found for -lSystem
    clang: error: linker command failed with exit code 1 (use -v to see invocation)
    /nix/store/cm1kj0v0xpsql7fww3hv7f3z930k2fnw-clang-wrapper-19.1.7/bin/clang  -isysroot /tmp -Wl,-search_paths_first -Wl,-headerpad_max_install_names CMakeFiles/cmTC_1af83.dir/testCCompiler.c.o -o cmTC_1af83
    make[1]: *** [CMakeFiles/cmTC_1af83.dir/build.make:103: cmTC_1af83] Error 1
    make[1]: Leaving directory '/private/tmp/nix-build-root-6.36.00.drv-0/root-6.36.00/build/CMakeFiles/CMakeScratch/TryCompile-uXjclP'
    make: *** [Makefile:134: cmTC_1af83/fast] Error 2
    
    

  

  CMake will not be able to correctly generate this project.
Call Stack (most recent call first):
  CMakeLists.txt:38 (project)

[0m
-- Configuring incomplete, errors occurred!
```
