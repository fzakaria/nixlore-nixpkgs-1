From: "Mistyttm" <Mistyttm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wivrn: 0.19 -> 0.22
Date: Thu, 28 Nov 2024 05:39:28 +0000
Message-ID: <350069.c2505300831@nixpkgs.nixlore.dev>
In-Reply-To: <350069@nixpkgs.nixlore.dev>
References: <350069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350069#issuecomment-2505300831
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is that log complete? It feels like its missing error messages or something, I can't really get anything from it. I wonder if something changed in Nixpkgs for enabling Cuda stuff? I don't see anything mentioned in the 24.11 release notes but maybe it's some under-the-hood change? Using the typical config.nixpkgs.cudaSupport to enable cuda stuff in packages definitely worked in the past but I wonder why both of you are having issues with it

its just the output from the rebuild. This is the full log:
```
Sourcing auto-add-driver-runpath-hook
Using autoAddDriverRunpath
Sourcing fix-elf-files.sh
Running phase: qtPreHook
@nix { "action": "setPhase", "phase": "qtPreHook" }
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/792rva6iagd9qxvvvk459qh4shhm8h22-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
fixing cmake files...
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/gy17mhg2npf4ddsh8hgx4yarg9gzxfjs-wivrn-0.21.1/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/gy17mhg2npf4ddsh8hgx4yarg9gzxfjs-wivrn-0.21.1/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/gy17mhg2npf4ddsh8hgx4yarg9gzxfjs-wivrn-0.21.1/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/gy17mhg2npf4ddsh8hgx4yarg9gzxfjs-wivrn-0.21.1/share/doc/WiVRn -DCMAKE_INSTALL_INFODIR=/nix/store/gy17mhg2npf4ddsh8hgx4yarg9gzxfjs-wivrn-0.21.1/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/gy17mhg2npf4ddsh8hgx4yarg9gzxfjs-wivrn-0.21.1/share/man -DCMAKE_INSTALL_OLDINCLUDEDIR=/nix/store/gy17mhg2npf4ddsh8hgx4yarg9gzxfjs-wivrn-0.21.1/include -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/gy17mhg2npf4ddsh8hgx4yarg9gzxfjs-wivrn-0.21.1/include -DCMAKE_INSTALL_SBINDIR=/nix/store/gy17mhg2npf4ddsh8hgx4yarg9gzxfjs-wivrn-0.21.1/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/gy17mhg2npf4ddsh8hgx4yarg9gzxfjs-wivrn-0.21.1/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/gy17mhg2npf4ddsh8hgx4yarg9gzxfjs-wivrn-0.21.1/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/3ix5h74n7ar9950vwzp4dxmil70pmx0k-gcc-wrapper-13.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/3ix5h74n7ar9950vwzp4dxmil70pmx0k-gcc-wrapper-13.3.0/bin/ranlib -DCMAKE_AR=/nix/store/3ix5h74n7ar9950vwzp4dxmil70pmx0k-gcc-wrapper-13.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/gy17mhg2npf4ddsh8hgx4yarg9gzxfjs-wivrn-0.21.1 -DWIVRN_USE_NVENC:BOOL=TRUE -DWIVRN_USE_VAAPI:BOOL=TRUE -DWIVRN_USE_VULKAN:BOOL=TRUE -DWIVRN_USE_X264:BOOL=TRUE -DWIVRN_USE_PIPEWIRE:BOOL=TRUE -DWIVRN_USE_PULSEAUDIO:BOOL=TRUE -DWIVRN_FEATURE_STEAMVR_LIGHTHOUSE:BOOL=TRUE -DWIVRN_BUILD_CLIENT:BOOL=FALSE -DWIVRN_BUILD_DASHBOARD:BOOL=TRUE -DWIVRN_CHECK_CAPSYSNICE:BOOL=FALSE -DWIVRN_OPENXR_INSTALL_ABSOLUTE_RUNTIME_PATH:BOOL=TRUE -DFETCHCONTENT_FULLY_DISCONNECTED:BOOL=TRUE -DFETCHCONTENT_SOURCE_DIR_MONADO:STRING=/nix/store/69jwnrnqrrjdbgxk4cw8359gnjqimmpg-source-patched -DGIT_DESC:STRING=0.21.1
-- The C compiler identification is GNU 13.3.0
-- The CXX compiler identification is GNU 13.3.0
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/3ix5h74n7ar9950vwzp4dxmil70pmx0k-gcc-wrapper-13.3.0/bin/gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/3ix5h74n7ar9950vwzp4dxmil70pmx0k-gcc-wrapper-13.3.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Found PkgConfig: /nix/store/f1gamyykr0f8n4afy910ass2jx2g9zkv-pkg-config-wrapper-0.29.2/bin/pkg-config (found version "0.29.2")
-- Found Vulkan: /nix/store/pxww3rra041yadg758ii500kagr5l090-vulkan-loader-1.3.296.0/lib/libvulkan.so (found version "1.3.296") found components: glslangValidator missing components: glslc
-- Found Git: /nix/store/pxpns5vm111i6j3r3wbygaj99wbrm6h1-git-2.47.0/bin/git (found version "2.47.0")
[33mCMake Warning (dev) at CMakeLists.txt:72 (find_package):
  Policy CMP0167 is not set: The FindBoost module is removed.  Run "cmake
  --help-policy CMP0167" for policy details.  Use the cmake_policy command to
  set the policy and suppress this warning.

This warning is for project developers.  Use -Wno-dev to suppress it.
[0m
-- Found Boost: /nix/store/ryrs2dvdfl61gnk10d2wc28pnwdjyjip-boost-1.81.0-dev/lib/cmake/Boost-1.81.0/BoostConfig.cmake (found suitable version "1.81.0", minimum required is "1.75.0") found components: locale
-- Checking for modules 'libavcodec;libavutil;libswscale;libavfilter'
--   Found libavcodec, version 61.19.100
--   Found libavutil, version 59.39.100
--   Found libswscale, version 8.3.100
--   Found libavfilter, version 10.4.100
-- Checking for module 'libdrm'
--   Found libdrm, version 2.4.123
-- Checking for module 'x264'
--   Found x264, version 0.164.x
-- Checking for module 'libsystemd'
--   Found libsystemd, version 256
-- Checking for module 'libpipewire-0.3'
--   Found libpipewire-0.3, version 1.2.6
-- Checking for module 'libpulse'
--   Found libpulse, version 17.0
-- Checking for modules 'avahi-client;avahi-glib'
--   Found avahi-client, version 0.8
--   Found avahi-glib, version 0.8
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
-- Found nlohmann_json: /nix/store/hg100ak26qlkccaazbcbl8hl605smmwp-nlohmann_json-3.11.3/share/cmake/nlohmann_json/nlohmann_jsonConfig.cmake (found version "3.11.3")
-- Checking for modules 'glib-2.0;gio-2.0;gio-unix-2.0'
--   Found glib-2.0, version 2.82.1
--   Found gio-2.0, version 2.82.1
--   Found gio-unix-2.0, version 2.82.1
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
-- Found Threads: TRUE
-- Performing Test HAVE_STDATOMIC
-- Performing Test HAVE_STDATOMIC - Success
-- Found WrapAtomic: TRUE
-- Found OpenGL: /nix/store/ymhcg6x5jrw3hx8ik1cji6awiybgp9f7-libglvnd-1.7.0/lib/libOpenGL.so
-- Found WrapOpenGL: TRUE
-- Found XKB: /nix/store/i0d0ws5xwix1dvmwp8w1fr4kz61k11x4-libxkbcommon-1.7.0/lib/libxkbcommon.so (found suitable version "1.7.0", minimum required is "0.5.0")
-- Found WrapVulkanHeaders: /nix/store/1580k6qby7r99aywz4yad0in1yr33c9i-vulkan-headers-1.3.296.0/include
-- Found Python3: /nix/store/px2nj16i5gc3d4mnw5l1nclfdxhry61p-python3-3.12.7/bin/python3.12 (found version "3.12.7") found components: Interpreter
-- Found HIDAPI: /nix/store/qaq252qnpfbrv6cg29qlk9sk9sndd18z-hidapi-0.14.0/include/hidapi  found components: any
-- Found bluetooth: /nix/store/yza90ijr6jdkpsj67619018ngdykh62l-bluez-5.78/lib/libbluetooth.so
-- Found OpenHMD: /nix/store/5m63h7jdx62f2hs0aii3qgg6wx4yz1wc-openhmd-0.3.0/include
[33mCMake Warning (dev) at /nix/store/id0x1b6g9rk58896kaamdpriivs3c5x4-opencv-4.9.0/lib/cmake/opencv4/OpenCVConfig.cmake:86 (find_package):
  Policy CMP0146 is not set: The FindCUDA module is removed.  Run "cmake
  --help-policy CMP0146" for policy details.  Use the cmake_policy command to
  set the policy and suppress this warning.

Call Stack (most recent call first):
  /nix/store/id0x1b6g9rk58896kaamdpriivs3c5x4-opencv-4.9.0/lib/cmake/opencv4/OpenCVConfig.cmake:108 (find_host_package)
  /nix/store/69jwnrnqrrjdbgxk4cw8359gnjqimmpg-source-patched/CMakeLists.txt:93 (find_package)
This warning is for project developers.  Use -Wno-dev to suppress it.
[0m
[31mCMake Error at /nix/store/4kb60dy0dg80ww8gh2av4by4vwn8l48k-cmake-3.30.5/share/cmake-3.30/Modules/FindCUDA.cmake:883 (message):
  Specify CUDA_TOOLKIT_ROOT_DIR
Call Stack (most recent call first):
  /nix/store/id0x1b6g9rk58896kaamdpriivs3c5x4-opencv-4.9.0/lib/cmake/opencv4/OpenCVConfig.cmake:86 (find_package)
  /nix/store/id0x1b6g9rk58896kaamdpriivs3c5x4-opencv-4.9.0/lib/cmake/opencv4/OpenCVConfig.cmake:108 (find_host_package)
  /nix/store/69jwnrnqrrjdbgxk4cw8359gnjqimmpg-source-patched/CMakeLists.txt:93 (find_package)

[0m
-- Configuring incomplete, errors occurred!
```
