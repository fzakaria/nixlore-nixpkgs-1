From: "axman6" <axman6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: oatpp derivation appears to be incorrectly patched
Date: Tue, 26 Mar 2024 05:26:29 +0000
Message-ID: <299097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299097
X-GitHub-Login: axman6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When building a project that has `oatpp` as a dependency, errors in the resulting `lib/cmake/oatpp-1.3.0/oatppConfig.cmake` file mean it can't be built against. (This feels like it may be a bug against https://github.com/oatpp/oatpp) The file looks like:

```cmake

####### Expanded from @PACKAGE_INIT@ by configure_package_config_file() #######
####### Any changes to this file will be overwritten by the next CMake run ####
####### The input file was module-config.cmake.in                            ########

get_filename_component(PACKAGE_PREFIX_DIR "${CMAKE_CURRENT_LIST_DIR}/../../../" ABSOLUTE)

macro(set_and_check _var _file)
  set(${_var} "${_file}")
  if(NOT EXISTS "${_file}")
    message(FATAL_ERROR "File or directory ${_file} referenced by variable ${_var} does not exist !")
  endif()
endmacro()

####################################################################################

if(NOT TARGET oatpp::oatpp)
    include("${CMAKE_CURRENT_LIST_DIR}/oatppTargets.cmake")
endif()

set_and_check(oatpp_INCLUDE_DIRS "${PACKAGE_PREFIX_DIR}/include/oatpp-1.3.0/oatpp/")
set_and_check(oatpp_LIBRARIES_DIRS "${PACKAGE_PREFIX_DIR}//nix/store/0r2pqr0qxk2pqlpqar2705364xz88h0j-oatpp-1.3.0/lib/oatpp-1.3.0/")

set(oatpp_LIBRARIES oatpp;oatpp-test)
set(OATPP_BASE_DIR "${PACKAGE_PREFIX_DIR}/include/oatpp-1.3.0/")
```

which leads to the following output when using it as a dependency:

```shell
$ cmake -DBUILD=Debug ..
-- The C compiler identification is GNU 13.2.0
-- The CXX compiler identification is GNU 13.2.0
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/kvlhk0gpm2iz1asbw1xjac2ch0r8kyw9-gcc-wrapper-13.2.0/bin/gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/kvlhk0gpm2iz1asbw1xjac2ch0r8kyw9-gcc-wrapper-13.2.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
CMake Error at /nix/store/0r2pqr0qxk2pqlpqar2705364xz88h0j-oatpp-1.3.0/lib/cmake/oatpp-1.3.0/oatppConfig.cmake:11 (message):
  File or directory
  /nix/store/0r2pqr0qxk2pqlpqar2705364xz88h0j-oatpp-1.3.0//nix/store/0r2pqr0qxk2pqlpqar2705364xz88h0j-oatpp-1.3.0/lib/oatpp-1.3.0/
  referenced by variable oatpp_LIBRARIES_DIRS does not exist !
Call Stack (most recent call first):
  /nix/store/0r2pqr0qxk2pqlpqar2705364xz88h0j-oatpp-1.3.0/lib/cmake/oatpp-1.3.0/oatppConfig.cmake:22 (set_and_check)
  CMakeLists.txt:32 (find_package)


-- Configuring incomplete, errors occurred!
```


### Steps To Reproduce
Steps to reproduce the behavior:
1. Copy the following files into an empty directory (derived from the cmake tutorial):

_CMakeLists.txt_
```cmake
cmake_minimum_required(VERSION 3.10)
project(Tutorial)
find_package(oatpp 1.3.0 REQUIRED)
add_executable(Tutorial tutorial.cxx)
```
_tutorial.nix_
```nix
{ cmake, oatpp, stdenv }: stdenv.mkDerivation {
  name = "tutorial";
  src = ./.;
  buildInputs = [ cmake oatpp ];
}
```
_flake.nix_
```nix
{ description = "A very basic flake";
  inputs = { nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable"; };
  outputs = { self, nixpkgs }: {
    packages.x86_64-linux.default =
      nixpkgs.legacyPackages.x86_64-linux.callPackage ./tutorial.nix {};
  };
}
```
2. run `nix build` in that directory
3. Build should fail with the above error - full output:
```
nix build -L
warning: Git tree '/home/alex/code/test/cmake-test/Step1' is dirty
tutorial> Running phase: unpackPhase
tutorial> unpacking source archive /nix/store/z8z73d5sg2sz4wdnk0nnblb5d3v52d15-xfm91b7zzadwjklhk5rrn9c2nwiqqk6z-source
tutorial> source root is xfm91b7zzadwjklhk5rrn9c2nwiqqk6z-source
tutorial> Running phase: patchPhase
tutorial> Running phase: updateAutotoolsGnuConfigScriptsPhase
tutorial> Running phase: configurePhase
tutorial> fixing cmake files...
tutorial> cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/zasnqqakw2spcg7b62pxc5j7vldjg258-tutorial/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/zasnqqakw2spcg7b62pxc5j7vldjg258-tutorial/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/zasnqqakw2spcg7b62pxc5j7vldjg258-tutorial/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/zasnqqakw2spcg7b62pxc5j7vldjg258-tutorial/share/doc/Tutorial -DCMAKE_INSTALL_INFODIR=/nix/store/zasnqqakw2spcg7b62pxc5j7vldjg258-tutorial/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/zasnqqakw2spcg7b62pxc5j7vldjg258-tutorial/share/man -DCMAKE_INSTALL_OLDINCLUDEDIR=/nix/store/zasnqqakw2spcg7b62pxc5j7vldjg258-tutorial/include -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/zasnqqakw2spcg7b62pxc5j7vldjg258-tutorial/include -DCMAKE_INSTALL_SBINDIR=/nix/store/zasnqqakw2spcg7b62pxc5j7vldjg258-tutorial/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/zasnqqakw2spcg7b62pxc5j7vldjg258-tutorial/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/zasnqqakw2spcg7b62pxc5j7vldjg258-tutorial/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_OSX_SYSROOT= -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/kvlhk0gpm2iz1asbw1xjac2ch0r8kyw9-gcc-wrapper-13.2.0/bin/strip -DCMAKE_RANLIB=/nix/store/kvlhk0gpm2iz1asbw1xjac2ch0r8kyw9-gcc-wrapper-13.2.0/bin/ranlib -DCMAKE_AR=/nix/store/kvlhk0gpm2iz1asbw1xjac2ch0r8kyw9-gcc-wrapper-13.2.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/zasnqqakw2spcg7b62pxc5j7vldjg258-tutorial
tutorial> -- The C compiler identification is GNU 13.2.0
tutorial> -- The CXX compiler identification is GNU 13.2.0
tutorial> -- Detecting C compiler ABI info
tutorial> -- Detecting C compiler ABI info - done
tutorial> -- Check for working C compiler: /nix/store/kvlhk0gpm2iz1asbw1xjac2ch0r8kyw9-gcc-wrapper-13.2.0/bin/gcc - skipped
tutorial> -- Detecting C compile features
tutorial> -- Detecting C compile features - done
tutorial> -- Detecting CXX compiler ABI info
tutorial> -- Detecting CXX compiler ABI info - done
tutorial> -- Check for working CXX compiler: /nix/store/kvlhk0gpm2iz1asbw1xjac2ch0r8kyw9-gcc-wrapper-13.2.0/bin/g++ - skipped
tutorial> -- Detecting CXX compile features
tutorial> -- Detecting CXX compile features - done
tutorial> CMake Error at /nix/store/0r2pqr0qxk2pqlpqar2705364xz88h0j-oatpp-1.3.0/lib/cmake/oatpp-1.3.0/oatppConfig.cmake:11 (message):
tutorial>   File or directory
tutorial>   /nix/store/0r2pqr0qxk2pqlpqar2705364xz88h0j-oatpp-1.3.0//nix/store/0r2pqr0qxk2pqlpqar2705364xz88h0j-oatpp-1.3.0/lib/oatpp-1.3.0/
tutorial>   referenced by variable oatpp_LIBRARIES_DIRS does not exist !
tutorial> Call Stack (most recent call first):
tutorial>   /nix/store/0r2pqr0qxk2pqlpqar2705364xz88h0j-oatpp-1.3.0/lib/cmake/oatpp-1.3.0/oatppConfig.cmake:22 (set_and_check)
tutorial>   CMakeLists.txt:3 (find_package)
tutorial> 
tutorial> -- Configuring incomplete, errors occurred!
error: builder for '/nix/store/fii0i666wdiksclj8y179v79c7nlw8hi-tutorial.drv' failed with exit code 1;
       last 25 log lines:
       > Running phase: configurePhase
       > fixing cmake files...
       > cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/zasnqqakw2spcg7b62pxc5j7vldjg258-tutorial/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/zasnqqakw2spcg7b62pxc5j7vldjg258-tutorial/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/zasnqqakw2spcg7b62pxc5j7vldjg258-tutorial/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/zasnqqakw2spcg7b62pxc5j7vldjg258-tutorial/share/doc/Tutorial -DCMAKE_INSTALL_INFODIR=/nix/store/zasnqqakw2spcg7b62pxc5j7vldjg258-tutorial/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/zasnqqakw2spcg7b62pxc5j7vldjg258-tutorial/share/man -DCMAKE_INSTALL_OLDINCLUDEDIR=/nix/store/zasnqqakw2spcg7b62pxc5j7vldjg258-tutorial/include -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/zasnqqakw2spcg7b62pxc5j7vldjg258-tutorial/include -DCMAKE_INSTALL_SBINDIR=/nix/store/zasnqqakw2spcg7b62pxc5j7vldjg258-tutorial/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/zasnqqakw2spcg7b62pxc5j7vldjg258-tutorial/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/zasnqqakw2spcg7b62pxc5j7vldjg258-tutorial/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_OSX_SYSROOT= -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/kvlhk0gpm2iz1asbw1xjac2ch0r8kyw9-gcc-wrapper-13.2.0/bin/strip -DCMAKE_RANLIB=/nix/store/kvlhk0gpm2iz1asbw1xjac2ch0r8kyw9-gcc-wrapper-13.2.0/bin/ranlib -DCMAKE_AR=/nix/store/kvlhk0gpm2iz1asbw1xjac2ch0r8kyw9-gcc-wrapper-13.2.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/zasnqqakw2spcg7b62pxc5j7vldjg258-tutorial
       > -- The C compiler identification is GNU 13.2.0
       > -- The CXX compiler identification is GNU 13.2.0
       > -- Detecting C compiler ABI info
       > -- Detecting C compiler ABI info - done
       > -- Check for working C compiler: /nix/store/kvlhk0gpm2iz1asbw1xjac2ch0r8kyw9-gcc-wrapper-13.2.0/bin/gcc - skipped
       > -- Detecting C compile features
       > -- Detecting C compile features - done
       > -- Detecting CXX compiler ABI info
       > -- Detecting CXX compiler ABI info - done
       > -- Check for working CXX compiler: /nix/store/kvlhk0gpm2iz1asbw1xjac2ch0r8kyw9-gcc-wrapper-13.2.0/bin/g++ - skipped
       > -- Detecting CXX compile features
       > -- Detecting CXX compile features - done
       > CMake Error at /nix/store/0r2pqr0qxk2pqlpqar2705364xz88h0j-oatpp-1.3.0/lib/cmake/oatpp-1.3.0/oatppConfig.cmake:11 (message):
       >   File or directory
       >   /nix/store/0r2pqr0qxk2pqlpqar2705364xz88h0j-oatpp-1.3.0//nix/store/0r2pqr0qxk2pqlpqar2705364xz88h0j-oatpp-1.3.0/lib/oatpp-1.3.0/
       >   referenced by variable oatpp_LIBRARIES_DIRS does not exist !
       > Call Stack (most recent call first):
       >   /nix/store/0r2pqr0qxk2pqlpqar2705364xz88h0j-oatpp-1.3.0/lib/cmake/oatpp-1.3.0/oatppConfig.cmake:22 (set_and_check)
       >   CMakeLists.txt:3 (find_package)
       >
       > 
       > -- Configuring incomplete, errors occurred!
       For full logs, run 'nix log /nix/store/fii0i666wdiksclj8y179v79c7nlw8hi-tutorial.drv'.
```

### Expected behavior
Cmake projects should be able to build against nix provided oatpp package.

### Notify maintainers
@IvarWithoutBones @ryantm @r-ryantm  (latest update is from https://github.com/r-ryantm/nixpkgs/tree/auto-update/oatpp)


### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/88hr9j7a1r9qrvv7xnfyjmd1ww459krl-nix-info
copying path '/nix/store/88hr9j7a1r9qrvv7xnfyjmd1ww459krl-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.0-91-generic, Ubuntu, 20.04.6 LTS (Focal Fossa), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.20.3`
 - nixpkgs: `/nix/store/kb5fn6qvfnj2b1ankgmp530apmvcnra1-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/299097
