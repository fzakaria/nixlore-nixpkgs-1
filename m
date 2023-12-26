From: "nviets" <nviets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xgboost: 2.0.1 -> 2.0.3
Date: Tue, 26 Dec 2023 16:16:04 +0000
Message-ID: <276631.c1869642509@nixpkgs.nixlore.dev>
In-Reply-To: <276631@nixpkgs.nixlore.dev>
References: <276631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276631#issuecomment-1869642509
X-GitHub-Login: nviets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The R library fails to build in xgboost 2.0.3 because cmake can't fine libR. Did anything change in the build instructions for the R package? Log below:
```
@nix { "action": "setPhase", "phase": "unpackPhase" }
Running phase: unpackPhase
unpacking source archive /nix/store/c7h8x8bradl902vlfgs6hlmzzg0x877p-source
source root is source
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: configurePhase
fixing cmake files...
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/
3gk4qija29npzvg67zg8swb2l760i4d8-r-xgboost-2.0.3/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/3gk4qija29npzvg67zg8swb2l760i4d8-r-xgboost-2.0.3/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/3gk4qija29npzvg67zg8swb2l76
0i4d8-r-xgboost-2.0.3/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/3gk4qija29npzvg67zg8swb2l760i4d8-r-xgboost-2.0.3/share/doc/xgboost -DCMAKE_INSTALL_INFODIR=/nix/store/3gk4qija29npzvg67zg8swb2l760i4d8-r-xgboost-2.0.3/share/i
nfo -DCMAKE_INSTALL_MANDIR=/nix/store/3gk4qija29npzvg67zg8swb2l760i4d8-r-xgboost-2.0.3/share/man -DCMAKE_INSTALL_OLDINCLUDEDIR=/nix/store/3gk4qija29npzvg67zg8swb2l760i4d8-r-xgboost-2.0.3/include -DCMAKE_INSTALL_INCLUDE
DIR=/nix/store/3gk4qija29npzvg67zg8swb2l760i4d8-r-xgboost-2.0.3/include -DCMAKE_INSTALL_SBINDIR=/nix/store/3gk4qija29npzvg67zg8swb2l760i4d8-r-xgboost-2.0.3/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/3gk4qija29npzvg67zg8swb
2l760i4d8-r-xgboost-2.0.3/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/3gk4qija29npzvg67zg8swb2l760i4d8-r-xgboost-2.0.3/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_OSX_SYSROOT= -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/
nix/store/vwh2qqal1q101wv4jy40giavp73q0msd-clang-wrapper-16.0.6/bin/strip -DCMAKE_RANLIB=/nix/store/vwh2qqal1q101wv4jy40giavp73q0msd-clang-wrapper-16.0.6/bin/ranlib -DCMAKE_AR=/nix/store/vwh2qqal1q101wv4jy40giavp73q0ms
d-clang-wrapper-16.0.6/bin/ar -DCMAKE_C_COMPILER=clang -DCMAKE_CXX_COMPILER=clang++ -DCMAKE_INSTALL_PREFIX=/nix/store/3gk4qija29npzvg67zg8swb2l760i4d8-r-xgboost-2.0.3 -DR_LIB=ON
-- The CXX compiler identification is Clang 16.0.6
-- The C compiler identification is Clang 16.0.6
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/vwh2qqal1q101wv4jy40giavp73q0msd-clang-wrapper-16.0.6/bin/clang++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/vwh2qqal1q101wv4jy40giavp73q0msd-clang-wrapper-16.0.6/bin/clang - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- CMake version 3.27.8
-- Performing Test XGBOOST_MM_PREFETCH_PRESENT
-- Performing Test XGBOOST_MM_PREFETCH_PRESENT - Failed
-- Performing Test XGBOOST_BUILTIN_PREFETCH_PRESENT
-- Performing Test XGBOOST_BUILTIN_PREFETCH_PRESENT - Success
-- xgboost VERSION: 2.0.3
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Success
-- Found Threads: TRUE
-- Found OpenMP_C: -fopenmp=libomp (found version "5.0")
-- Found OpenMP_CXX: -fopenmp=libomp (found version "5.0")
-- Found OpenMP: TRUE (found version "5.0")
CMake Deprecation Warning at dmlc-core/CMakeLists.txt:1 (cmake_minimum_required):
  Compatibility with CMake < 3.5 will be removed from a future version of
  CMake.

  Update the VERSION argument <min> value or use a ...<max> suffix to tell
  CMake that the project does not need compatibility with older versions.

-- Found OpenMP_C: -fopenmp=libomp (found version "5.0")
-- Found OpenMP_CXX: -fopenmp=libomp (found version "5.0")
-- Looking for clock_gettime in rt
-- Looking for clock_gettime in rt - not found
-- Looking for fopen64
-- Looking for fopen64 - not found
-- Looking for C++ include cxxabi.h
-- Looking for C++ include cxxabi.h - found
-- Looking for nanosleep
-- Looking for nanosleep - found
-- Looking for backtrace
-- Looking for backtrace - found
-- backtrace facility detected in default set of libraries
-- Found Backtrace: /nix/store/kjcaylsca1fg47cgz94079xpgdfzi8s0-libSystem-11.0.0/include
-- /tmp/nix-build-r-xgboost-2.0.3.drv-0/source/dmlc-core/cmake/build_config.h.in -> include/dmlc/build_config.h
-- Performing Test SUPPORT_MSSE2
-- Performing Test SUPPORT_MSSE2 - Success
CMake Error at /nix/store/9m0szzwibi1rwp3wvn36r7w478i753ll-cmake-3.27.8/share/cmake-3.27/Modules/FindPackageHandleStandardArgs.cmake:230 (message):
  Could NOT find LibR (missing: LIBR_HOME LIBR_CORE_LIBRARY)
Call Stack (most recent call first):
  /nix/store/9m0szzwibi1rwp3wvn36r7w478i753ll-cmake-3.27.8/share/cmake-3.27/Modules/FindPackageHandleStandardArgs.cmake:600 (_FPHSA_FAILURE_MESSAGE)
  cmake/modules/FindLibR.cmake:183 (find_package_handle_standard_args)
  R-package/CMakeLists.txt:1 (find_package)


-- Configuring incomplete, errors occurred!
```
@trivialfis, @hcho3
