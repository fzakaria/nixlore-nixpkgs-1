From: "TimoVerbrugghe" <TimoVerbrugghe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: emulationstation-de
Date: Sat, 08 Feb 2025 12:01:25 +0000
Message-ID: <380330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380330
X-GitHub-Login: TimoVerbrugghe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

Build fails with emulationstation-de on nixpkgs unstable. Nix log output found below. emulationstation-de just added to environment.systemPackages as part of my flake. Built normally a few weeks ago.

Relevant section of my flake:

```
environment.systemPackages = with pkgs; [
    emulationstation-de
];
```

Nix Log Output found below.

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output

```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/b864rd7cpiwqdfi2vv3lwfwx444i64xs-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/5aq6x78l0c8v7vd7qgf2lvb9j8ihipdv-001-add-nixpkgs-retroarch-cores.patch
patching file resources/systems/linux/es_find_rules.xml
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
fixing cmake files...
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Rel>
-- The C compiler identification is GNU 14.2.1
-- The CXX compiler identification is GNU 14.2.1
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/4ijy8jbsiqmj37avrk83gn2m903486mr-gcc-wrapper-14-20241116/bin/gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/4ijy8jbsiqmj37avrk83gn2m903486mr-gcc-wrapper-14-20241116/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Found OpenGL: /nix/store/8a6na7jyfg3dr9z7pksijpp832632j98-libglvnd-1.7.0/lib/libOpenGL.so
-- Found CURL: /nix/store/a6lkdradawy6ybr5kv9lh5x5rwa2aa30-curl-8.11.1/lib/libcurl.so (found version "8.11.1")
-- Checking for module 'libavcodec'
--   Found libavcodec, version 61.19.100
--   /nix/store/0m1yglkr9vqnqjy7f74zhmbw45iyq2r3-ffmpeg-7.1-lib/lib/libavcodec.so
-- Checking for module 'libavfilter'
--   Found libavfilter, version 10.4.100
--   /nix/store/0m1yglkr9vqnqjy7f74zhmbw45iyq2r3-ffmpeg-7.1-lib/lib/libavfilter.so
-- Checking for module 'libavformat'
--   Found libavformat, version 61.7.100
--   /nix/store/0m1yglkr9vqnqjy7f74zhmbw45iyq2r3-ffmpeg-7.1-lib/lib/libavformat.so
-- Checking for module 'libavutil'
--   Found libavutil, version 59.39.100
--   /nix/store/0m1yglkr9vqnqjy7f74zhmbw45iyq2r3-ffmpeg-7.1-lib/lib/libavutil.so
-- Looking for FreeImage...
-- Found PkgConfig: /nix/store/zbpskag55c4qvpzjvwrlxqs40lj65mwn-pkg-config-wrapper-0.29.2/bin/pkg-config (found version "0.29.2")
-- Checking for module 'freeimage'
--   No package 'freeimage' found
-- Found FreeImage: optimized;/nix/store/06cn5frvpg0winp2nv6myy1ggz57mxps-freeimage-unstable-2021-11-01/lib/libfreeimage.so;debug;/nix/store/06cn5frvpg0winp>
-- Found Freetype: /nix/store/4wv9v4iqai3hmycw9y5iv49bgfcdc6ya-freetype-2.13.3/lib/libfreetype.so (found version "2.13.3")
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
--  HarfBuzz (required): /nix/store/sigq94wmf4plxq6lmj28q5xsyhmq3y7x-harfbuzz-10.1.0/lib/libharfbuzz.so
-- Found HarfBuzz: /nix/store/2pagm8kxwj76mp41p502109ylzqq773q-harfbuzz-10.1.0-dev/include/harfbuzz (found version "10.1.0")
-- Found ICU: /nix/store/87rwn67mr6ndb3ml12rk559pwidny18q-icu4c-74.2/lib/libicuuc.so (found version "74.2.0")
-- Found Intl: /nix/store/6aci60gk5wj4bjj1rygzbkc6ximmsm17-glibc-2.40-66-dev/include
-- Found Libgit2: /nix/store/lgkbq1q5qklfbwp00m3xcpy1pgp0lfpn-libgit2-1.9.0-lib/lib/libgit2.so
-- Checking for module 'pugixml>=1.09'
--   Found pugixml, version 1.14
-- Found Pugixml: /nix/store/n55v91xk89bzhc97xmydn8cgax134hx1-pugixml-1.14/lib/libpugixml.a
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Success
-- Found Threads: TRUE
-- Found SDL2: /nix/store/y0vi3axnpydl85krg5z3202fc9nww60z-SDL2-2.30.11/lib/libSDL2.so
-- Found ALSA: /nix/store/crzf75f33p8jaids1brwsqg5psx01g5f-alsa-lib-1.2.13/lib/libasound.so (found version "1.2.13")
-- Compiler is GNU/GCC
-- Build type is Release
-- Building without application updater
-- Installation prefix is set to /nix/store/22v0chv7c5jssfbj4cjrriv36vkdj0m2-emulationstation-de-3.1.1
CMake Warning (dev) at locale/CMakeLists.txt:28 (add_custom_command):
  Exactly one of PRE_BUILD, PRE_LINK, or POST_BUILD must be given.  Assuming
  POST_BUILD to preserve backward compatibility.

  Policy CMP0175 is not set: add_custom_command() rejects invalid arguments.
  Run "cmake --help-policy CMP0175" for policy details.  Use the cmake_policy
  command to set the policy and suppress this warning.
This warning is for project developers.  Use -Wno-dev to suppress it.

CMake Warning (dev) at locale/CMakeLists.txt:30 (add_custom_command):
  Exactly one of PRE_BUILD, PRE_LINK, or POST_BUILD must be given.  Assuming
  POST_BUILD to preserve backward compatibility.

  Policy CMP0175 is not set: add_custom_command() rejects invalid arguments.
  Run "cmake --help-policy CMP0175" for policy details.  Use the cmake_policy
  command to set the policy and suppress this warning.
This warning is for project developers.  Use -Wno-dev to suppress it.

CMake Warning (dev) at locale/CMakeLists.txt:28 (add_custom_command):
  Exactly one of PRE_BUILD, PRE_LINK, or POST_BUILD must be given.  Assuming
  POST_BUILD to preserve backward compatibility.

  Policy CMP0175 is not set: add_custom_command() rejects invalid arguments.
  Run "cmake --help-policy CMP0175" for policy details.  Use the cmake_policy
  command to set the policy and suppress this warning.
This warning is for project developers.  Use -Wno-dev to suppress it.

CMake Warning (dev) at locale/CMakeLists.txt:30 (add_custom_command):
  Exactly one of PRE_BUILD, PRE_LINK, or POST_BUILD must be given.  Assuming
  POST_BUILD to preserve backward compatibility.

  Policy CMP0175 is not set: add_custom_command() rejects invalid arguments.
  Run "cmake --help-policy CMP0175" for policy details.  Use the cmake_policy
  command to set the policy and suppress this warning.
This warning is for project developers.  Use -Wno-dev to suppress it.

CMake Warning (dev) at locale/CMakeLists.txt:28 (add_custom_command):
  Exactly one of PRE_BUILD, PRE_LINK, or POST_BUILD must be given.  Assuming
  POST_BUILD to preserve backward compatibility.

  Policy CMP0175 is not set: add_custom_command() rejects invalid arguments.
  Run "cmake --help-policy CMP0175" for policy details.  Use the cmake_policy
  command to set the policy and suppress this warning.
This warning is for project developers.  Use -Wno-dev to suppress it.

CMake Warning (dev) at locale/CMakeLists.txt:30 (add_custom_command):
  Exactly one of PRE_BUILD, PRE_LINK, or POST_BUILD must be given.  Assuming
  POST_BUILD to preserve backward compatibility.

  Policy CMP0175 is not set: add_custom_command() rejects invalid arguments.
  Run "cmake --help-policy CMP0175" for policy details.  Use the cmake_policy
  command to set the policy and suppress this warning.
This warning is for project developers.  Use -Wno-dev to suppress it.

CMake Warning (dev) at locale/CMakeLists.txt:28 (add_custom_command):
  Exactly one of PRE_BUILD, PRE_LINK, or POST_BUILD must be given.  Assuming
  POST_BUILD to preserve backward compatibility.

  Policy CMP0175 is not set: add_custom_command() rejects invalid arguments.
  Run "cmake --help-policy CMP0175" for policy details.  Use the cmake_policy
  command to set the policy and suppress this warning.
This warning is for project developers.  Use -Wno-dev to suppress it.

CMake Warning (dev) at locale/CMakeLists.txt:30 (add_custom_command):
  Exactly one of PRE_BUILD, PRE_LINK, or POST_BUILD must be given.  Assuming
  POST_BUILD to preserve backward compatibility.

  Policy CMP0175 is not set: add_custom_command() rejects invalid arguments.
  Run "cmake --help-policy CMP0175" for policy details.  Use the cmake_policy
  command to set the policy and suppress this warning.
This warning is for project developers.  Use -Wno-dev to suppress it.

CMake Warning (dev) at locale/CMakeLists.txt:28 (add_custom_command):
  Exactly one of PRE_BUILD, PRE_LINK, or POST_BUILD must be given.  Assuming
  POST_BUILD to preserve backward compatibility.

  Policy CMP0175 is not set: add_custom_command() rejects invalid arguments.
  Run "cmake --help-policy CMP0175" for policy details.  Use the cmake_policy
  command to set the policy and suppress this warning.
This warning is for project developers.  Use -Wno-dev to suppress it.

CMake Warning (dev) at locale/CMakeLists.txt:30 (add_custom_command):
  Exactly one of PRE_BUILD, PRE_LINK, or POST_BUILD must be given.  Assuming
  POST_BUILD to preserve backward compatibility.

  Policy CMP0175 is not set: add_custom_command() rejects invalid arguments.
  Run "cmake --help-policy CMP0175" for policy details.  Use the cmake_policy
  command to set the policy and suppress this warning.
This warning is for project developers.  Use -Wno-dev to suppress it.

CMake Warning (dev) at locale/CMakeLists.txt:28 (add_custom_command):
  Exactly one of PRE_BUILD, PRE_LINK, or POST_BUILD must be given.  Assuming
  POST_BUILD to preserve backward compatibility.

  Policy CMP0175 is not set: add_custom_command() rejects invalid arguments.
  Run "cmake --help-policy CMP0175" for policy details.  Use the cmake_policy
  command to set the policy and suppress this warning.
This warning is for project developers.  Use -Wno-dev to suppress it.

CMake Warning (dev) at locale/CMakeLists.txt:30 (add_custom_command):
  Exactly one of PRE_BUILD, PRE_LINK, or POST_BUILD must be given.  Assuming
  POST_BUILD to preserve backward compatibility.

  Policy CMP0175 is not set: add_custom_command() rejects invalid arguments.
  Run "cmake --help-policy CMP0175" for policy details.  Use the cmake_policy
  command to set the policy and suppress this warning.
This warning is for project developers.  Use -Wno-dev to suppress it.

CMake Warning (dev) at locale/CMakeLists.txt:28 (add_custom_command):
  Exactly one of PRE_BUILD, PRE_LINK, or POST_BUILD must be given.  Assuming
  POST_BUILD to preserve backward compatibility.

  Policy CMP0175 is not set: add_custom_command() rejects invalid arguments.
  Run "cmake --help-policy CMP0175" for policy details.  Use the cmake_policy
  command to set the policy and suppress this warning.
This warning is for project developers.  Use -Wno-dev to suppress it.

CMake Warning (dev) at locale/CMakeLists.txt:30 (add_custom_command):
  Exactly one of PRE_BUILD, PRE_LINK, or POST_BUILD must be given.  Assuming
  POST_BUILD to preserve backward compatibility.

  Policy CMP0175 is not set: add_custom_command() rejects invalid arguments.
  Run "cmake --help-policy CMP0175" for policy details.  Use the cmake_policy
  command to set the policy and suppress this warning.
This warning is for project developers.  Use -Wno-dev to suppress it.

CMake Warning (dev) at locale/CMakeLists.txt:28 (add_custom_command):
  Exactly one of PRE_BUILD, PRE_LINK, or POST_BUILD must be given.  Assuming
  POST_BUILD to preserve backward compatibility.

  Policy CMP0175 is not set: add_custom_command() rejects invalid arguments.
  Run "cmake --help-policy CMP0175" for policy details.  Use the cmake_policy
  command to set the policy and suppress this warning.
This warning is for project developers.  Use -Wno-dev to suppress it.

CMake Warning (dev) at locale/CMakeLists.txt:30 (add_custom_command):
  Exactly one of PRE_BUILD, PRE_LINK, or POST_BUILD must be given.  Assuming
  POST_BUILD to preserve backward compatibility.

  Policy CMP0175 is not set: add_custom_command() rejects invalid arguments.
  Run "cmake --help-policy CMP0175" for policy details.  Use the cmake_policy
  command to set the policy and suppress this warning.
This warning is for project developers.  Use -Wno-dev to suppress it.

CMake Warning (dev) at locale/CMakeLists.txt:28 (add_custom_command):
  Exactly one of PRE_BUILD, PRE_LINK, or POST_BUILD must be given.  Assuming
  POST_BUILD to preserve backward compatibility.

  Policy CMP0175 is not set: add_custom_command() rejects invalid arguments.
  Run "cmake --help-policy CMP0175" for policy details.  Use the cmake_policy
  command to set the policy and suppress this warning.
This warning is for project developers.  Use -Wno-dev to suppress it.

CMake Warning (dev) at locale/CMakeLists.txt:30 (add_custom_command):
  Exactly one of PRE_BUILD, PRE_LINK, or POST_BUILD must be given.  Assuming
  POST_BUILD to preserve backward compatibility.

  Policy CMP0175 is not set: add_custom_command() rejects invalid arguments.
  Run "cmake --help-policy CMP0175" for policy details.  Use the cmake_policy
  command to set the policy and suppress this warning.
This warning is for project developers.  Use -Wno-dev to suppress it.

CMake Warning (dev) at locale/CMakeLists.txt:28 (add_custom_command):
  Exactly one of PRE_BUILD, PRE_LINK, or POST_BUILD must be given.  Assuming
  POST_BUILD to preserve backward compatibility.

  Policy CMP0175 is not set: add_custom_command() rejects invalid arguments.
  Run "cmake --help-policy CMP0175" for policy details.  Use the cmake_policy
  command to set the policy and suppress this warning.
This warning is for project developers.  Use -Wno-dev to suppress it.

CMake Warning (dev) at locale/CMakeLists.txt:30 (add_custom_command):
  Exactly one of PRE_BUILD, PRE_LINK, or POST_BUILD must be given.  Assuming
  POST_BUILD to preserve backward compatibility.

  Policy CMP0175 is not set: add_custom_command() rejects invalid arguments.
  Run "cmake --help-policy CMP0175" for policy details.  Use the cmake_policy
  command to set the policy and suppress this warning.
This warning is for project developers.  Use -Wno-dev to suppress it.

CMake Warning (dev) at locale/CMakeLists.txt:28 (add_custom_command):
  Exactly one of PRE_BUILD, PRE_LINK, or POST_BUILD must be given.  Assuming
  POST_BUILD to preserve backward compatibility.

  Policy CMP0175 is not set: add_custom_command() rejects invalid arguments.
  Run "cmake --help-policy CMP0175" for policy details.  Use the cmake_policy
  command to set the policy and suppress this warning.
This warning is for project developers.  Use -Wno-dev to suppress it.

CMake Warning (dev) at locale/CMakeLists.txt:30 (add_custom_command):
  Exactly one of PRE_BUILD, PRE_LINK, or POST_BUILD must be given.  Assuming
  POST_BUILD to preserve backward compatibility.

  Policy CMP0175 is not set: add_custom_command() rejects invalid arguments.
  Run "cmake --help-policy CMP0175" for policy details.  Use the cmake_policy
  command to set the policy and suppress this warning.
This warning is for project developers.  Use -Wno-dev to suppress it.

CMake Warning (dev) at locale/CMakeLists.txt:28 (add_custom_command):
  Exactly one of PRE_BUILD, PRE_LINK, or POST_BUILD must be given.  Assuming
  POST_BUILD to preserve backward compatibility.

  Policy CMP0175 is not set: add_custom_command() rejects invalid arguments.
  Run "cmake --help-policy CMP0175" for policy details.  Use the cmake_policy
  command to set the policy and suppress this warning.
This warning is for project developers.  Use -Wno-dev to suppress it.

CMake Warning (dev) at locale/CMakeLists.txt:30 (add_custom_command):
  Exactly one of PRE_BUILD, PRE_LINK, or POST_BUILD must be given.  Assuming
  POST_BUILD to preserve backward compatibility.

  Policy CMP0175 is not set: add_custom_command() rejects invalid arguments.
  Run "cmake --help-policy CMP0175" for policy details.  Use the cmake_policy
  command to set the policy and suppress this warning.
This warning is for project developers.  Use -Wno-dev to suppress it.

CMake Warning (dev) at locale/CMakeLists.txt:28 (add_custom_command):
  Exactly one of PRE_BUILD, PRE_LINK, or POST_BUILD must be given.  Assuming
  POST_BUILD to preserve backward compatibility.

  Policy CMP0175 is not set: add_custom_command() rejects invalid arguments.
  Run "cmake --help-policy CMP0175" for policy details.  Use the cmake_policy
  command to set the policy and suppress this warning.
This warning is for project developers.  Use -Wno-dev to suppress it.

CMake Warning (dev) at locale/CMakeLists.txt:30 (add_custom_command):
  Exactly one of PRE_BUILD, PRE_LINK, or POST_BUILD must be given.  Assuming
  POST_BUILD to preserve backward compatibility.

  Policy CMP0175 is not set: add_custom_command() rejects invalid arguments.
  Run "cmake --help-policy CMP0175" for policy details.  Use the cmake_policy
  command to set the policy and suppress this warning.
This warning is for project developers.  Use -Wno-dev to suppress it.

CMake Warning (dev) at locale/CMakeLists.txt:28 (add_custom_command):
  Exactly one of PRE_BUILD, PRE_LINK, or POST_BUILD must be given.  Assuming
  POST_BUILD to preserve backward compatibility.

  Policy CMP0175 is not set: add_custom_command() rejects invalid arguments.
  Run "cmake --help-policy CMP0175" for policy details.  Use the cmake_policy
  command to set the policy and suppress this warning.
This warning is for project developers.  Use -Wno-dev to suppress it.

CMake Warning (dev) at locale/CMakeLists.txt:30 (add_custom_command):
  Exactly one of PRE_BUILD, PRE_LINK, or POST_BUILD must be given.  Assuming
  POST_BUILD to preserve backward compatibility.

  Policy CMP0175 is not set: add_custom_command() rejects invalid arguments.
  Run "cmake --help-policy CMP0175" for policy details.  Use the cmake_policy
  command to set the policy and suppress this warning.
This warning is for project developers.  Use -Wno-dev to suppress it.

CMake Warning (dev) at locale/CMakeLists.txt:28 (add_custom_command):
  Exactly one of PRE_BUILD, PRE_LINK, or POST_BUILD must be given.  Assuming
  POST_BUILD to preserve backward compatibility.

  Policy CMP0175 is not set: add_custom_command() rejects invalid arguments.
  Run "cmake --help-policy CMP0175" for policy details.  Use the cmake_policy
  command to set the policy and suppress this warning.
This warning is for project developers.  Use -Wno-dev to suppress it.

CMake Warning (dev) at locale/CMakeLists.txt:30 (add_custom_command):
  Exactly one of PRE_BUILD, PRE_LINK, or POST_BUILD must be given.  Assuming
  POST_BUILD to preserve backward compatibility.

  Policy CMP0175 is not set: add_custom_command() rejects invalid arguments.
  Run "cmake --help-policy CMP0175" for policy details.  Use the cmake_policy
  command to set the policy and suppress this warning.
This warning is for project developers.  Use -Wno-dev to suppress it.

CMake Warning (dev) at locale/CMakeLists.txt:28 (add_custom_command):
  Exactly one of PRE_BUILD, PRE_LINK, or POST_BUILD must be given.  Assuming
  POST_BUILD to preserve backward compatibility.

  Policy CMP0175 is not set: add_custom_command() rejects invalid arguments.
  Run "cmake --help-policy CMP0175" for policy details.  Use the cmake_policy
  command to set the policy and suppress this warning.
This warning is for project developers.  Use -Wno-dev to suppress it.

CMake Warning (dev) at locale/CMakeLists.txt:30 (add_custom_command):
  Exactly one of PRE_BUILD, PRE_LINK, or POST_BUILD must be given.  Assuming
  POST_BUILD to preserve backward compatibility.

  Policy CMP0175 is not set: add_custom_command() rejects invalid arguments.
  Run "cmake --help-policy CMP0175" for policy details.  Use the cmake_policy
  command to set the policy and suppress this warning.
This warning is for project developers.  Use -Wno-dev to suppress it.

CMake Warning (dev) at locale/CMakeLists.txt:33 (add_custom_command):
  Exactly one of PRE_BUILD, PRE_LINK, or POST_BUILD must be given.  Assuming
  POST_BUILD to preserve backward compatibility.

  Policy CMP0175 is not set: add_custom_command() rejects invalid arguments.
  Run "cmake --help-policy CMP0175" for policy details.  Use the cmake_policy
  command to set the policy and suppress this warning.
This warning is for project developers.  Use -Wno-dev to suppress it.

-- Found Poppler: /nix/store/5bcznacm41vyd879bqyj985ssascbkd5-poppler-glib-24.02.0/lib/libpoppler.so
-- The ASM compiler identification is GNU
-- Found assembler: /nix/store/4ijy8jbsiqmj37avrk83gn2m903486mr-gcc-wrapper-14-20241116/bin/gcc
-- Configuring done (4.1s)
-- Generating done (0.4s)
CMake Warning:
  Manually-specified variables were not used by the project:

    BUILD_TESTING
    CMAKE_INSTALL_BINDIR
    CMAKE_INSTALL_DOCDIR
    CMAKE_INSTALL_INCLUDEDIR
    CMAKE_INSTALL_INFODIR
    CMAKE_INSTALL_LIBDIR
    CMAKE_INSTALL_LIBEXECDIR
    CMAKE_INSTALL_LOCALEDIR
    CMAKE_INSTALL_MANDIR
    CMAKE_INSTALL_OLDINCLUDEDIR
    CMAKE_INSTALL_SBINDIR
    CMAKE_POLICY_DEFAULT_CMP0025


-- Build files have been written to: /build/source/build
cmake: enabled parallel building
cmake: enabled parallel installing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j20 SHELL=/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/bash
Compiling message catalog for locale ca_ES
802 translated messages.
Compiling message catalog for locale de_DE
802 translated messages.
Compiling message catalog for locale en_GB
802 translated messages.
Compiling message catalog for locale en_US
802 translated messages.
Compiling message catalog for locale es_ES
802 translated messages.
Compiling message catalog for locale fr_FR
802 translated messages.
Compiling message catalog for locale it_IT
802 translated messages.
Compiling message catalog for locale ja_JP
802 translated messages.
Compiling message catalog for locale ko_KR
802 translated messages.
Compiling message catalog for locale nl_NL
802 translated messages.
Compiling message catalog for locale pl_PL
802 translated messages.
Compiling message catalog for locale pt_BR
802 translated messages.
Compiling message catalog for locale ro_RO
802 translated messages.
Compiling message catalog for locale ru_RU
802 translated messages.
Compiling message catalog for locale sv_SE
802 translated messages.
Compiling message catalog for locale zh_CN
802 translated messages.

[  0%] Built target localization
[  0%] Building CXX object es-pdf-converter/CMakeFiles/es-pdf-convert.dir/src/ConvertPDF.cpp.o
[  1%] Building CXX object es-pdf-converter/CMakeFiles/es-pdf-convert.dir/src/main.cpp.o
[  2%] Linking CXX executable /build/source/es-pdf-convert
[  2%] Built target es-pdf-convert
[  2%] Building CXX object external/lunasvg/CMakeFiles/lunasvg.dir/source/lunasvg.cpp.o
[  3%] Building CXX object external/lunasvg/CMakeFiles/lunasvg.dir/source/element.cpp.o
[  3%] Building CXX object external/lunasvg/CMakeFiles/lunasvg.dir/source/parser.cpp.o
[  4%] Building CXX object external/lunasvg/CMakeFiles/lunasvg.dir/source/property.cpp.o
[  5%] Building CXX object external/lunasvg/CMakeFiles/lunasvg.dir/source/canvas.cpp.o
[  6%] Building CXX object external/lunasvg/CMakeFiles/lunasvg.dir/source/clippathelement.cpp.o
[  7%] Building CXX object external/lunasvg/CMakeFiles/lunasvg.dir/source/styleelement.cpp.o
[ 10%] Building CXX object external/lunasvg/CMakeFiles/lunasvg.dir/source/geometryelement.cpp.o
[ 10%] Building CXX object external/lunasvg/CMakeFiles/lunasvg.dir/source/maskelement.cpp.o
[ 11%] Building CXX object external/lunasvg/CMakeFiles/lunasvg.dir/source/paintelement.cpp.o
[  6%] Building CXX object external/lunasvg/CMakeFiles/lunasvg.dir/source/stopelement.cpp.o
[ 12%] Building CXX object external/lunasvg/CMakeFiles/lunasvg.dir/source/styledelement.cpp.o
[ 12%] Building CXX object external/lunasvg/CMakeFiles/lunasvg.dir/source/gelement.cpp.o
[ 12%] Building CXX object external/lunasvg/CMakeFiles/lunasvg.dir/source/layoutcontext.cpp.o
[  6%] Building CXX object external/lunasvg/CMakeFiles/lunasvg.dir/source/markerelement.cpp.o
[  6%] Building CXX object external/lunasvg/CMakeFiles/lunasvg.dir/source/defselement.cpp.o
[ 13%] Building CXX object external/lunasvg/CMakeFiles/lunasvg.dir/source/symbolelement.cpp.o
[  6%] Building CXX object external/lunasvg/CMakeFiles/lunasvg.dir/source/graphicselement.cpp.o
[ 13%] Building CXX object external/lunasvg/CMakeFiles/lunasvg.dir/source/svgelement.cpp.o
[ 13%] Building CXX object external/lunasvg/CMakeFiles/lunasvg.dir/source/useelement.cpp.o
[ 14%] Building C object external/lunasvg/CMakeFiles/lunasvg.dir/3rdparty/plutovg/plutovg.c.o
[ 14%] Building C object external/lunasvg/CMakeFiles/lunasvg.dir/3rdparty/plutovg/plutovg-paint.c.o
[ 15%] Building C object external/lunasvg/CMakeFiles/lunasvg.dir/3rdparty/plutovg/plutovg-geometry.c.o
[ 16%] Building C object external/lunasvg/CMakeFiles/lunasvg.dir/3rdparty/plutovg/plutovg-blend.c.o
[ 16%] Building C object external/lunasvg/CMakeFiles/lunasvg.dir/3rdparty/plutovg/plutovg-rle.c.o
[ 17%] Building C object external/lunasvg/CMakeFiles/lunasvg.dir/3rdparty/plutovg/plutovg-dash.c.o
[ 17%] Building C object external/lunasvg/CMakeFiles/lunasvg.dir/3rdparty/plutovg/plutovg-ft-raster.c.o
[ 18%] Building C object external/lunasvg/CMakeFiles/lunasvg.dir/3rdparty/plutovg/plutovg-ft-stroker.c.o
[ 18%] Building C object external/lunasvg/CMakeFiles/lunasvg.dir/3rdparty/plutovg/plutovg-ft-math.c.o
[ 19%] Linking CXX static library /build/source/liblunasvg.a
[ 19%] Built target lunasvg
[ 19%] Building CXX object external/rlottie/CMakeFiles/rlottie.dir/src/vector/freetype/v_ft_raster.cpp.o
[ 20%] Building CXX object external/rlottie/CMakeFiles/rlottie.dir/src/vector/freetype/v_ft_stroker.cpp.o
[ 21%] Building CXX object external/rlottie/CMakeFiles/rlottie.dir/src/vector/freetype/v_ft_math.cpp.o
[ 22%] Building CXX object external/rlottie/CMakeFiles/rlottie.dir/src/vector/vrect.cpp.o
[ 22%] Building CXX object external/rlottie/CMakeFiles/rlottie.dir/src/vector/stb/stb_image.cpp.o
[ 22%] Building CXX object external/rlottie/CMakeFiles/rlottie.dir/src/vector/vdasher.cpp.o
[ 22%] Building CXX object external/rlottie/CMakeFiles/rlottie.dir/src/vector/vpainter.cpp.o
[ 23%] Building CXX object external/rlottie/CMakeFiles/rlottie.dir/src/vector/vdrawhelper_common.cpp.o
[ 24%] Building CXX object external/rlottie/CMakeFiles/rlottie.dir/src/vector/vbitmap.cpp.o
[ 25%] Building CXX object external/rlottie/CMakeFiles/rlottie.dir/src/vector/vbrush.cpp.o
[ 25%] Building CXX object external/rlottie/CMakeFiles/rlottie.dir/src/vector/vdrawhelper.cpp.o
[ 26%] Building CXX object external/rlottie/CMakeFiles/rlottie.dir/src/vector/vdrawhelper_sse2.cpp.o
[ 26%] Building CXX object external/rlottie/CMakeFiles/rlottie.dir/src/vector/vdrawhelper_neon.cpp.o
[ 27%] Building CXX object external/rlottie/CMakeFiles/rlottie.dir/src/vector/vrle.cpp.o
[ 27%] Building CXX object external/rlottie/CMakeFiles/rlottie.dir/src/vector/vpathmesure.cpp.o
[ 28%] Building CXX object external/rlottie/CMakeFiles/rlottie.dir/src/vector/vpath.cpp.o
[ 29%] Building CXX object external/rlottie/CMakeFiles/rlottie.dir/src/vector/vmatrix.cpp.o
[ 29%] Building CXX object external/rlottie/CMakeFiles/rlottie.dir/src/vector/velapsedtimer.cpp.o
[ 30%] Building CXX object external/rlottie/CMakeFiles/rlottie.dir/src/vector/vdebug.cpp.o
[ 30%] Building CXX object external/rlottie/CMakeFiles/rlottie.dir/src/vector/vinterpolator.cpp.o
[ 31%] Building CXX object external/rlottie/CMakeFiles/rlottie.dir/src/vector/vbezier.cpp.o
[ 32%] Building CXX object external/rlottie/CMakeFiles/rlottie.dir/src/vector/vraster.cpp.o
[ 32%] Building CXX object external/rlottie/CMakeFiles/rlottie.dir/src/vector/vdrawable.cpp.o
[ 33%] Building CXX object external/rlottie/CMakeFiles/rlottie.dir/src/vector/vimageloader.cpp.o
[ 33%] Building CXX object external/rlottie/CMakeFiles/rlottie.dir/src/vector/varenaalloc.cpp.o
[ 34%] Building CXX object external/rlottie/CMakeFiles/rlottie.dir/src/lottie/zip/zip.cpp.o
[ 34%] Building CXX object external/rlottie/CMakeFiles/rlottie.dir/src/lottie/lottieitem.cpp.o
[ 35%] Building CXX object external/rlottie/CMakeFiles/rlottie.dir/src/lottie/lottieitem_capi.cpp.o
[ 36%] Building CXX object external/rlottie/CMakeFiles/rlottie.dir/src/lottie/lottieloader.cpp.o
[ 36%] Building CXX object external/rlottie/CMakeFiles/rlottie.dir/src/lottie/lottiemodel.cpp.o
[ 37%] Building CXX object external/rlottie/CMakeFiles/rlottie.dir/src/lottie/lottieproxymodel.cpp.o
[ 37%] Building CXX object external/rlottie/CMakeFiles/rlottie.dir/src/lottie/lottieparser.cpp.o
[ 38%] Building CXX object external/rlottie/CMakeFiles/rlottie.dir/src/lottie/lottieanimation.cpp.o
[ 38%] Building CXX object external/rlottie/CMakeFiles/rlottie.dir/src/lottie/lottiekeypath.cpp.o
[ 39%] Building CXX object external/rlottie/CMakeFiles/rlottie.dir/src/binding/c/lottieanimation_capi.cpp.o
[ 40%] Linking CXX static library /build/source/librlottie.a
[ 40%] Built target rlottie
[ 41%] Building CXX object es-core/CMakeFiles/es-core.dir/src/CECInput.cpp.o
[ 41%] Building CXX object es-core/CMakeFiles/es-core.dir/src/AudioManager.cpp.o
[ 41%] Building CXX object es-core/CMakeFiles/es-core.dir/src/GuiComponent.cpp.o
[ 42%] Building CXX object es-core/CMakeFiles/es-core.dir/src/HelpStyle.cpp.o
[ 43%] Building CXX object es-core/CMakeFiles/es-core.dir/src/InputConfig.cpp.o
[ 43%] Building CXX object es-core/CMakeFiles/es-core.dir/src/MameNames.cpp.o
[ 43%] Building CXX object es-core/CMakeFiles/es-core.dir/src/InputManager.cpp.o
[ 44%] Building CXX object es-core/CMakeFiles/es-core.dir/src/ImageIO.cpp.o
[ 44%] Building CXX object es-core/CMakeFiles/es-core.dir/src/HttpReq.cpp.o
[ 45%] Building CXX object es-core/CMakeFiles/es-core.dir/src/Log.cpp.o
[ 46%] Building CXX object es-core/CMakeFiles/es-core.dir/src/Scripting.cpp.o
[ 46%] Building CXX object es-core/CMakeFiles/es-core.dir/src/Window.cpp.o
[ 47%] Building CXX object es-core/CMakeFiles/es-core.dir/src/Settings.cpp.o
[ 48%] Building CXX object es-core/CMakeFiles/es-core.dir/src/animations/AnimationController.cpp.o
[ 48%] Building CXX object es-core/CMakeFiles/es-core.dir/src/ThemeData.cpp.o
[ 49%] Building CXX object es-core/CMakeFiles/es-core.dir/src/Sound.cpp.o
[ 49%] Building CXX object es-core/CMakeFiles/es-core.dir/src/components/AnimatedImageComponent.cpp.o
[ 50%] Building CXX object es-core/CMakeFiles/es-core.dir/src/components/ButtonComponent.cpp.o
[ 51%] Building CXX object es-core/CMakeFiles/es-core.dir/src/components/BadgeComponent.cpp.o
[ 51%] Building CXX object es-core/CMakeFiles/es-core.dir/src/components/BusyComponent.cpp.o
[ 52%] Building CXX object es-core/CMakeFiles/es-core.dir/src/components/ComponentGrid.cpp.o
[ 52%] Building CXX object es-core/CMakeFiles/es-core.dir/src/components/ComponentList.cpp.o
[ 53%] Building CXX object es-core/CMakeFiles/es-core.dir/src/components/DateTimeComponent.cpp.o
[ 53%] Building CXX object es-core/CMakeFiles/es-core.dir/src/components/DateTimeEditComponent.cpp.o
[ 54%] Building CXX object es-core/CMakeFiles/es-core.dir/src/components/FlexboxComponent.cpp.o
[ 54%] Building CXX object es-core/CMakeFiles/es-core.dir/src/components/GIFAnimComponent.cpp.o
[ 55%] Building CXX object es-core/CMakeFiles/es-core.dir/src/components/HelpComponent.cpp.o
[ 56%] Building CXX object es-core/CMakeFiles/es-core.dir/src/components/ImageComponent.cpp.o
[ 56%] Building CXX object es-core/CMakeFiles/es-core.dir/src/components/LottieAnimComponent.cpp.o
[ 57%] Building CXX object es-core/CMakeFiles/es-core.dir/src/components/MenuComponent.cpp.o
[ 57%] Building CXX object es-core/CMakeFiles/es-core.dir/src/components/NinePatchComponent.cpp.o
[ 58%] Building CXX object es-core/CMakeFiles/es-core.dir/src/components/RatingComponent.cpp.o
[ 58%] Building CXX object es-core/CMakeFiles/es-core.dir/src/components/ScrollableContainer.cpp.o
[ 59%] Building CXX object es-core/CMakeFiles/es-core.dir/src/components/SliderComponent.cpp.o
[ 60%] Building CXX object es-core/CMakeFiles/es-core.dir/src/components/SwitchComponent.cpp.o
[ 60%] Building CXX object es-core/CMakeFiles/es-core.dir/src/components/TextComponent.cpp.o
[ 61%] Building CXX object es-core/CMakeFiles/es-core.dir/src/components/TextEditComponent.cpp.o
[ 61%] Building CXX object es-core/CMakeFiles/es-core.dir/src/components/VideoComponent.cpp.o
[ 62%] Building CXX object es-core/CMakeFiles/es-core.dir/src/components/VideoFFmpegComponent.cpp.o
[ 62%] Building CXX object es-core/CMakeFiles/es-core.dir/src/guis/GuiDetectDevice.cpp.o
[ 63%] Building CXX object es-core/CMakeFiles/es-core.dir/src/guis/GuiInfoPopup.cpp.o
[ 64%] Building CXX object es-core/CMakeFiles/es-core.dir/src/guis/GuiInputConfig.cpp.o
[ 64%] Building CXX object es-core/CMakeFiles/es-core.dir/src/guis/GuiMsgBox.cpp.o
[ 65%] Building CXX object es-core/CMakeFiles/es-core.dir/src/guis/GuiTextEditKeyboardPopup.cpp.o
[ 65%] Building CXX object es-core/CMakeFiles/es-core.dir/src/guis/GuiTextEditPopup.cpp.o
[ 66%] Building CXX object es-core/CMakeFiles/es-core.dir/src/renderers/Renderer.cpp.o
[ 66%] Building CXX object es-core/CMakeFiles/es-core.dir/src/renderers/RendererOpenGL.cpp.o
[ 67%] Building CXX object es-core/CMakeFiles/es-core.dir/src/renderers/ShaderOpenGL.cpp.o
[ 68%] Building CXX object es-core/CMakeFiles/es-core.dir/src/resources/Font.cpp.o
[ 68%] Building CXX object es-core/CMakeFiles/es-core.dir/src/resources/ResourceManager.cpp.o
[ 69%] Building CXX object es-core/CMakeFiles/es-core.dir/src/resources/TextureResource.cpp.o
[ 69%] Building CXX object es-core/CMakeFiles/es-core.dir/src/resources/TextureData.cpp.o
[ 70%] Building CXX object es-core/CMakeFiles/es-core.dir/src/resources/TextureDataManager.cpp.o
[ 70%] Building CXX object es-core/CMakeFiles/es-core.dir/src/utils/CImgUtil.cpp.o
[ 71%] Building CXX object es-core/CMakeFiles/es-core.dir/src/utils/FileSystemUtil.cpp.o
[ 72%] Building CXX object es-core/CMakeFiles/es-core.dir/src/utils/LocalizationUtil.cpp.o
[ 72%] Building CXX object es-core/CMakeFiles/es-core.dir/src/utils/MathUtil.cpp.o
[ 73%] Building CXX object es-core/CMakeFiles/es-core.dir/src/utils/PlatformUtil.cpp.o
[ 73%] Building CXX object es-core/CMakeFiles/es-core.dir/src/utils/StringUtil.cpp.o
[ 74%] Building CXX object es-core/CMakeFiles/es-core.dir/src/utils/TimeUtil.cpp.o
[ 74%] Linking CXX static library /build/source/libes-core.a
[ 74%] Built target es-core
[ 76%] Building CXX object es-app/CMakeFiles/es-de.dir/src/ApplicationUpdater.cpp.o
[ 76%] Building CXX object es-app/CMakeFiles/es-de.dir/src/CollectionSystemsManager.cpp.o
[ 76%] Building CXX object es-app/CMakeFiles/es-de.dir/src/FileData.cpp.o
[ 76%] Building CXX object es-app/CMakeFiles/es-de.dir/src/FileSorts.cpp.o
[ 77%] Building CXX object es-app/CMakeFiles/es-de.dir/src/FileFilterIndex.cpp.o
[ 78%] Building CXX object es-app/CMakeFiles/es-de.dir/src/GamelistFileParser.cpp.o
[ 78%] Building CXX object es-app/CMakeFiles/es-de.dir/src/main.cpp.o
[ 79%] Building CXX object es-app/CMakeFiles/es-de.dir/src/MediaViewer.cpp.o
[ 80%] Building CXX object es-app/CMakeFiles/es-de.dir/src/PlatformId.cpp.o
[ 81%] Building CXX object es-app/CMakeFiles/es-de.dir/src/MetaData.cpp.o
[ 81%] Building CXX object es-app/CMakeFiles/es-de.dir/src/MiximageGenerator.cpp.o
[ 81%] Building CXX object es-app/CMakeFiles/es-de.dir/src/PDFViewer.cpp.o
[ 82%] Building CXX object es-app/CMakeFiles/es-de.dir/src/Screensaver.cpp.o
[ 83%] Building CXX object es-app/CMakeFiles/es-de.dir/src/UIModeController.cpp.o
[ 84%] Building CXX object es-app/CMakeFiles/es-de.dir/src/VolumeControl.cpp.o
[ 84%] Building CXX object es-app/CMakeFiles/es-de.dir/src/SystemData.cpp.o
[ 84%] Building CXX object es-app/CMakeFiles/es-de.dir/src/guis/GuiAlternativeEmulators.cpp.o
[ 84%] Building CXX object es-app/CMakeFiles/es-de.dir/src/guis/GuiCollectionSystemsOptions.cpp.o
[ 85%] Building CXX object es-app/CMakeFiles/es-de.dir/src/guis/GuiApplicationUpdater.cpp.o
[ 86%] Building CXX object es-app/CMakeFiles/es-de.dir/src/guis/GuiGamelistFilter.cpp.o
[ 86%] Building CXX object es-app/CMakeFiles/es-de.dir/src/guis/GuiGamelistOptions.cpp.o
[ 87%] Building CXX object es-app/CMakeFiles/es-de.dir/src/guis/GuiLaunchScreen.cpp.o
[ 88%] Building CXX object es-app/CMakeFiles/es-de.dir/src/guis/GuiMenu.cpp.o
[ 88%] Building CXX object es-app/CMakeFiles/es-de.dir/src/guis/GuiMediaViewerOptions.cpp.o
[ 89%] Building CXX object es-app/CMakeFiles/es-de.dir/src/guis/GuiMetaDataEd.cpp.o
[ 89%] Building CXX object es-app/CMakeFiles/es-de.dir/src/guis/GuiOfflineGenerator.cpp.o
[ 90%] Building CXX object es-app/CMakeFiles/es-de.dir/src/guis/GuiOrphanedDataCleanup.cpp.o
[ 90%] Building CXX object es-app/CMakeFiles/es-de.dir/src/guis/GuiScraperMenu.cpp.o
[ 91%] Building CXX object es-app/CMakeFiles/es-de.dir/src/guis/GuiScraperMulti.cpp.o
[ 92%] Building CXX object es-app/CMakeFiles/es-de.dir/src/guis/GuiScraperSearch.cpp.o
[ 92%] Building CXX object es-app/CMakeFiles/es-de.dir/src/guis/GuiScraperSingle.cpp.o
[ 93%] Building CXX object es-app/CMakeFiles/es-de.dir/src/guis/GuiScreensaverOptions.cpp.o
[ 93%] Building CXX object es-app/CMakeFiles/es-de.dir/src/guis/GuiSettings.cpp.o
[ 94%] Building CXX object es-app/CMakeFiles/es-de.dir/src/guis/GuiThemeDownloader.cpp.o
[ 94%] Building CXX object es-app/CMakeFiles/es-de.dir/src/scrapers/GamesDBJSONScraper.cpp.o
[ 95%] Building CXX object es-app/CMakeFiles/es-de.dir/src/scrapers/GamesDBJSONScraperResources.cpp.o
[ 96%] Building CXX object es-app/CMakeFiles/es-de.dir/src/scrapers/Scraper.cpp.o
[ 96%] Building CXX object es-app/CMakeFiles/es-de.dir/src/scrapers/ScreenScraper.cpp.o
[ 97%] Building CXX object es-app/CMakeFiles/es-de.dir/src/views/GamelistBase.cpp.o
/build/source/es-app/src/guis/GuiThemeDownloader.cpp: In member function 'bool GuiThemeDownloader::fetchRepository(const std::string&, bool)':
/build/source/es-app/src/guis/GuiThemeDownloader.cpp:408:9: error: 'git_error_clear' was not declared in this scope; did you mean 'git_error_last'?
  408 |         git_error_clear();
      |         ^~~~~~~~~~~~~~~
      |         git_error_last
[ 97%] Building CXX object es-app/CMakeFiles/es-de.dir/src/views/GamelistView.cpp.o
[ 98%] Building CXX object es-app/CMakeFiles/es-de.dir/src/views/SystemView.cpp.o
/build/source/es-app/src/guis/GuiThemeDownloader.cpp: In member function 'bool GuiThemeDownloader::cloneRepository(const std::string&, const std::string&)':
/build/source/es-app/src/guis/GuiThemeDownloader.cpp:1500:39: error: 'git_transfer_progress' does not name a type; did you mean 'git_indexer_progress'?
 1500 |     auto fetchProgressFunc = [](const git_transfer_progress* stats, void* payload) -> int {
      |                                       ^~~~~~~~~~~~~~~~~~~~~
      |                                       git_indexer_progress
/build/source/es-app/src/guis/GuiThemeDownloader.cpp:1527:6: error: expected ')' before ';' token
 1527 |     };
[ 90%] Building CXX object es-app/CMakeFiles/es-de.dir/src/guis/GuiScraperMenu.cpp.o
[ 91%] Building CXX object es-app/CMakeFiles/es-de.dir/src/guis/GuiScraperMulti.cpp.o
[ 92%] Building CXX object es-app/CMakeFiles/es-de.dir/src/guis/GuiScraperSearch.cpp.o
[ 92%] Building CXX object es-app/CMakeFiles/es-de.dir/src/guis/GuiScraperSingle.cpp.o
[ 93%] Building CXX object es-app/CMakeFiles/es-de.dir/src/guis/GuiScreensaverOptions.cpp.o
[ 93%] Building CXX object es-app/CMakeFiles/es-de.dir/src/guis/GuiSettings.cpp.o
[ 94%] Building CXX object es-app/CMakeFiles/es-de.dir/src/guis/GuiThemeDownloader.cpp.o
[ 94%] Building CXX object es-app/CMakeFiles/es-de.dir/src/scrapers/GamesDBJSONScraper.cpp.o
[ 95%] Building CXX object es-app/CMakeFiles/es-de.dir/src/scrapers/GamesDBJSONScraperResources.cpp.o
[ 96%] Building CXX object es-app/CMakeFiles/es-de.dir/src/scrapers/Scraper.cpp.o
[ 96%] Building CXX object es-app/CMakeFiles/es-de.dir/src/scrapers/ScreenScraper.cpp.o
[ 97%] Building CXX object es-app/CMakeFiles/es-de.dir/src/views/GamelistBase.cpp.o
/build/source/es-app/src/guis/GuiThemeDownloader.cpp: In member function 'bool GuiThemeDownloader::fetchRepository(const std::string&, bool)':
/build/source/es-app/src/guis/GuiThemeDownloader.cpp:408:9: error: 'git_error_clear' was not declared in this scope; did you mean 'git_error_last'?
  408 |         git_error_clear();
      |         ^~~~~~~~~~~~~~~
      |         git_error_last
[ 97%] Building CXX object es-app/CMakeFiles/es-de.dir/src/views/GamelistView.cpp.o
[ 98%] Building CXX object es-app/CMakeFiles/es-de.dir/src/views/SystemView.cpp.o
/build/source/es-app/src/guis/GuiThemeDownloader.cpp: In member function 'bool GuiThemeDownloader::cloneRepository(const std::string&, const std::string&)':
/build/source/es-app/src/guis/GuiThemeDownloader.cpp:1500:39: error: 'git_transfer_progress' does not name a type; did you mean 'git_indexer_progress'?
 1500 |     auto fetchProgressFunc = [](const git_transfer_progress* stats, void* payload) -> int {
      |                                       ^~~~~~~~~~~~~~~~~~~~~
      |                                       git_indexer_progress
/build/source/es-app/src/guis/GuiThemeDownloader.cpp:1527:6: error: expected ')' before ';' token
 1527 |     };
      |      ^
      |      )
/build/source/es-app/src/guis/GuiThemeDownloader.cpp:1500:32: note: to match this '('
 1500 |     auto fetchProgressFunc = [](const git_transfer_progress* stats, void* payload) -> int {
      |                                ^
/build/source/es-app/src/guis/GuiThemeDownloader.cpp: In lambda function:
/build/source/es-app/src/guis/GuiThemeDownloader.cpp:1527:6: error: expected '{' before ';' token
 1527 |     };
      |      ^
/build/source/es-app/src/guis/GuiThemeDownloader.cpp: In member function 'bool GuiThemeDownloader::cloneRepository(const std::string&, const std::string&)':
/build/source/es-app/src/guis/GuiThemeDownloader.cpp:1537:59: error: invalid user-defined conversion from 'GuiThemeDownloader::cloneRepository(const std::st>
 1537 |     cloneOptions.fetch_opts.callbacks.transfer_progress = fetchProgressFunc;
      |                                                           ^~~~~~~~~~~~~~~~~
/build/source/es-app/src/guis/GuiThemeDownloader.cpp:1500:30: note: candidate is: 'constexpr GuiThemeDownloader::cloneRepository(const std::string&, const s>
 1500 |     auto fetchProgressFunc = [](const git_transfer_progress* stats, void* payload) -> int {
      |                              ^
/build/source/es-app/src/guis/GuiThemeDownloader.cpp:1500:30: note:   no known conversion from 'void (*)(int)' to 'git_indexer_progress_cb' {aka 'int (*)(co>
/build/source/es-app/src/guis/GuiThemeDownloader.cpp:1554:9: error: 'git_error_clear' was not declared in this scope; did you mean 'git_error_last'?
 1554 |         git_error_clear();
      |         ^~~~~~~~~~~~~~~
      |         git_error_last
[ 98%] Building CXX object es-app/CMakeFiles/es-de.dir/src/views/ViewController.cpp.o
make[2]: *** [es-app/CMakeFiles/es-de.dir/build.make:541: es-app/CMakeFiles/es-de.dir/src/guis/GuiThemeDownloader.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:733: es-app/CMakeFiles/es-de.dir/all] Error 2
make: *** [Makefile:156: all] Error 2
```

### Additional context

Flake can be found in my repo: https://github.com/TimoVerbrugghe/homelab-monorepo (under nixos -> machines -> gamingserver)

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.71, NixOS, 25.05 (Warbler), 25.05.20250116.5df4362`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - nixpkgs: `/nix/store/l9nb64iii15y0nr37qrs1cfm6rlpg6gh-source`

### Notify maintainers

@ivarmedi 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/380330
