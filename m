From: "gshpychka" <gshpychka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib3mf: 2.2.0 -> 2.3.2; openscad: unpin cgal_4; fix darwin
Date: Tue, 31 Dec 2024 08:41:38 +0000
Message-ID: <369588.c2566246193@nixpkgs.nixlore.dev>
In-Reply-To: <369588@nixpkgs.nixlore.dev>
References: <369588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369588#issuecomment-2566246193
X-GitHub-Login: gshpychka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is with `sandbox = relaxed`. I was expecting the build to keep working with my existing nix config.

Build log
```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/gb6i2n488yxkfh2qip898hkla4r1sbf3-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/kvh0r88n70a7k0vql7z1f9yn6rfbrkwb-writable.patch
patching file kicad/kicad_manager_frame.cpp
Hunk #1 succeeded at 698 (offset 60 lines).
patching file kicad/project_template.cpp
Hunk #1 succeeded at 311 (offset 29 lines).
applying patch /nix/store/8l3v1pjznvd0xd8832fydrd55r5vqdjb-runtime_stock_data_path.patch
patching file common/paths.cpp
Hunk #1 succeeded at 152 (offset 1 line).
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Updating Autotools / GNU config script to a newer upstream version: ./thirdparty/sentry-native/external/breakpad/autotools/config.sub
Updating Autotools / GNU config script to a newer upstream version: ./thirdparty/sentry-native/external/breakpad/autotools/config.guess
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
fixing cmake files...
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/sto>
CMake Deprecation Warning at CMakeLists.txt:28 (cmake_policy):
  The OLD behavior for policy CMP0116 will be removed from a future version
  of CMake.

  The cmake-policies(7) manual explains that the OLD behaviors of all
  policies are deprecated and that a policy should be set to OLD only under
  specific short-term circumstances.  Projects should be ported to the NEW
  behavior and not rely on setting a policy to OLD.


CMake Deprecation Warning at CMakeLists.txt:32 (cmake_policy):
  The OLD behavior for policy CMP0113 will be removed from a future version
  of CMake.

  The cmake-policies(7) manual explains that the OLD behaviors of all
  policies are deprecated and that a policy should be set to OLD only under
  specific short-term circumstances.  Projects should be ported to the NEW
  behavior and not rely on setting a policy to OLD.


-- The C compiler identification is Clang 19.1.5
-- The CXX compiler identification is Clang 19.1.5
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/wkadfwbhn9b4kdih88j7izzy20qw79bk-clang-wrapper-19.1.5/bin/clang - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/wkadfwbhn9b4kdih88j7izzy20qw79bk-clang-wrapper-19.1.5/bin/clang++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- KiCad install dir: </nix/store/gxqxmzqhjxgjkq40x1pq29alyhld98pk-kicad-base-8.0.6>
-- Looking for malloc.h
-- Looking for malloc.h - not found
-- Looking for iso646.h
-- Looking for iso646.h - found
-- Looking for stdint.h
-- Looking for stdint.h - found
-- Looking for strcasecmp
-- Looking for strcasecmp - found
-- Looking for strncasecmp
-- Looking for strncasecmp - found
-- Looking for strtok_r
-- Looking for strtok_r - found
-- Looking for strtok_s
-- Looking for strtok_s - not found
-- Looking for malloc
-- Looking for malloc - found
-- Looking for math.h
-- Looking for math.h - found
-- Looking for C++ include cmath
-- Looking for C++ include cmath - found
-- Looking for asinh
-- Looking for asinh - not found
-- Looking for acosh
-- Looking for acosh - not found
-- Looking for atanh
-- Looking for atanh - not found
-- Performing Test HAVE_CMATH_ISINF
-- Performing Test HAVE_CMATH_ISINF - Success
-- Looking for clock_gettime in rt
-- Looking for clock_gettime in rt - not found
-- Looking for gettimeofday
-- Looking for gettimeofday - found
-- Looking for getc_unlocked
-- Looking for getc_unlocked - found
-- Performing Test COMPILER_SUPPORTS_WSUGGEST_OVERRIDE
-- Performing Test COMPILER_SUPPORTS_WSUGGEST_OVERRIDE - Success
-- Enabling warning -Wsuggest-override
-- Performing Test COMPILER_SUPPORTS_WINCONSISTENT_MISSING_OVERRIDE
-- Performing Test COMPILER_SUPPORTS_WINCONSISTENT_MISSING_OVERRIDE - Success
-- Enabling warning -Winconsistent-missing-override
-- Performing Test COMPILER_SUPPORTS_WDUPLICATED_BRANCHES
-- Performing Test COMPILER_SUPPORTS_WDUPLICATED_BRANCHES - Failed
-- Performing Test COMPILER_SUPPORTS_WDUPLICATED_COND
-- Performing Test COMPILER_SUPPORTS_WDUPLICATED_COND - Failed
-- Performing Test COMPILER_SUPPORTS_WVLA
-- Performing Test COMPILER_SUPPORTS_WVLA - Success
-- Enabling error for -Wvla
-- Performing Test COMPILER_SUPPORTS_WIMPLICIT_FALLTHROUGH
-- Performing Test COMPILER_SUPPORTS_WIMPLICIT_FALLTHROUGH - Success
-- Enabling warning -Wimplicit-fallthrough
-- Performing Test COMPILER_SUPPORTS_WRETURN_TYPE
-- Performing Test COMPILER_SUPPORTS_WRETURN_TYPE - Success
-- Enabling error for -Wreturn-type
-- Performing Test COMPILER_SUPPORTS_WSHADOW
-- Performing Test COMPILER_SUPPORTS_WSHADOW - Success
-- Enabling warning -Wshadow
-- Performing Test COMPILER_SUPPORTS_WSIGN
-- Performing Test COMPILER_SUPPORTS_WSIGN - Success
-- Enabling warning -Wsign-compare
-- Performing Test COMPILER_SUPPORTS_WMISSING_INIT
-- Performing Test COMPILER_SUPPORTS_WMISSING_INIT - Success
-- Enabling warning -Wmissing-field-initializers
-- Performing Test COMPILER_SUPPORTS_WEMPTY_BODY
-- Performing Test COMPILER_SUPPORTS_WEMPTY_BODY - Success
-- Enabling warning -Wempty-body
-- Performing Test COMPILER_SUPPORTS_WREORDER
-- Performing Test COMPILER_SUPPORTS_WREORDER - Success
-- Enabling warning -Wreorder
-- Performing Test COMPILER_SUPPORTS_WMISMATCHED_TAGS
-- Performing Test COMPILER_SUPPORTS_WMISMATCHED_TAGS - Success
-- Enabling warning -Wmismatched-tags
-- Performing Test COMPILER_SUPPORTS_WPESSIMIZING_MOVE
-- Performing Test COMPILER_SUPPORTS_WPESSIMIZING_MOVE - Success
-- Enabling warning -Wpessimizing-move
-- Performing Test COMPILER_SUPPORTS_WREDUNDANT_MOVE
-- Performing Test COMPILER_SUPPORTS_WREDUNDANT_MOVE - Success
-- Enabling warning -Wredundant-move
-- Performing Test COMPILER_SUPPORTS_WIMPLICIT_FLOAT_CONVERSION
-- Performing Test COMPILER_SUPPORTS_WIMPLICIT_FLOAT_CONVERSION - Success
-- Performing Test COMPILER_SUPPORTS_WUNUSED_CONST_VARIABLE
-- Performing Test COMPILER_SUPPORTS_WUNUSED_CONST_VARIABLE - Success
-- Performing Test COMPILER_SUPPORTS_WPSABI
-- Performing Test COMPILER_SUPPORTS_WPSABI - Success
-- Disabling warning -Wpsabi
-- Performing Test COMPILER_SUPPORTS_TRIVIAL_PATTERN_INIT
-- Performing Test COMPILER_SUPPORTS_TRIVIAL_PATTERN_INIT - Success
-- Performing Test COMPILER_SUPPORTS_TRIVIAL_ZERO_INIT
-- Performing Test COMPILER_SUPPORTS_TRIVIAL_ZERO_INIT - Success
-- Initializing trivial variables (-ftrivial-auto-var-init=zero)
-- Found Gettext: /nix/store/69lid8xyqwl0fx6f4czvdbqwjl85bm6a-gettext-0.22.5/bin/msgmerge (found version "0.22.5")
-- Found OpenGL: /nix/store/2y71rl5mnazwnpwpcq07xx97jl7sy5lh-apple-sdk-11.3/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/OpenGL.framework
-- Found GLEW: /nix/store/1z3zaa9q5hz1lr047jkfpzdzywy81lr4-glew-2.2.0-dev/include
-- Check for installed GLEW -- found
-- Found GLM: /nix/store/m6mdzmi1fyy2b9mvfmq1rg2a8qh9fr7b-glm-1.0.1/include (found suitable version "1.0.1.0", minimum required is "0.9.8")
-- Found ZLIB: /nix/store/5s3b3s1kc2i2y9j8zcm03nphg7lmcxrg-zlib-1.3.1/lib/libz.dylib (found version "1.3.1")
-- Found CURL: /nix/store/ifcj5pbackbazl7b91g64m3kbd4v1q01-curl-8.11.0/lib/libcurl.dylib (found version "8.11.0")
-- Found PkgConfig: /nix/store/8q86l30fjpgf800jwahdn4kylm99ibg5-pkg-config-wrapper-0.29.2/bin/pkg-config (found version "0.29.2")
-- Checking for module 'cairo'
--   Found cairo, version 1.18.2
-- Found Cairo: /nix/store/34lcgfy8rqxl2giyas2j38qnggsld82j-cairo-1.18.2/lib/libcairo.dylib (found suitable version "1.18.2", minimum required is "1.12")
-- Checking for module 'pixman-1'
--   Found pixman-1, version 0.44.2
-- Found Pixman: /nix/store/spwqayk05c3mxhi7sr1x9xspa9216dqr-pixman-0.44.2/lib/libpixman-1.dylib (found suitable version "0.44.2", minimum required is "0.30")
-- Checking for one of the modules 'libgit2'
Package libpcre2-8 was not found in the pkg-config search path.
Perhaps you should add the directory containing `libpcre2-8.pc'
to the PKG_CONFIG_PATH environment variable
Package 'libpcre2-8', required by 'libgit2', not found
Package libpcre2-8 was not found in the pkg-config search path.
Perhaps you should add the directory containing `libpcre2-8.pc'
to the PKG_CONFIG_PATH environment variable
Package 'libpcre2-8', required by 'libgit2', not found
Package libpcre2-8 was not found in the pkg-config search path.
Perhaps you should add the directory containing `libpcre2-8.pc'
to the PKG_CONFIG_PATH environment variable
Package 'libpcre2-8', required by 'libgit2', not found
Package libpcre2-8 was not found in the pkg-config search path.
Perhaps you should add the directory containing `libpcre2-8.pc'
to the PKG_CONFIG_PATH environment variable
Package 'libpcre2-8', required by 'libgit2', not found
-- Found libgit2: /nix/store/1q5kzfka1jc0xpmykyl34zcvlaiw577r-libgit2-1.8.4-lib/lib/libgit2.dylib
CMake Warning (dev) at CMakeLists.txt:807 (find_package):
  Policy CMP0167 is not set: The FindBoost module is removed.  Run "cmake
  --help-policy CMP0167" for policy details.  Use the cmake_policy command to
  set the policy and suppress this warning.

This warning is for project developers.  Use -Wno-dev to suppress it.

-- Found Boost: /nix/store/gjbd4dvxahrhpazz0mf005jqfhcd650d-boost-1.86.0-dev/lib/cmake/Boost-1.86.0/BoostConfig.cmake (found suitable version "1.86.0", minimum required is "1.71.0") found components: locale unit_tes>
-- Found Freetype: /nix/store/zdvzrlc9c6bk5krm6g0m2xva5536kqx0-freetype-2.13.3/lib/libfreetype.dylib (found version "2.13.3")
Package sysprof-capture-4 was not found in the pkg-config search path.
Perhaps you should add the directory containing `sysprof-capture-4.pc'
to the PKG_CONFIG_PATH environment variable
Package 'sysprof-capture-4', required by 'glib-2.0', not found
Package sysprof-capture-4 was not found in the pkg-config search path.
Perhaps you should add the directory containing `sysprof-capture-4.pc'
to the PKG_CONFIG_PATH environment variable
Package 'sysprof-capture-4', required by 'glib-2.0', not found
Package sysprof-capture-4 was not found in the pkg-config search path.
Perhaps you should add the directory containing `sysprof-capture-4.pc'
to the PKG_CONFIG_PATH environment variable
Package 'sysprof-capture-4', required by 'glib-2.0', not found
Package sysprof-capture-4 was not found in the pkg-config search path.
Perhaps you should add the directory containing `sysprof-capture-4.pc'
to the PKG_CONFIG_PATH environment variable
Package 'sysprof-capture-4', required by 'glib-2.0', not found
-- Found the following HarfBuzz libraries:
--  HarfBuzz (required): /nix/store/ffh600vd6bhcj9y0ayv4d5kmy8yjpyyr-harfbuzz-10.1.0/lib/libharfbuzz.dylib
-- Found HarfBuzz: /nix/store/jc1hpgns6synd5hh8h8c3jpy6k2avgmg-harfbuzz-10.1.0-dev/include/harfbuzz (found version "10.1.0")
-- Found Fontconfig: /nix/store/2hzpfj0iq63yrsnsb8826izw7r3457qp-fontconfig-2.15.0-lib/lib/libfontconfig.dylib (found version "2.15.0")
-- Checking for module 'ngspice'
--   No package 'ngspice' found

*** NGSPICE library missing ***
Most of ngspice packages do not provide the required libngspice library.
You can either compile ngspice configured with --with-ngshared parameter
or run a script that does the job for you:
  cd ./tools/build
  chmod +x get_libngspice_so.sh
  ./get_libngspice_so.sh
  sudo ./get_libngspice_so.sh install

CMake Error at /nix/store/x8qyfphi04lhj621if89f8il33v9dnny-cmake-3.30.5/share/cmake-3.30/Modules/FindPackageHandleStandardArgs.cmake:233 (message):
  Could NOT find ngspice (missing: NGSPICE_INCLUDE_DIR NGSPICE_LIBRARY
  NGSPICE_DLL)
Call Stack (most recent call first):
  /nix/store/x8qyfphi04lhj621if89f8il33v9dnny-cmake-3.30.5/share/cmake-3.30/Modules/FindPackageHandleStandardArgs.cmake:603 (_FPHSA_FAILURE_MESSAGE)
  cmake/Findngspice.cmake:162 (find_package_handle_standard_args)
  CMakeLists.txt:828 (find_package)


-- Configuring incomplete, errors occurred!
```
