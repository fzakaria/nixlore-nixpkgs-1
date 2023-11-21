From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: vulkan-tools-lunarg
Date: Tue, 21 Nov 2023 11:27:04 +0000
Message-ID: <268938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268938
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. Download the following `flake.nix`:
```nix
{
  description = "NixOS configuration";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
  };

  outputs = { nixpkgs, ... }:
    let
      system = "x86_64-linux";
      pkgs = import nixpkgs { inherit system; };
    in
    {
      devShells.${system}.default = pkgs.mkShell {
        packages = with pkgs; [
          vulkan-tools-lunarg
        ];

      };
    };
}
```
2. run `nix develop`

### Build log
```
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/ysdsjzz0f5q73m16zjzsm5ck25a9d8ng-source
source root is source
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
patching script interpreter paths in scripts/CMakeLists.txt scripts/api_dump_generator.py scripts/check_code_format.sh scripts/common_codegen.py scripts/github_ci_linux.py scripts/github_ci_win.py scripts/known_good.json scripts/tool_helper_file_generator.py scripts/update_deps.py scripts/vt_genvk.py
scripts/check_code_format.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/q1c2flcykgr4wwg5a6h450hxbk4ch589-bash-5.2-p15/bin/bash"
scripts/update_deps.py: interpreter directive changed from "#!/usr/bin/env python" to "/nix/store/qp5zys77biz7imbk6yy85q5pdv7qk84j-python3-3.11.6/bin/python"
scripts/vt_genvk.py: interpreter directive changed from "#!/usr/bin/python3" to "/nix/store/qp5zys77biz7imbk6yy85q5pdv7qk84j-python3-3.11.6/bin/python3"
fixing cmake files...
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/v1v5vrk0plh85cxgmsl9srmiaj6h4hra-vulkan-tools-lunarg-1.3.268.0/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/v1v5vrk0plh85cxgmsl9srmiaj6h4hra-vulkan-tools-lunarg-1.3.268.0/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/v1v5vrk0plh85cxgmsl9srmiaj6h4hra-vulkan-tools-lunarg-1.3.268.0/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/v1v5vrk0plh85cxgmsl9srmiaj6h4hra-vulkan-tools-lunarg-1.3.268.0/share/doc/VULKAN_TOOLS -DCMAKE_INSTALL_INFODIR=/nix/store/v1v5vrk0plh85cxgmsl9srmiaj6h4hra-vulkan-tools-lunarg-1.3.268.0/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/v1v5vrk0plh85cxgmsl9srmiaj6h4hra-vulkan-tools-lunarg-1.3.268.0/share/man -DCMAKE_INSTALL_OLDINCLUDEDIR=/nix/store/v1v5vrk0plh85cxgmsl9srmiaj6h4hra-vulkan-tools-lunarg-1.3.268.0/include -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/v1v5vrk0plh85cxgmsl9srmiaj6h4hra-vulkan-tools-lunarg-1.3.268.0/include -DCMAKE_INSTALL_SBINDIR=/nix/store/v1v5vrk0plh85cxgmsl9srmiaj6h4hra-vulkan-tools-lunarg-1.3.268.0/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/v1v5vrk0plh85cxgmsl9srmiaj6h4hra-vulkan-tools-lunarg-1.3.268.0/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/v1v5vrk0plh85cxgmsl9srmiaj6h4hra-vulkan-tools-lunarg-1.3.268.0/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_OSX_SYSROOT= -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/90h6k8ylkgn81k10190v5c9ldyjpzgl9-gcc-wrapper-12.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/90h6k8ylkgn81k10190v5c9ldyjpzgl9-gcc-wrapper-12.3.0/bin/ranlib -DCMAKE_AR=/nix/store/90h6k8ylkgn81k10190v5c9ldyjpzgl9-gcc-wrapper-12.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/v1v5vrk0plh85cxgmsl9srmiaj6h4hra-vulkan-tools-lunarg-1.3.268.0 -DVULKAN_HEADERS_INSTALL_DIR=/nix/store/hg6l41qmw9pl5qi24lpvhyx65c1szaxa-vulkan-headers-1.3.268.0 
-- The C compiler identification is GNU 12.3.0
-- The CXX compiler identification is GNU 12.3.0
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/90h6k8ylkgn81k10190v5c9ldyjpzgl9-gcc-wrapper-12.3.0/bin/gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/90h6k8ylkgn81k10190v5c9ldyjpzgl9-gcc-wrapper-12.3.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
Package xau was not found in the pkg-config search path.
Perhaps you should add the directory containing `xau.pc'
to the PKG_CONFIG_PATH environment variable
Package 'xau', required by 'xcb', not found
Package xau was not found in the pkg-config search path.
Perhaps you should add the directory containing `xau.pc'
to the PKG_CONFIG_PATH environment variable
Package 'xau', required by 'xcb', not found
Package xau was not found in the pkg-config search path.
Perhaps you should add the directory containing `xau.pc'
to the PKG_CONFIG_PATH environment variable
Package 'xau', required by 'xcb', not found
Package xau was not found in the pkg-config search path.
Perhaps you should add the directory containing `xau.pc'
to the PKG_CONFIG_PATH environment variable
Package 'xau', required by 'xcb', not found
Package xau was not found in the pkg-config search path.
Perhaps you should add the directory containing `xau.pc'
to the PKG_CONFIG_PATH environment variable
Package 'xau', required by 'xcb', not found
Package xau was not found in the pkg-config search path.
Perhaps you should add the directory containing `xau.pc'
to the PKG_CONFIG_PATH environment variable
Package 'xau', required by 'xcb', not found
Package xau was not found in the pkg-config search path.
Perhaps you should add the directory containing `xau.pc'
to the PKG_CONFIG_PATH environment variable
Package 'xau', required by 'xcb', not found
Package xau was not found in the pkg-config search path.
Perhaps you should add the directory containing `xau.pc'
to the PKG_CONFIG_PATH environment variable
Package 'xau', required by 'xcb', not found
[0mCMake Deprecation Warning at /nix/store/lj7p20h8cnf6cq4napfy1c9c90wdnrf3-jsoncpp-1.9.5-dev/lib/cmake/jsoncpp/jsoncppConfig.cmake:2 (cmake_policy):
  Compatibility with CMake < 3.5 will be removed from a future version of
  CMake.

  Update the VERSION argument <min> value or use a ...<max> suffix to tell
  CMake that the project does not need compatibility with older versions.
Call Stack (most recent call first):
  CMakeLists.txt:67 (find_package)

[0m
-- Found Python3: /nix/store/qp5zys77biz7imbk6yy85q5pdv7qk84j-python3-3.11.6/bin/python3.11 (found version "3.11.6") found components: Interpreter 
[0mWARNING: vkconfig will be excluded because Qt5 was not found. Please add Qt5 into the PATH environment variable[0m
-- Configuring done (0.9s)
-- Generating done (0.0s)
[33mCMake Warning:
  Manually-specified variables were not used by the project:

    BUILD_TESTING
    CMAKE_EXPORT_NO_PACKAGE_REGISTRY
    CMAKE_POLICY_DEFAULT_CMP0025

[0m
-- Build files have been written to: /build/source/build
cmake: enabled parallel building
cmake: enabled parallel installing
@nix { "action": "setPhase", "phase": "buildPhase" }
building
build flags: -j16 SHELL=/nix/store/q1c2flcykgr4wwg5a6h450hxbk4ch589-bash-5.2-p15/bin/bash
[  8%] [34m[1mGenerating api_dump_json.h[0m
[ 26%] [34m[1mGenerating api_dump.cpp[0m
[ 26%] [34m[1mGenerating api_dump_video_json.h[0m
[ 26%] [32mBuilding CXX object via/CMakeFiles/vkvia.dir/via.cpp.o[0m
[ 26%] [34m[1mGenerating api_dump_html.h[0m
[ 26%] [34m[1mGenerating api_dump_text.h[0m
[ 30%] [32mBuilding CXX object via/CMakeFiles/vkvia.dir/via_system_bsd.cpp.o[0m
[ 39%] [32mBuilding CXX object via/CMakeFiles/vkvia.dir/via_system.cpp.o[0m
[ 39%] [32mBuilding CXX object via/CMakeFiles/vkvia.dir/via_system_linux.cpp.o[0m
[ 43%] [34m[1mGenerating api_dump_video_html.h[0m
[ 52%] [34m[1mGenerating api_dump_video_text.h[0m
[ 52%] [32mBuilding CXX object layersvt/CMakeFiles/VkLayer_monitor.dir/vk_layer_table.cpp.o[0m
[ 56%] [32mBuilding CXX object layersvt/CMakeFiles/VkLayer_screenshot.dir/screenshot_parsing.cpp.o[0m
[ 60%] [32mBuilding CXX object layersvt/CMakeFiles/VkLayer_screenshot.dir/vk_layer_table.cpp.o[0m
[ 69%] [32mBuilding CXX object layersvt/CMakeFiles/VkLayer_monitor.dir/monitor.cpp.o[0m
[ 69%] [32mBuilding CXX object layersvt/CMakeFiles/VkLayer_screenshot.dir/screenshot.cpp.o[0m
* Generated api_dump_text.h
* Generated api_dump_video_json.h
* Generated api_dump.cpp
* Generated api_dump_json.h
* Generated api_dump_html.h
* Generated api_dump_video_text.h
* Generated api_dump_video_html.h
WARNING: No matching API versions found!
WARNING: No matching API versions found!
WARNING: No matching API versions found!
In file included from [01m[K/build/source/layersvt/vk_layer_table.h:22[m[K,
                 from [01m[K/build/source/layersvt/monitor.cpp:23[m[K:
[01m[K/nix/store/m4i01ddzjkdmr1fmidmin7by324m9l3y-vulkan-utility-libraries-1.3.270/include/vulkan/utility/vk_dispatch_table.h:600:5:[m[K [01;31m[Kerror: [m[K'[01m[KPFN_vkCreateCudaModuleNV[m[K' does not name a type; did you mean '[01m[KPFN_vkCreateCuModuleNVX[m[K'?
  600 |     [01;31m[KPFN_vkCreateCudaModuleNV[m[K CreateCudaModuleNV;
      |     [01;31m[K^~~~~~~~~~~~~~~~~~~~~~~~[m[K
      |     [32m[KPFN_vkCreateCuModuleNVX[m[K
[01m[K/nix/store/m4i01ddzjkdmr1fmidmin7by324m9l3y-vulkan-utility-libraries-1.3.270/include/vulkan/utility/vk_dispatch_table.h:601:5:[m[K [01;31m[Kerror: [m[K'[01m[KPFN_vkGetCudaModuleCacheNV[m[K' does not name a type
  601 |     [01;31m[KPFN_vkGetCudaModuleCacheNV[m[K GetCudaModuleCacheNV;
      |     [01;31m[K^~~~~~~~~~~~~~~~~~~~~~~~~~[m[K
* Generated  api_dump_video_html.h
[01m[K/nix/store/m4i01ddzjkdmr1fmidmin7by324m9l3y-vulkan-utility-libraries-1.3.270/include/vulkan/utility/vk_dispatch_table.h:602:5:[m[K [01;31m[Kerror: [m[K'[01m[KPFN_vkCreateCudaFunctionNV[m[K' does not name a type; did you mean '[01m[KPFN_vkCreateCuFunctionNVX[m[K'?
  602 |     [01;31m[KPFN_vkCreateCudaFunctionNV[m[K CreateCudaFunctionNV;
      |     [01;31m[K^~~~~~~~~~~~~~~~~~~~~~~~~~[m[K
      |     [32m[KPFN_vkCreateCuFunctionNVX[m[K
* Generated  api_dump_video_json.h
[01m[K/nix/store/m4i01ddzjkdmr1fmidmin7by324m9l3y-vulkan-utility-libraries-1.3.270/include/vulkan/utility/vk_dispatch_table.h:603:5:[m[K [01;31m[Kerror: [m[K'[01m[KPFN_vkDestroyCudaModuleNV[m[K' does not name a type; did you mean '[01m[KPFN_vkDestroyCuModuleNVX[m[K'?
  603 |     [01;31m[KPFN_vkDestroyCudaModuleNV[m[K DestroyCudaModuleNV;
      |     [01;31m[K^~~~~~~~~~~~~~~~~~~~~~~~~[m[K
      |     [32m[KPFN_vkDestroyCuModuleNVX[m[K
[ 69%] Built target generate_api_video_html_h
[ 69%] Built target generate_api_video_json_h
[01m[K/nix/store/m4i01ddzjkdmr1fmidmin7by324m9l3y-vulkan-utility-libraries-1.3.270/include/vulkan/utility/vk_dispatch_table.h:604:5:[m[K [01;31m[Kerror: [m[K'[01m[KPFN_vkDestroyCudaFunctionNV[m[K' does not name a type; did you mean '[01m[KPFN_vkDestroyCuFunctionNVX[m[K'?
  604 |     [01;31m[KPFN_vkDestroyCudaFunctionNV[m[K DestroyCudaFunctionNV;
      |     [01;31m[K^~~~~~~~~~~~~~~~~~~~~~~~~~~[m[K
      |     [32m[KPFN_vkDestroyCuFunctionNVX[m[K
In file included from [01m[K/build/source/layersvt/vk_layer_table.h:22[m[K,
                 from [01m[K/build/source/layersvt/vk_layer_table.cpp:23[m[K:
[01m[K/nix/store/m4i01ddzjkdmr1fmidmin7by324m9l3y-vulkan-utility-libraries-1.3.270/include/vulkan/utility/vk_dispatch_table.h:600:5:[m[K [01;31m[Kerror: [m[K'[01m[KPFN_vkCreateCudaModuleNV[m[K' does not name a type; did you mean '[01m[KPFN_vkCreateCuModuleNVX[m[K'?
  600 |     [01;31m[KPFN_vkCreateCudaModuleNV[m[K CreateCudaModuleNV;
      |     [01;31m[K^~~~~~~~~~~~~~~~~~~~~~~~[m[K
      |     [32m[KPFN_vkCreateCuModuleNVX[m[K
* Generated  api_dump_video_text.h
[01m[K/nix/store/m4i01ddzjkdmr1fmidmin7by324m9l3y-vulkan-utility-libraries-1.3.270/include/vulkan/utility/vk_dispatch_table.h:605:5:[m[K [01;31m[Kerror: [m[K'[01m[KPFN_vkCmdCudaLaunchKernelNV[m[K' does not name a type; did you mean '[01m[KPFN_vkCmdCuLaunchKernelNVX[m[K'?
  605 |     [01;31m[KPFN_vkCmdCudaLaunchKernelNV[m[K CmdCudaLaunchKernelNV;
      |     [01;31m[K^~~~~~~~~~~~~~~~~~~~~~~~~~~[m[K
      |     [32m[KPFN_vkCmdCuLaunchKernelNVX[m[K
[01m[K/nix/store/m4i01ddzjkdmr1fmidmin7by324m9l3y-vulkan-utility-libraries-1.3.270/include/vulkan/utility/vk_dispatch_table.h:601:5:[m[K [01;31m[Kerror: [m[K'[01m[KPFN_vkGetCudaModuleCacheNV[m[K' does not name a type
  601 |     [01;31m[KPFN_vkGetCudaModuleCacheNV[m[K GetCudaModuleCacheNV;
      |     [01;31m[K^~~~~~~~~~~~~~~~~~~~~~~~~~[m[K
[01m[K/nix/store/m4i01ddzjkdmr1fmidmin7by324m9l3y-vulkan-utility-libraries-1.3.270/include/vulkan/utility/vk_dispatch_table.h:[m[K In function '[01m[Kvoid vkuInitDeviceDispatchTable(VkDevice, VkuDeviceDispatchTable*, PFN_vkGetDeviceProcAddr)[m[K':
[01m[K/nix/store/m4i01ddzjkdmr1fmidmin7by324m9l3y-vulkan-utility-libraries-1.3.270/include/vulkan/utility/vk_dispatch_table.h:1188:12:[m[K [01;31m[Kerror: [m[K'[01m[KVkuDeviceDispatchTable[m[K' {aka '[01m[Kstruct VkuDeviceDispatchTable_[m[K'} has no member named '[01m[KCreateCudaModuleNV[m[K'; did you mean '[01m[KCreateCuModuleNVX[m[K'?
 1188 |     table->[01;31m[KCreateCudaModuleNV[m[K = (PFN_vkCreateCudaModuleNV)gdpa(device, "vkCreateCudaModuleNV");
      |            [01;31m[K^~~~~~~~~~~~~~~~~~[m[K
      |            [32m[KCreateCuModuleNVX[m[K
In file included from [01m[K/build/source/layersvt/vk_layer_table.h:22[m[K,
                 from [01m[K/build/source/layersvt/vk_layer_table.cpp:23[m[K:
[01m[K/nix/store/m4i01ddzjkdmr1fmidmin7by324m9l3y-vulkan-utility-libraries-1.3.270/include/vulkan/utility/vk_dispatch_table.h:600:5:[m[K [01;31m[Kerror: [m[K'[01m[KPFN_vkCreateCudaModuleNV[m[K' does not name a type; did you mean '[01m[KPFN_vkCreateCuModuleNVX[m[K'?
  600 |     [01;31m[KPFN_vkCreateCudaModuleNV[m[K CreateCudaModuleNV;
      |     [01;31m[K^~~~~~~~~~~~~~~~~~~~~~~~[m[K
      |     [32m[KPFN_vkCreateCuModuleNVX[m[K
[01m[K/nix/store/m4i01ddzjkdmr1fmidmin7by324m9l3y-vulkan-utility-libraries-1.3.270/include/vulkan/utility/vk_dispatch_table.h:602:5:[m[K [01;31m[Kerror: [m[K'[01m[KPFN_vkCreateCudaFunctionNV[m[K' does not name a type; did you mean '[01m[KPFN_vkCreateCuFunctionNVX[m[K'?
  602 |     [01;31m[KPFN_vkCreateCudaFunctionNV[m[K CreateCudaFunctionNV;
      |     [01;31m[K^~~~~~~~~~~~~~~~~~~~~~~~~~[m[K
      |     [32m[KPFN_vkCreateCuFunctionNVX[m[K
[ 69%] Built target generate_api_video_text_h
[01m[K/nix/store/m4i01ddzjkdmr1fmidmin7by324m9l3y-vulkan-utility-libraries-1.3.270/include/vulkan/utility/vk_dispatch_table.h:603:5:[m[K [01;31m[Kerror: [m[K'[01m[KPFN_vkDestroyCudaModuleNV[m[K' does not name a type; did you mean '[01m[KPFN_vkDestroyCuModuleNVX[m[K'?
  603 |     [01;31m[KPFN_vkDestroyCudaModuleNV[m[K DestroyCudaModuleNV;
      |     [01;31m[K^~~~~~~~~~~~~~~~~~~~~~~~~[m[K
      |     [32m[KPFN_vkDestroyCuModuleNVX[m[K
[01m[K/nix/store/m4i01ddzjkdmr1fmidmin7by324m9l3y-vulkan-utility-libraries-1.3.270/include/vulkan/utility/vk_dispatch_table.h:601:5:[m[K [01;31m[Kerror: [m[K'[01m[KPFN_vkGetCudaModuleCacheNV[m[K' does not name a type
  601 |     [01;31m[KPFN_vkGetCudaModuleCacheNV[m[K GetCudaModuleCacheNV;
      |     [01;31m[K^~~~~~~~~~~~~~~~~~~~~~~~~~[m[K
[01m[K/nix/store/m4i01ddzjkdmr1fmidmin7by324m9l3y-vulkan-utility-libraries-1.3.270/include/vulkan/utility/vk_dispatch_table.h:1188:34:[m[K [01;31m[Kerror: [m[K'[01m[KPFN_vkCreateCudaModuleNV[m[K' was not declared in this scope; did you mean '[01m[KPFN_vkCreateCuModuleNVX[m[K'?
 1188 |     table->CreateCudaModuleNV = ([01;31m[KPFN_vkCreateCudaModuleNV[m[K)gdpa(device, "vkCreateCudaModuleNV");
      |                                  [01;31m[K^~~~~~~~~~~~~~~~~~~~~~~~[m[K
      |                                  [32m[KPFN_vkCreateCuModuleNVX[m[K
[01m[K/nix/store/m4i01ddzjkdmr1fmidmin7by324m9l3y-vulkan-utility-libraries-1.3.270/include/vulkan/utility/vk_dispatch_table.h:1189:12:[m[K [01;31m[Kerror: [m[K'[01m[KVkuDeviceDispatchTable[m[K' {aka '[01m[Kstruct VkuDeviceDispatchTable_[m[K'} has no member named '[01m[KGetCudaModuleCacheNV[m[K'
 1189 |     table->[01;31m[KGetCudaModuleCacheNV[m[K = (PFN_vkGetCudaModuleCacheNV)gdpa(device, "vkGetCudaModuleCacheNV");
      |            [01;31m[K^~~~~~~~~~~~~~~~~~~~[m[K
[01m[K/nix/store/m4i01ddzjkdmr1fmidmin7by324m9l3y-vulkan-utility-libraries-1.3.270/include/vulkan/utility/vk_dispatch_table.h:604:5:[m[K [01;31m[Kerror: [m[K'[01m[KPFN_vkDestroyCudaFunctionNV[m[K' does not name a type; did you mean '[01m[KPFN_vkDestroyCuFunctionNVX[m[K'?
  604 |     [01;31m[KPFN_vkDestroyCudaFunctionNV[m[K DestroyCudaFunctionNV;
      |     [01;31m[K^~~~~~~~~~~~~~~~~~~~~~~~~~~[m[K
      |     [32m[KPFN_vkDestroyCuFunctionNVX[m[K
[01m[K/nix/store/m4i01ddzjkdmr1fmidmin7by324m9l3y-vulkan-utility-libraries-1.3.270/include/vulkan/utility/vk_dispatch_table.h:602:5:[m[K [01;31m[Kerror: [m[K'[01m[KPFN_vkCreateCudaFunctionNV[m[K' does not name a type; did you mean '[01m[KPFN_vkCreateCuFunctionNVX[m[K'?
  602 |     [01;31m[KPFN_vkCreateCudaFunctionNV[m[K CreateCudaFunctionNV;
      |     [01;31m[K^~~~~~~~~~~~~~~~~~~~~~~~~~[m[K
      |     [32m[KPFN_vkCreateCuFunctionNVX[m[K
[01m[K/nix/store/m4i01ddzjkdmr1fmidmin7by324m9l3y-vulkan-utility-libraries-1.3.270/include/vulkan/utility/vk_dispatch_table.h:605:5:[m[K [01;31m[Kerror: [m[K'[01m[KPFN_vkCmdCudaLaunchKernelNV[m[K' does not name a type; did you mean '[01m[KPFN_vkCmdCuLaunchKernelNVX[m[K'?
  605 |     [01;31m[KPFN_vkCmdCudaLaunchKernelNV[m[K CmdCudaLaunchKernelNV;
      |     [01;31m[K^~~~~~~~~~~~~~~~~~~~~~~~~~~[m[K
      |     [32m[KPFN_vkCmdCuLaunchKernelNVX[m[K
[01m[K/nix/store/m4i01ddzjkdmr1fmidmin7by324m9l3y-vulkan-utility-libraries-1.3.270/include/vulkan/utility/vk_dispatch_table.h:603:5:[m[K [01;31m[Kerror: [m[K'[01m[KPFN_vkDestroyCudaModuleNV[m[K' does not name a type; did you mean '[01m[KPFN_vkDestroyCuModuleNVX[m[K'?
  603 |     [01;31m[KPFN_vkDestroyCudaModuleNV[m[K DestroyCudaModuleNV;
      |     [01;31m[K^~~~~~~~~~~~~~~~~~~~~~~~~[m[K
      |     [32m[KPFN_vkDestroyCuModuleNVX[m[K
[01m[K/nix/store/m4i01ddzjkdmr1fmidmin7by324m9l3y-vulkan-utility-libraries-1.3.270/include/vulkan/utility/vk_dispatch_table.h:[m[K In function '[01m[Kvoid vkuInitDeviceDispatchTable(VkDevice, VkuDeviceDispatchTable*, PFN_vkGetDeviceProcAddr)[m[K':
[01m[K/nix/store/m4i01ddzjkdmr1fmidmin7by324m9l3y-vulkan-utility-libraries-1.3.270/include/vulkan/utility/vk_dispatch_table.h:1188:12:[m[K [01;31m[Kerror: [m[K'[01m[KVkuDeviceDispatchTable[m[K' {aka '[01m[Kstruct VkuDeviceDispatchTable_[m[K'} has no member named '[01m[KCreateCudaModuleNV[m[K'; did you mean '[01m[KCreateCuModuleNVX[m[K'?
 1188 |     table->[01;31m[KCreateCudaModuleNV[m[K = (PFN_vkCreateCudaModuleNV)gdpa(device, "vkCreateCudaModuleNV");
      |            [01;31m[K^~~~~~~~~~~~~~~~~~[m[K
      |            [32m[KCreateCuModuleNVX[m[K
[01m[K/nix/store/m4i01ddzjkdmr1fmidmin7by324m9l3y-vulkan-utility-libraries-1.3.270/include/vulkan/utility/vk_dispatch_table.h:604:5:[m[K [01;31m[Kerror: [m[K'[01m[KPFN_vkDestroyCudaFunctionNV[m[K' does not name a type; did you mean '[01m[KPFN_vkDestroyCuFunctionNVX[m[K'?
  604 |     [01;31m[KPFN_vkDestroyCudaFunctionNV[m[K DestroyCudaFunctionNV;
      |     [01;31m[K^~~~~~~~~~~~~~~~~~~~~~~~~~~[m[K
      |     [32m[KPFN_vkDestroyCuFunctionNVX[m[K
[01m[K/nix/store/m4i01ddzjkdmr1fmidmin7by324m9l3y-vulkan-utility-libraries-1.3.270/include/vulkan/utility/vk_dispatch_table.h:1188:34:[m[K [01;31m[Kerror: [m[K'[01m[KPFN_vkCreateCudaModuleNV[m[K' was not declared in this scope; did you mean '[01m[KPFN_vkCreateCuModuleNVX[m[K'?
 1188 |     table->CreateCudaModuleNV = ([01;31m[KPFN_vkCreateCudaModuleNV[m[K)gdpa(device, "vkCreateCudaModuleNV");
      |                                  [01;31m[K^~~~~~~~~~~~~~~~~~~~~~~~[m[K
      |                                  [32m[KPFN_vkCreateCuModuleNVX[m[K
[01m[K/nix/store/m4i01ddzjkdmr1fmidmin7by324m9l3y-vulkan-utility-libraries-1.3.270/include/vulkan/utility/vk_dispatch_table.h:1189:36:[m[K [01;31m[Kerror: [m[K'[01m[KPFN_vkGetCudaModuleCacheNV[m[K' was not declared in this scope
 1189 |     table->GetCudaModuleCacheNV = ([01;31m[KPFN_vkGetCudaModuleCacheNV[m[K)gdpa(device, "vkGetCudaModuleCacheNV");
      |                                    [01;31m[K^~~~~~~~~~~~~~~~~~~~~~~~~~[m[K
[01m[K/nix/store/m4i01ddzjkdmr1fmidmin7by324m9l3y-vulkan-utility-libraries-1.3.270/include/vulkan/utility/vk_dispatch_table.h:1189:12:[m[K [01;31m[Kerror: [m[K'[01m[KVkuDeviceDispatchTable[m[K' {aka '[01m[Kstruct VkuDeviceDispatchTable_[m[K'} has no member named '[01m[KGetCudaModuleCacheNV[m[K'
 1189 |     table->[01;31m[KGetCudaModuleCacheNV[m[K = (PFN_vkGetCudaModuleCacheNV)gdpa(device, "vkGetCudaModuleCacheNV");
      |            [01;31m[K^~~~~~~~~~~~~~~~~~~~[m[K
[01m[K/nix/store/m4i01ddzjkdmr1fmidmin7by324m9l3y-vulkan-utility-libraries-1.3.270/include/vulkan/utility/vk_dispatch_table.h:1190:12:[m[K [01;31m[Kerror: [m[K'[01m[KVkuDeviceDispatchTable[m[K' {aka '[01m[Kstruct VkuDeviceDispatchTable_[m[K'} has no member named '[01m[KCreateCudaFunctionNV[m[K'; did you mean '[01m[KCreateCuFunctionNVX[m[K'?
 1190 |     table->[01;31m[KCreateCudaFunctionNV[m[K = (PFN_vkCreateCudaFunctionNV)gdpa(device, "vkCreateCudaFunctionNV");
      |            [01;31m[K^~~~~~~~~~~~~~~~~~~~[m[K
      |            [32m[KCreateCuFunctionNVX[m[K
[01m[K/nix/store/m4i01ddzjkdmr1fmidmin7by324m9l3y-vulkan-utility-libraries-1.3.270/include/vulkan/utility/vk_dispatch_table.h:605:5:[m[K [01;31m[Kerror: [m[K'[01m[KPFN_vkCmdCudaLaunchKernelNV[m[K' does not name a type; did you mean '[01m[KPFN_vkCmdCuLaunchKernelNVX[m[K'?
  605 |     [01;31m[KPFN_vkCmdCudaLaunchKernelNV[m[K CmdCudaLaunchKernelNV;
      |     [01;31m[K^~~~~~~~~~~~~~~~~~~~~~~~~~~[m[K
      |     [32m[KPFN_vkCmdCuLaunchKernelNVX[m[K
[01m[K/nix/store/m4i01ddzjkdmr1fmidmin7by324m9l3y-vulkan-utility-libraries-1.3.270/include/vulkan/utility/vk_dispatch_table.h:[m[K In function '[01m[Kvoid vkuInitDeviceDispatchTable(VkDevice, VkuDeviceDispatchTable*, PFN_vkGetDeviceProcAddr)[m[K':
[01m[K/nix/store/m4i01ddzjkdmr1fmidmin7by324m9l3y-vulkan-utility-libraries-1.3.270/include/vulkan/utility/vk_dispatch_table.h:1188:12:[m[K [01;31m[Kerror: [m[K'[01m[KVkuDeviceDispatchTable[m[K' {aka '[01m[Kstruct VkuDeviceDispatchTable_[m[K'} has no member named '[01m[KCreateCudaModuleNV[m[K'; did you mean '[01m[KCreateCuModuleNVX[m[K'?
 1188 |     table->[01;31m[KCreateCudaModuleNV[m[K = (PFN_vkCreateCudaModuleNV)gdpa(device, "vkCreateCudaModuleNV");
      |            [01;31m[K^~~~~~~~~~~~~~~~~~[m[K
      |            [32m[KCreateCuModuleNVX[m[K
[01m[K/nix/store/m4i01ddzjkdmr1fmidmin7by324m9l3y-vulkan-utility-libraries-1.3.270/include/vulkan/utility/vk_dispatch_table.h:1189:36:[m[K [01;31m[Kerror: [m[K'[01m[KPFN_vkGetCudaModuleCacheNV[m[K' was not declared in this scope
 1189 |     table->GetCudaModuleCacheNV = ([01;31m[KPFN_vkGetCudaModuleCacheNV[m[K)gdpa(device, "vkGetCudaModuleCacheNV");
      |                                    [01;31m[K^~~~~~~~~~~~~~~~~~~~~~~~~~[m[K
[01m[K/nix/store/m4i01ddzjkdmr1fmidmin7by324m9l3y-vulkan-utility-libraries-1.3.270/include/vulkan/utility/vk_dispatch_table.h:1190:12:[m[K [01;31m[Kerror: [m[K'[01m[KVkuDeviceDispatchTable[m[K' {aka '[01m[Kstruct VkuDeviceDispatchTable_[m[K'} has no member named '[01m[KCreateCudaFunctionNV[m[K'; did you mean '[01m[KCreateCuFunctionNVX[m[K'?
 1190 |     table->[01;31m[KCreateCudaFunctionNV[m[K = (PFN_vkCreateCudaFunctionNV)gdpa(device, "vkCreateCudaFunctionNV");
      |            [01;31m[K^~~~~~~~~~~~~~~~~~~~[m[K
      |            [32m[KCreateCuFunctionNVX[m[K
[01m[K/nix/store/m4i01ddzjkdmr1fmidmin7by324m9l3y-vulkan-utility-libraries-1.3.270/include/vulkan/utility/vk_dispatch_table.h:1190:36:[m[K [01;31m[Kerror: [m[K'[01m[KPFN_vkCreateCudaFunctionNV[m[K' was not declared in this scope; did you mean '[01m[KPFN_vkCreateCuFunctionNVX[m[K'?
 1190 |     table->CreateCudaFunctionNV = ([01;31m[KPFN_vkCreateCudaFunctionNV[m[K)gdpa(device, "vkCreateCudaFunctionNV");
      |                                    [01;31m[K^~~~~~~~~~~~~~~~~~~~~~~~~~[m[K
      |                                    [32m[KPFN_vkCreateCuFunctionNVX[m[K
[01m[K/nix/store/m4i01ddzjkdmr1fmidmin7by324m9l3y-vulkan-utility-libraries-1.3.270/include/vulkan/utility/vk_dispatch_table.h:1188:34:[m[K [01;31m[Kerror: [m[K'[01m[KPFN_vkCreateCudaModuleNV[m[K' was not declared in this scope; did you mean '[01m[KPFN_vkCreateCuModuleNVX[m[K'?
 1188 |     table->CreateCudaModuleNV = ([01;31m[KPFN_vkCreateCudaModuleNV[m[K)gdpa(device, "vkCreateCudaModuleNV");
      |                                  [01;31m[K^~~~~~~~~~~~~~~~~~~~~~~~[m[K
      |                                  [32m[KPFN_vkCreateCuModuleNVX[m[K
[01m[K/nix/store/m4i01ddzjkdmr1fmidmin7by324m9l3y-vulkan-utility-libraries-1.3.270/include/vulkan/utility/vk_dispatch_table.h:1191:12:[m[K [01;31m[Kerror: [m[K'[01m[KVkuDeviceDispatchTable[m[K' {aka '[01m[Kstruct VkuDeviceDispatchTable_[m[K'} has no member named '[01m[KDestroyCudaModuleNV[m[K'; did you mean '[01m[KDestroyCuModuleNVX[m[K'?
 1191 |     table->[01;31m[KDestroyCudaModuleNV[m[K = (PFN_vkDestroyCudaModuleNV)gdpa(device, "vkDestroyCudaModuleNV");
      |            [01;31m[K^~~~~~~~~~~~~~~~~~~[m[K
      |            [32m[KDestroyCuModuleNVX[m[K
[01m[K/nix/store/m4i01ddzjkdmr1fmidmin7by324m9l3y-vulkan-utility-libraries-1.3.270/include/vulkan/utility/vk_dispatch_table.h:1189:12:[m[K [01;31m[Kerror: [m[K'[01m[KVkuDeviceDispatchTable[m[K' {aka '[01m[Kstruct VkuDeviceDispatchTable_[m[K'} has no member named '[01m[KGetCudaModuleCacheNV[m[K'
 1189 |     table->[01;31m[KGetCudaModuleCacheNV[m[K = (PFN_vkGetCudaModuleCacheNV)gdpa(device, "vkGetCudaModuleCacheNV");
      |            [01;31m[K^~~~~~~~~~~~~~~~~~~~[m[K
[01m[K/nix/store/m4i01ddzjkdmr1fmidmin7by324m9l3y-vulkan-utility-libraries-1.3.270/include/vulkan/utility/vk_dispatch_table.h:1190:36:[m[K [01;31m[Kerror: [m[K'[01m[KPFN_vkCreateCudaFunctionNV[m[K' was not declared in this scope; did you mean '[01m[KPFN_vkCreateCuFunctionNVX[m[K'?
 1190 |     table->CreateCudaFunctionNV = ([01;31m[KPFN_vkCreateCudaFunctionNV[m[K)gdpa(device, "vkCreateCudaFunctionNV");
      |                                    [01;31m[K^~~~~~~~~~~~~~~~~~~~~~~~~~[m[K
      |                                    [32m[KPFN_vkCreateCuFunctionNVX[m[K
[01m[K/nix/store/m4i01ddzjkdmr1fmidmin7by324m9l3y-vulkan-utility-libraries-1.3.270/include/vulkan/utility/vk_dispatch_table.h:1191:12:[m[K [01;31m[Kerror: [m[K'[01m[KVkuDeviceDispatchTable[m[K' {aka '[01m[Kstruct VkuDeviceDispatchTable_[m[K'} has no member named '[01m[KDestroyCudaModuleNV[m[K'; did you mean '[01m[KDestroyCuModuleNVX[m[K'?
 1191 |     table->[01;31m[KDestroyCudaModuleNV[m[K = (PFN_vkDestroyCudaModuleNV)gdpa(device, "vkDestroyCudaModuleNV");
      |            [01;31m[K^~~~~~~~~~~~~~~~~~~[m[K
      |            [32m[KDestroyCuModuleNVX[m[K
[01m[K/nix/store/m4i01ddzjkdmr1fmidmin7by324m9l3y-vulkan-utility-libraries-1.3.270/include/vulkan/utility/vk_dispatch_table.h:1191:35:[m[K [01;31m[Kerror: [m[K'[01m[KPFN_vkDestroyCudaModuleNV[m[K' was not declared in this scope; did you mean '[01m[KPFN_vkDestroyCuModuleNVX[m[K'?
 1191 |     table->DestroyCudaModuleNV = ([01;31m[KPFN_vkDestroyCudaModuleNV[m[K)gdpa(device, "vkDestroyCudaModuleNV");
      |                                   [01;31m[K^~~~~~~~~~~~~~~~~~~~~~~~~[m[K
      |                                   [32m[KPFN_vkDestroyCuModuleNVX[m[K
[01m[K/nix/store/m4i01ddzjkdmr1fmidmin7by324m9l3y-vulkan-utility-libraries-1.3.270/include/vulkan/utility/vk_dispatch_table.h:1192:12:[m[K [01;31m[Kerror: [m[K'[01m[KVkuDeviceDispatchTable[m[K' {aka '[01m[Kstruct VkuDeviceDispatchTable_[m[K'} has no member named '[01m[KDestroyCudaFunctionNV[m[K'; did you mean '[01m[KDestroyCuFunctionNVX[m[K'?
 1192 |     table->[01;31m[KDestroyCudaFunctionNV[m[K = (PFN_vkDestroyCudaFunctionNV)gdpa(device, "vkDestroyCudaFunctionNV");
      |            [01;31m[K^~~~~~~~~~~~~~~~~~~~~[m[K
      |            [32m[KDestroyCuFunctionNVX[m[K
[01m[K/nix/store/m4i01ddzjkdmr1fmidmin7by324m9l3y-vulkan-utility-libraries-1.3.270/include/vulkan/utility/vk_dispatch_table.h:1189:36:[m[K [01;31m[Kerror: [m[K'[01m[KPFN_vkGetCudaModuleCacheNV[m[K' was not declared in this scope
 1189 |     table->GetCudaModuleCacheNV = ([01;31m[KPFN_vkGetCudaModuleCacheNV[m[K)gdpa(device, "vkGetCudaModuleCacheNV");
      |                                    [01;31m[K^~~~~~~~~~~~~~~~~~~~~~~~~~[m[K
[01m[K/nix/store/m4i01ddzjkdmr1fmidmin7by324m9l3y-vulkan-utility-libraries-1.3.270/include/vulkan/utility/vk_dispatch_table.h:1190:12:[m[K [01;31m[Kerror: [m[K'[01m[KVkuDeviceDispatchTable[m[K' {aka '[01m[Kstruct VkuDeviceDispatchTable_[m[K'} has no member named '[01m[KCreateCudaFunctionNV[m[K'; did you mean '[01m[KCreateCuFunctionNVX[m[K'?
 1190 |     table->[01;31m[KCreateCudaFunctionNV[m[K = (PFN_vkCreateCudaFunctionNV)gdpa(device, "vkCreateCudaFunctionNV");
      |            [01;31m[K^~~~~~~~~~~~~~~~~~~~[m[K
      |            [32m[KCreateCuFunctionNVX[m[K
[01m[K/nix/store/m4i01ddzjkdmr1fmidmin7by324m9l3y-vulkan-utility-libraries-1.3.270/include/vulkan/utility/vk_dispatch_table.h:1191:35:[m[K [01;31m[Kerror: [m[K'[01m[KPFN_vkDestroyCudaModuleNV[m[K' was not declared in this scope; did you mean '[01m[KPFN_vkDestroyCuModuleNVX[m[K'?
 1191 |     table->DestroyCudaModuleNV = ([01;31m[KPFN_vkDestroyCudaModuleNV[m[K)gdpa(device, "vkDestroyCudaModuleNV");
      |                                   [01;31m[K^~~~~~~~~~~~~~~~~~~~~~~~~[m[K
      |                                   [32m[KPFN_vkDestroyCuModuleNVX[m[K
[01m[K/nix/store/m4i01ddzjkdmr1fmidmin7by324m9l3y-vulkan-utility-libraries-1.3.270/include/vulkan/utility/vk_dispatch_table.h:1192:12:[m[K [01;31m[Kerror: [m[K'[01m[KVkuDeviceDispatchTable[m[K' {aka '[01m[Kstruct VkuDeviceDispatchTable_[m[K'} has no member named '[01m[KDestroyCudaFunctionNV[m[K'; did you mean '[01m[KDestroyCuFunctionNVX[m[K'?
 1192 |     table->[01;31m[KDestroyCudaFunctionNV[m[K = (PFN_vkDestroyCudaFunctionNV)gdpa(device, "vkDestroyCudaFunctionNV");
      |            [01;31m[K^~~~~~~~~~~~~~~~~~~~~[m[K
      |            [32m[KDestroyCuFunctionNVX[m[K
[01m[K/nix/store/m4i01ddzjkdmr1fmidmin7by324m9l3y-vulkan-utility-libraries-1.3.270/include/vulkan/utility/vk_dispatch_table.h:1190:36:[m[K [01;31m[Kerror: [m[K'[01m[KPFN_vkCreateCudaFunctionNV[m[K' was not declared in this scope; did you mean '[01m[KPFN_vkCreateCuFunctionNVX[m[K'?
 1190 |     table->CreateCudaFunctionNV = ([01;31m[KPFN_vkCreateCudaFunctionNV[m[K)gdpa(device, "vkCreateCudaFunctionNV");
      |                                    [01;31m[K^~~~~~~~~~~~~~~~~~~~~~~~~~[m[K
      |                                    [32m[KPFN_vkCreateCuFunctionNVX[m[K
[01m[K/nix/store/m4i01ddzjkdmr1fmidmin7by324m9l3y-vulkan-utility-libraries-1.3.270/include/vulkan/utility/vk_dispatch_table.h:1191:12:[m[K [01;31m[Kerror: [m[K'[01m[KVkuDeviceDispatchTable[m[K' {aka '[01m[Kstruct VkuDeviceDispatchTable_[m[K'} has no member named '[01m[KDestroyCudaModuleNV[m[K'; did you mean '[01m[KDestroyCuModuleNVX[m[K'?
 1191 |     table->[01;31m[KDestroyCudaModuleNV[m[K = (PFN_vkDestroyCudaModuleNV)gdpa(device, "vkDestroyCudaModuleNV");
      |            [01;31m[K^~~~~~~~~~~~~~~~~~~[m[K
      |            [32m[KDestroyCuModuleNVX[m[K
[01m[K/nix/store/m4i01ddzjkdmr1fmidmin7by324m9l3y-vulkan-utility-libraries-1.3.270/include/vulkan/utility/vk_dispatch_table.h:1192:37:[m[K [01;31m[Kerror: [m[K'[01m[KPFN_vkDestroyCudaFunctionNV[m[K' was not declared in this scope; did you mean '[01m[KPFN_vkDestroyCuFunctionNVX[m[K'?
 1192 |     table->DestroyCudaFunctionNV = ([01;31m[KPFN_vkDestroyCudaFunctionNV[m[K)gdpa(device, "vkDestroyCudaFunctionNV");
      |                                     [01;31m[K^~~~~~~~~~~~~~~~~~~~~~~~~~~[m[K
      |                                     [32m[KPFN_vkDestroyCuFunctionNVX[m[K
[01m[K/nix/store/m4i01ddzjkdmr1fmidmin7by324m9l3y-vulkan-utility-libraries-1.3.270/include/vulkan/utility/vk_dispatch_table.h:1193:12:[m[K [01;31m[Kerror: [m[K'[01m[KVkuDeviceDispatchTable[m[K' {aka '[01m[Kstruct VkuDeviceDispatchTable_[m[K'} has no member named '[01m[KCmdCudaLaunchKernelNV[m[K'; did you mean '[01m[KCmdCuLaunchKernelNVX[m[K'?
 1193 |     table->[01;31m[KCmdCudaLaunchKernelNV[m[K = (PFN_vkCmdCudaLaunchKernelNV)gdpa(device, "vkCmdCudaLaunchKernelNV");
      |            [01;31m[K^~~~~~~~~~~~~~~~~~~~~[m[K
      |            [32m[KCmdCuLaunchKernelNVX[m[K
[01m[K/nix/store/m4i01ddzjkdmr1fmidmin7by324m9l3y-vulkan-utility-libraries-1.3.270/include/vulkan/utility/vk_dispatch_table.h:1192:37:[m[K [01;31m[Kerror: [m[K'[01m[KPFN_vkDestroyCudaFunctionNV[m[K' was not declared in this scope; did you mean '[01m[KPFN_vkDestroyCuFunctionNVX[m[K'?
 1192 |     table->DestroyCudaFunctionNV = ([01;31m[KPFN_vkDestroyCudaFunctionNV[m[K)gdpa(device, "vkDestroyCudaFunctionNV");
      |                                     [01;31m[K^~~~~~~~~~~~~~~~~~~~~~~~~~~[m[K
      |                                     [32m[KPFN_vkDestroyCuFunctionNVX[m[K
[01m[K/nix/store/m4i01ddzjkdmr1fmidmin7by324m9l3y-vulkan-utility-libraries-1.3.270/include/vulkan/utility/vk_dispatch_table.h:1193:12:[m[K [01;31m[Kerror: [m[K'[01m[KVkuDeviceDispatchTable[m[K' {aka '[01m[Kstruct VkuDeviceDispatchTable_[m[K'} has no member named '[01m[KCmdCudaLaunchKernelNV[m[K'; did you mean '[01m[KCmdCuLaunchKernelNVX[m[K'?
 1193 |     table->[01;31m[KCmdCudaLaunchKernelNV[m[K = (PFN_vkCmdCudaLaunchKernelNV)gdpa(device, "vkCmdCudaLaunchKernelNV");
      |            [01;31m[K^~~~~~~~~~~~~~~~~~~~~[m[K
      |            [32m[KCmdCuLaunchKernelNVX[m[K
[01m[K/nix/store/m4i01ddzjkdmr1fmidmin7by324m9l3y-vulkan-utility-libraries-1.3.270/include/vulkan/utility/vk_dispatch_table.h:1191:35:[m[K [01;31m[Kerror: [m[K'[01m[KPFN_vkDestroyCudaModuleNV[m[K' was not declared in this scope; did you mean '[01m[KPFN_vkDestroyCuModuleNVX[m[K'?
 1191 |     table->DestroyCudaModuleNV = ([01;31m[KPFN_vkDestroyCudaModuleNV[m[K)gdpa(device, "vkDestroyCudaModuleNV");
      |                                   [01;31m[K^~~~~~~~~~~~~~~~~~~~~~~~~[m[K
      |                                   [32m[KPFN_vkDestroyCuModuleNVX[m[K
[01m[K/nix/store/m4i01ddzjkdmr1fmidmin7by324m9l3y-vulkan-utility-libraries-1.3.270/include/vulkan/utility/vk_dispatch_table.h:1192:12:[m[K [01;31m[Kerror: [m[K'[01m[KVkuDeviceDispatchTable[m[K' {aka '[01m[Kstruct VkuDeviceDispatchTable_[m[K'} has no member named '[01m[KDestroyCudaFunctionNV[m[K'; did you mean '[01m[KDestroyCuFunctionNVX[m[K'?
 1192 |     table->[01;31m[KDestroyCudaFunctionNV[m[K = (PFN_vkDestroyCudaFunctionNV)gdpa(device, "vkDestroyCudaFunctionNV");
      |            [01;31m[K^~~~~~~~~~~~~~~~~~~~~[m[K
      |            [32m[KDestroyCuFunctionNVX[m[K
[01m[K/nix/store/m4i01ddzjkdmr1fmidmin7by324m9l3y-vulkan-utility-libraries-1.3.270/include/vulkan/utility/vk_dispatch_table.h:1193:37:[m[K [01;31m[Kerror: [m[K'[01m[KPFN_vkCmdCudaLaunchKernelNV[m[K' was not declared in this scope; did you mean '[01m[KPFN_vkCmdCuLaunchKernelNVX[m[K'?
 1193 |     table->CmdCudaLaunchKernelNV = ([01;31m[KPFN_vkCmdCudaLaunchKernelNV[m[K)gdpa(device, "vkCmdCudaLaunchKernelNV");
      |                                     [01;31m[K^~~~~~~~~~~~~~~~~~~~~~~~~~~[m[K
      |                                     [32m[KPFN_vkCmdCuLaunchKernelNVX[m[K
[01m[K/nix/store/m4i01ddzjkdmr1fmidmin7by324m9l3y-vulkan-utility-libraries-1.3.270/include/vulkan/utility/vk_dispatch_table.h:1192:37:[m[K [01;31m[Kerror: [m[K'[01m[KPFN_vkDestroyCudaFunctionNV[m[K' was not declared in this scope; did you mean '[01m[KPFN_vkDestroyCuFunctionNVX[m[K'?
 1192 |     table->DestroyCudaFunctionNV = ([01;31m[KPFN_vkDestroyCudaFunctionNV[m[K)gdpa(device, "vkDestroyCudaFunctionNV");
      |                                     [01;31m[K^~~~~~~~~~~~~~~~~~~~~~~~~~~[m[K
      |                                     [32m[KPFN_vkDestroyCuFunctionNVX[m[K
[01m[K/nix/store/m4i01ddzjkdmr1fmidmin7by324m9l3y-vulkan-utility-libraries-1.3.270/include/vulkan/utility/vk_dispatch_table.h:1193:12:[m[K [01;31m[Kerror: [m[K'[01m[KVkuDeviceDispatchTable[m[K' {aka '[01m[Kstruct VkuDeviceDispatchTable_[m[K'} has no member named '[01m[KCmdCudaLaunchKernelNV[m[K'; did you mean '[01m[KCmdCuLaunchKernelNVX[m[K'?
 1193 |     table->[01;31m[KCmdCudaLaunchKernelNV[m[K = (PFN_vkCmdCudaLaunchKernelNV)gdpa(device, "vkCmdCudaLaunchKernelNV");
      |            [01;31m[K^~~~~~~~~~~~~~~~~~~~~[m[K
      |            [32m[KCmdCuLaunchKernelNVX[m[K
[01m[K/nix/store/m4i01ddzjkdmr1fmidmin7by324m9l3y-vulkan-utility-libraries-1.3.270/include/vulkan/utility/vk_dispatch_table.h:1193:37:[m[K [01;31m[Kerror: [m[K'[01m[KPFN_vkCmdCudaLaunchKernelNV[m[K' was not declared in this scope; did you mean '[01m[KPFN_vkCmdCuLaunchKernelNVX[m[K'?
 1193 |     table->CmdCudaLaunchKernelNV = ([01;31m[KPFN_vkCmdCudaLaunchKernelNV[m[K)gdpa(device, "vkCmdCudaLaunchKernelNV");
      |                                     [01;31m[K^~~~~~~~~~~~~~~~~~~~~~~~~~~[m[K
      |                                     [32m[KPFN_vkCmdCuLaunchKernelNVX[m[K
[01m[K/nix/store/m4i01ddzjkdmr1fmidmin7by324m9l3y-vulkan-utility-libraries-1.3.270/include/vulkan/utility/vk_dispatch_table.h:1193:37:[m[K [01;31m[Kerror: [m[K'[01m[KPFN_vkCmdCudaLaunchKernelNV[m[K' was not declared in this scope; did you mean '[01m[KPFN_vkCmdCuLaunchKernelNVX[m[K'?
 1193 |     table->CmdCudaLaunchKernelNV = ([01;31m[KPFN_vkCmdCudaLaunchKernelNV[m[K)gdpa(device, "vkCmdCudaLaunchKernelNV");
      |                                     [01;31m[K^~~~~~~~~~~~~~~~~~~~~~~~~~~[m[K
      |                                     [32m[KPFN_vkCmdCuLaunchKernelNVX[m[K
make[2]: *** [layersvt/CMakeFiles/VkLayer_screenshot.dir/build.make:104: layersvt/CMakeFiles/VkLayer_screenshot.dir/vk_layer_table.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[2]: *** [layersvt/CMakeFiles/VkLayer_monitor.dir/build.make:90: layersvt/CMakeFiles/VkLayer_monitor.dir/vk_layer_table.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[2]: *** [layersvt/CMakeFiles/VkLayer_monitor.dir/build.make:76: layersvt/CMakeFiles/VkLayer_monitor.dir/monitor.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:433: layersvt/CMakeFiles/VkLayer_monitor.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
In file included from [01m[K/build/source/layersvt/screenshot.cpp:39[m[K:
[01m[K/nix/store/m4i01ddzjkdmr1fmidmin7by324m9l3y-vulkan-utility-libraries-1.3.270/include/vulkan/vk_enum_string_helper.h:[m[K In function '[01m[Kconst char* string_VkStructureType(VkStructureType)[m[K':
[01m[K/nix/store/m4i01ddzjkdmr1fmidmin7by324m9l3y-vulkan-utility-libraries-1.3.270/include/vulkan/vk_enum_string_helper.h:832:14:[m[K [01;31m[Kerror: [m[K'[01m[KVK_STRUCTURE_TYPE_PHYSICAL_DEVICE_RELAXED_LINE_RASTERIZATION_FEATURES_IMG[m[K' was not declared in this scope; did you mean '[01m[KVK_STRUCTURE_TYPE_PHYSICAL_DEVICE_LINE_RASTERIZATION_FEATURES_EXT[m[K'?
  832 |         case [01;31m[KVK_STRUCTURE_TYPE_PHYSICAL_DEVICE_RELAXED_LINE_RASTERIZATION_FEATURES_IMG[m[K:
      |              [01;31m[K^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~[m[K
      |              [32m[KVK_STRUCTURE_TYPE_PHYSICAL_DEVICE_LINE_RASTERIZATION_FEATURES_EXT[m[K
[01m[K/nix/store/m4i01ddzjkdmr1fmidmin7by324m9l3y-vulkan-utility-libraries-1.3.270/include/vulkan/vk_enum_string_helper.h:1350:14:[m[K [01;31m[Kerror: [m[K'[01m[KVK_STRUCTURE_TYPE_CUDA_MODULE_CREATE_INFO_NV[m[K' was not declared in this scope; did you mean '[01m[KVK_STRUCTURE_TYPE_CU_MODULE_CREATE_INFO_NVX[m[K'?
 1350 |         case [01;31m[KVK_STRUCTURE_TYPE_CUDA_MODULE_CREATE_INFO_NV[m[K:
      |              [01;31m[K^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~[m[K
      |              [32m[KVK_STRUCTURE_TYPE_CU_MODULE_CREATE_INFO_NVX[m[K
[01m[K/nix/store/m4i01ddzjkdmr1fmidmin7by324m9l3y-vulkan-utility-libraries-1.3.270/include/vulkan/vk_enum_string_helper.h:1352:14:[m[K [01;31m[Kerror: [m[K'[01m[KVK_STRUCTURE_TYPE_CUDA_FUNCTION_CREATE_INFO_NV[m[K' was not declared in this scope; did you mean '[01m[KVK_STRUCTURE_TYPE_CU_FUNCTION_CREATE_INFO_NVX[m[K'?
 1352 |         case [01;31m[KVK_STRUCTURE_TYPE_CUDA_FUNCTION_CREATE_INFO_NV[m[K:
      |              [01;31m[K^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~[m[K
      |              [32m[KVK_STRUCTURE_TYPE_CU_FUNCTION_CREATE_INFO_NVX[m[K
* Generated  api_dump.cpp
[01m[K/nix/store/m4i01ddzjkdmr1fmidmin7by324m9l3y-vulkan-utility-libraries-1.3.270/include/vulkan/vk_enum_string_helper.h:1354:14:[m[K [01;31m[Kerror: [m[K'[01m[KVK_STRUCTURE_TYPE_CUDA_LAUNCH_INFO_NV[m[K' was not declared in this scope; did you mean '[01m[KVK_STRUCTURE_TYPE_CU_LAUNCH_INFO_NVX[m[K'?
 1354 |         case [01;31m[KVK_STRUCTURE_TYPE_CUDA_LAUNCH_INFO_NV[m[K:
      |              [01;31m[K^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~[m[K
      |              [32m[KVK_STRUCTURE_TYPE_CU_LAUNCH_INFO_NVX[m[K
[ 69%] Built target generate_api_cpp
[01m[K/nix/store/m4i01ddzjkdmr1fmidmin7by324m9l3y-vulkan-utility-libraries-1.3.270/include/vulkan/vk_enum_string_helper.h:1356:14:[m[K [01;31m[Kerror: [m[K'[01m[KVK_STRUCTURE_TYPE_PHYSICAL_DEVICE_CUDA_KERNEL_LAUNCH_FEATURES_NV[m[K' was not declared in this scope; did you mean '[01m[KVK_STRUCTURE_TYPE_PHYSICAL_DEVICE_SHADER_SM_BUILTINS_FEATURES_NV[m[K'?
 1356 |         case [01;31m[KVK_STRUCTURE_TYPE_PHYSICAL_DEVICE_CUDA_KERNEL_LAUNCH_FEATURES_NV[m[K:
      |              [01;31m[K^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~[m[K
      |              [32m[KVK_STRUCTURE_TYPE_PHYSICAL_DEVICE_SHADER_SM_BUILTINS_FEATURES_NV[m[K
[01m[K/nix/store/m4i01ddzjkdmr1fmidmin7by324m9l3y-vulkan-utility-libraries-1.3.270/include/vulkan/vk_enum_string_helper.h:1358:14:[m[K [01;31m[Kerror: [m[K'[01m[KVK_STRUCTURE_TYPE_PHYSICAL_DEVICE_CUDA_KERNEL_LAUNCH_PROPERTIES_NV[m[K' was not declared in this scope; did you mean '[01m[KVK_STRUCTURE_TYPE_PHYSICAL_DEVICE_SHADER_SM_BUILTINS_PROPERTIES_NV[m[K'?
 1358 |         case [01;31m[KVK_STRUCTURE_TYPE_PHYSICAL_DEVICE_CUDA_KERNEL_LAUNCH_PROPERTIES_NV[m[K:
      |              [01;31m[K^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~[m[K
      |              [32m[KVK_STRUCTURE_TYPE_PHYSICAL_DEVICE_SHADER_SM_BUILTINS_PROPERTIES_NV[m[K
[01m[K/nix/store/m4i01ddzjkdmr1fmidmin7by324m9l3y-vulkan-utility-libraries-1.3.270/include/vulkan/vk_enum_string_helper.h:1616:14:[m[K [01;31m[Kerror: [m[K'[01m[KVK_STRUCTURE_TYPE_DEVICE_QUEUE_SHADER_CORE_CONTROL_CREATE_INFO_ARM[m[K' was not declared in this scope; did you mean '[01m[KVK_STRUCTURE_TYPE_DEVICE_QUEUE_GLOBAL_PRIORITY_CREATE_INFO_KHR[m[K'?
 1616 |         case [01;31m[KVK_STRUCTURE_TYPE_DEVICE_QUEUE_SHADER_CORE_CONTROL_CREATE_INFO_ARM[m[K:
      |              [01;31m[K^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~[m[K
      |              [32m[KVK_STRUCTURE_TYPE_DEVICE_QUEUE_GLOBAL_PRIORITY_CREATE_INFO_KHR[m[K
[01m[K/nix/store/m4i01ddzjkdmr1fmidmin7by324m9l3y-vulkan-utility-libraries-1.3.270/include/vulkan/vk_enum_string_helper.h:1618:14:[m[K [01;31m[Kerror: [m[K'[01m[KVK_STRUCTURE_TYPE_PHYSICAL_DEVICE_SCHEDULING_CONTROLS_FEATURES_ARM[m[K' was not declared in this scope; did you mean '[01m[KVK_STRUCTURE_TYPE_PHYSICAL_DEVICE_DEPTH_CLIP_CONTROL_FEATURES_EXT[m[K'?
 1618 |         case [01;31m[KVK_STRUCTURE_TYPE_PHYSICAL_DEVICE_SCHEDULING_CONTROLS_FEATURES_ARM[m[K:
      |              [01;31m[K^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~[m[K
      |              [32m[KVK_STRUCTURE_TYPE_PHYSICAL_DEVICE_DEPTH_CLIP_CONTROL_FEATURES_EXT[m[K
[01m[K/nix/store/m4i01ddzjkdmr1fmidmin7by324m9l3y-vulkan-utility-libraries-1.3.270/include/vulkan/vk_enum_string_helper.h:1620:14:[m[K [01;31m[Kerror: [m[K'[01m[KVK_STRUCTURE_TYPE_PHYSICAL_DEVICE_SCHEDULING_CONTROLS_PROPERTIES_ARM[m[K' was not declared in this scope; did you mean '[01m[KVK_STRUCTURE_TYPE_PHYSICAL_DEVICE_SHADER_CORE_PROPERTIES_ARM[m[K'?
 1620 |         case [01;31m[KVK_STRUCTURE_TYPE_PHYSICAL_DEVICE_SCHEDULING_CONTROLS_PROPERTIES_ARM[m[K:
      |              [01;31m[K^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~[m[K
      |              [32m[KVK_STRUCTURE_TYPE_PHYSICAL_DEVICE_SHADER_CORE_PROPERTIES_ARM[m[K
[01m[K/nix/store/m4i01ddzjkdmr1fmidmin7by324m9l3y-vulkan-utility-libraries-1.3.270/include/vulkan/vk_enum_string_helper.h:[m[K In function '[01m[Kconst char* string_VkObjectType(VkObjectType)[m[K':
[01m[K/nix/store/m4i01ddzjkdmr1fmidmin7by324m9l3y-vulkan-utility-libraries-1.3.270/include/vulkan/vk_enum_string_helper.h:2006:14:[m[K [01;31m[Kerror: [m[K'[01m[KVK_OBJECT_TYPE_CUDA_MODULE_NV[m[K' was not declared in this scope; did you mean '[01m[KVK_OBJECT_TYPE_CU_MODULE_NVX[m[K'?
 2006 |         case [01;31m[KVK_OBJECT_TYPE_CUDA_MODULE_NV[m[K:
      |              [01;31m[K^~~~~~~~~~~~~~~~~~~~~~~~~~~~~[m[K
      |              [32m[KVK_OBJECT_TYPE_CU_MODULE_NVX[m[K
[01m[K/nix/store/m4i01ddzjkdmr1fmidmin7by324m9l3y-vulkan-utility-libraries-1.3.270/include/vulkan/vk_enum_string_helper.h:2008:14:[m[K [01;31m[Kerror: [m[K'[01m[KVK_OBJECT_TYPE_CUDA_FUNCTION_NV[m[K' was not declared in this scope; did you mean '[01m[KVK_OBJECT_TYPE_CU_FUNCTION_NVX[m[K'?
 2008 |         case [01;31m[KVK_OBJECT_TYPE_CUDA_FUNCTION_NV[m[K:
      |              [01;31m[K^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~[m[K
      |              [32m[KVK_OBJECT_TYPE_CU_FUNCTION_NVX[m[K
[01m[K/nix/store/m4i01ddzjkdmr1fmidmin7by324m9l3y-vulkan-utility-libraries-1.3.270/include/vulkan/vk_enum_string_helper.h:[m[K In function '[01m[Kconst char* string_VkDebugReportObjectTypeEXT(VkDebugReportObjectTypeEXT)[m[K':
[01m[K/nix/store/m4i01ddzjkdmr1fmidmin7by324m9l3y-vulkan-utility-libraries-1.3.270/include/vulkan/vk_enum_string_helper.h:3800:14:[m[K [01;31m[Kerror: [m[K'[01m[KVK_DEBUG_REPORT_OBJECT_TYPE_CUDA_MODULE_NV[m[K' was not declared in this scope; did you mean '[01m[KVK_DEBUG_REPORT_OBJECT_TYPE_CU_MODULE_NVX_EXT[m[K'?
 3800 |         case [01;31m[KVK_DEBUG_REPORT_OBJECT_TYPE_CUDA_MODULE_NV[m[K:
      |              [01;31m[K^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~[m[K
      |              [32m[KVK_DEBUG_REPORT_OBJECT_TYPE_CU_MODULE_NVX_EXT[m[K
[01m[K/nix/store/m4i01ddzjkdmr1fmidmin7by324m9l3y-vulkan-utility-libraries-1.3.270/include/vulkan/vk_enum_string_helper.h:3802:14:[m[K [01;31m[Kerror: [m[K'[01m[KVK_DEBUG_REPORT_OBJECT_TYPE_CUDA_FUNCTION_NV[m[K' was not declared in this scope; did you mean '[01m[KVK_DEBUG_REPORT_OBJECT_TYPE_CU_FUNCTION_NVX_EXT[m[K'?
 3802 |         case [01;31m[KVK_DEBUG_REPORT_OBJECT_TYPE_CUDA_FUNCTION_NV[m[K:
      |              [01;31m[K^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~[m[K
      |              [32m[KVK_DEBUG_REPORT_OBJECT_TYPE_CU_FUNCTION_NVX_EXT[m[K
[01m[K/nix/store/m4i01ddzjkdmr1fmidmin7by324m9l3y-vulkan-utility-libraries-1.3.270/include/vulkan/vk_enum_string_helper.h:[m[K At global scope:
[01m[K/nix/store/m4i01ddzjkdmr1fmidmin7by324m9l3y-vulkan-utility-libraries-1.3.270/include/vulkan/vk_enum_string_helper.h:8987:80:[m[K [01;31m[Kerror: [m[K'[01m[KVkPhysicalDeviceSchedulingControlsFlagBitsARM[m[K' was not declared in this scope; did you mean '[01m[Kstring_VkPhysicalDeviceSchedulingControlsFlagBitsARM[m[K'?
 8987 | static inline const char* string_VkPhysicalDeviceSchedulingControlsFlagBitsARM([01;31m[KVkPhysicalDeviceSchedulingControlsFlagBitsARM[m[K input_value) {
      |                                                                                [01;31m[K^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~[m[K
      |                                                                                [32m[Kstring_VkPhysicalDeviceSchedulingControlsFlagBitsARM[m[K
[01m[K/nix/store/m4i01ddzjkdmr1fmidmin7by324m9l3y-vulkan-utility-libraries-1.3.270/include/vulkan/vk_enum_string_helper.h:8997:77:[m[K [01;31m[Kerror: [m[K'[01m[KVkPhysicalDeviceSchedulingControlsFlagsARM[m[K' was not declared in this scope; did you mean '[01m[Kstring_VkPhysicalDeviceSchedulingControlsFlagsARM[m[K'?
 8997 | static inline std::string string_VkPhysicalDeviceSchedulingControlsFlagsARM([01;31m[KVkPhysicalDeviceSchedulingControlsFlagsARM[m[K input_value) {
      |                                                                             [01;31m[K^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~[m[K
      |                                                                             [32m[Kstring_VkPhysicalDeviceSchedulingControlsFlagsARM[m[K
[01m[K/nix/store/m4i01ddzjkdmr1fmidmin7by324m9l3y-vulkan-utility-libraries-1.3.270/include/vulkan/vk_enum_string_helper.h:8997:133:[m[K [01;31m[Kerror: [m[Kexpected '[01m[K,[m[K' or '[01m[K;[m[K' before '[01m[K{[m[K' token
 8997 | static inline std::string string_VkPhysicalDeviceSchedulingControlsFlagsARM(VkPhysicalDeviceSchedulingControlsFlagsARM input_value) [01;31m[K{[m[K
      |                                                                                                                                     [01;31m[K^[m[K
In file included from [01m[K/build/source/layersvt/vk_layer_table.h:22[m[K,
                 from [01m[K/build/source/layersvt/screenshot.cpp:40[m[K:
[01m[K/nix/store/m4i01ddzjkdmr1fmidmin7by324m9l3y-vulkan-utility-libraries-1.3.270/include/vulkan/utility/vk_dispatch_table.h:600:5:[m[K [01;31m[Kerror: [m[K'[01m[KPFN_vkCreateCudaModuleNV[m[K' does not name a type; did you mean '[01m[KPFN_vkCreateCuModuleNVX[m[K'?
  600 |     [01;31m[KPFN_vkCreateCudaModuleNV[m[K CreateCudaModuleNV;
      |     [01;31m[K^~~~~~~~~~~~~~~~~~~~~~~~[m[K
      |     [32m[KPFN_vkCreateCuModuleNVX[m[K
[01m[K/nix/store/m4i01ddzjkdmr1fmidmin7by324m9l3y-vulkan-utility-libraries-1.3.270/include/vulkan/utility/vk_dispatch_table.h:601:5:[m[K [01;31m[Kerror: [m[K'[01m[KPFN_vkGetCudaModuleCacheNV[m[K' does not name a type
  601 |     [01;31m[KPFN_vkGetCudaModuleCacheNV[m[K GetCudaModuleCacheNV;
      |     [01;31m[K^~~~~~~~~~~~~~~~~~~~~~~~~~[m[K
[01m[K/nix/store/m4i01ddzjkdmr1fmidmin7by324m9l3y-vulkan-utility-libraries-1.3.270/include/vulkan/utility/vk_dispatch_table.h:602:5:[m[K [01;31m[Kerror: [m[K'[01m[KPFN_vkCreateCudaFunctionNV[m[K' does not name a type; did you mean '[01m[KPFN_vkCreateCuFunctionNVX[m[K'?
  602 |     [01;31m[KPFN_vkCreateCudaFunctionNV[m[K CreateCudaFunctionNV;
      |     [01;31m[K^~~~~~~~~~~~~~~~~~~~~~~~~~[m[K
      |     [32m[KPFN_vkCreateCuFunctionNVX[m[K
[01m[K/nix/store/m4i01ddzjkdmr1fmidmin7by324m9l3y-vulkan-utility-libraries-1.3.270/include/vulkan/utility/vk_dispatch_table.h:603:5:[m[K [01;31m[Kerror: [m[K'[01m[KPFN_vkDestroyCudaModuleNV[m[K' does not name a type; did you mean '[01m[KPFN_vkDestroyCuModuleNVX[m[K'?
  603 |     [01;31m[KPFN_vkDestroyCudaModuleNV[m[K DestroyCudaModuleNV;
      |     [01;31m[K^~~~~~~~~~~~~~~~~~~~~~~~~[m[K
      |     [32m[KPFN_vkDestroyCuModuleNVX[m[K
[01m[K/nix/store/m4i01ddzjkdmr1fmidmin7by324m9l3y-vulkan-utility-libraries-1.3.270/include/vulkan/utility/vk_dispatch_table.h:604:5:[m[K [01;31m[Kerror: [m[K'[01m[KPFN_vkDestroyCudaFunctionNV[m[K' does not name a type; did you mean '[01m[KPFN_vkDestroyCuFunctionNVX[m[K'?
  604 |     [01;31m[KPFN_vkDestroyCudaFunctionNV[m[K DestroyCudaFunctionNV;
      |     [01;31m[K^~~~~~~~~~~~~~~~~~~~~~~~~~~[m[K
      |     [32m[KPFN_vkDestroyCuFunctionNVX[m[K
[01m[K/nix/store/m4i01ddzjkdmr1fmidmin7by324m9l3y-vulkan-utility-libraries-1.3.270/include/vulkan/utility/vk_dispatch_table.h:605:5:[m[K [01;31m[Kerror: [m[K'[01m[KPFN_vkCmdCudaLaunchKernelNV[m[K' does not name a type; did you mean '[01m[KPFN_vkCmdCuLaunchKernelNVX[m[K'?
  605 |     [01;31m[KPFN_vkCmdCudaLaunchKernelNV[m[K CmdCudaLaunchKernelNV;
      |     [01;31m[K^~~~~~~~~~~~~~~~~~~~~~~~~~~[m[K
      |     [32m[KPFN_vkCmdCuLaunchKernelNVX[m[K
[01m[K/nix/store/m4i01ddzjkdmr1fmidmin7by324m9l3y-vulkan-utility-libraries-1.3.270/include/vulkan/utility/vk_dispatch_table.h:[m[K In function '[01m[Kvoid vkuInitDeviceDispatchTable(VkDevice, VkuDeviceDispatchTable*, PFN_vkGetDeviceProcAddr)[m[K':
[01m[K/nix/store/m4i01ddzjkdmr1fmidmin7by324m9l3y-vulkan-utility-libraries-1.3.270/include/vulkan/utility/vk_dispatch_table.h:1188:12:[m[K [01;31m[Kerror: [m[K'[01m[KVkuDeviceDispatchTable[m[K' {aka '[01m[Kstruct VkuDeviceDispatchTable_[m[K'} has no member named '[01m[KCreateCudaModuleNV[m[K'; did you mean '[01m[KCreateCuModuleNVX[m[K'?
 1188 |     table->[01;31m[KCreateCudaModuleNV[m[K = (PFN_vkCreateCudaModuleNV)gdpa(device, "vkCreateCudaModuleNV");
      |            [01;31m[K^~~~~~~~~~~~~~~~~~[m[K
      |            [32m[KCreateCuModuleNVX[m[K
[01m[K/nix/store/m4i01ddzjkdmr1fmidmin7by324m9l3y-vulkan-utility-libraries-1.3.270/include/vulkan/utility/vk_dispatch_table.h:1188:34:[m[K [01;31m[Kerror: [m[K'[01m[KPFN_vkCreateCudaModuleNV[m[K' was not declared in this scope; did you mean '[01m[KPFN_vkCreateCuModuleNVX[m[K'?
 1188 |     table->CreateCudaModuleNV = ([01;31m[KPFN_vkCreateCudaModuleNV[m[K)gdpa(device, "vkCreateCudaModuleNV");
      |                                  [01;31m[K^~~~~~~~~~~~~~~~~~~~~~~~[m[K
      |                                  [32m[KPFN_vkCreateCuModuleNVX[m[K
[01m[K/nix/store/m4i01ddzjkdmr1fmidmin7by324m9l3y-vulkan-utility-libraries-1.3.270/include/vulkan/utility/vk_dispatch_table.h:1189:12:[m[K [01;31m[Kerror: [m[K'[01m[KVkuDeviceDispatchTable[m[K' {aka '[01m[Kstruct VkuDeviceDispatchTable_[m[K'} has no member named '[01m[KGetCudaModuleCacheNV[m[K'
 1189 |     table->[01;31m[KGetCudaModuleCacheNV[m[K = (PFN_vkGetCudaModuleCacheNV)gdpa(device, "vkGetCudaModuleCacheNV");
      |            [01;31m[K^~~~~~~~~~~~~~~~~~~~[m[K
[01m[K/nix/store/m4i01ddzjkdmr1fmidmin7by324m9l3y-vulkan-utility-libraries-1.3.270/include/vulkan/utility/vk_dispatch_table.h:1189:36:[m[K [01;31m[Kerror: [m[K'[01m[KPFN_vkGetCudaModuleCacheNV[m[K' was not declared in this scope
 1189 |     table->GetCudaModuleCacheNV = ([01;31m[KPFN_vkGetCudaModuleCacheNV[m[K)gdpa(device, "vkGetCudaModuleCacheNV");
      |                                    [01;31m[K^~~~~~~~~~~~~~~~~~~~~~~~~~[m[K
[01m[K/nix/store/m4i01ddzjkdmr1fmidmin7by324m9l3y-vulkan-utility-libraries-1.3.270/include/vulkan/utility/vk_dispatch_table.h:1190:12:[m[K [01;31m[Kerror: [m[K'[01m[KVkuDeviceDispatchTable[m[K' {aka '[01m[Kstruct VkuDeviceDispatchTable_[m[K'} has no member named '[01m[KCreateCudaFunctionNV[m[K'; did you mean '[01m[KCreateCuFunctionNVX[m[K'?
 1190 |     table->[01;31m[KCreateCudaFunctionNV[m[K = (PFN_vkCreateCudaFunctionNV)gdpa(device, "vkCreateCudaFunctionNV");
      |            [01;31m[K^~~~~~~~~~~~~~~~~~~~[m[K
      |            [32m[KCreateCuFunctionNVX[m[K
[01m[K/nix/store/m4i01ddzjkdmr1fmidmin7by324m9l3y-vulkan-utility-libraries-1.3.270/include/vulkan/utility/vk_dispatch_table.h:1190:36:[m[K [01;31m[Kerror: [m[K'[01m[KPFN_vkCreateCudaFunctionNV[m[K' was not declared in this scope; did you mean '[01m[KPFN_vkCreateCuFunctionNVX[m[K'?
 1190 |     table->CreateCudaFunctionNV = ([01;31m[KPFN_vkCreateCudaFunctionNV[m[K)gdpa(device, "vkCreateCudaFunctionNV");
      |                                    [01;31m[K^~~~~~~~~~~~~~~~~~~~~~~~~~[m[K
      |                                    [32m[KPFN_vkCreateCuFunctionNVX[m[K
[01m[K/nix/store/m4i01ddzjkdmr1fmidmin7by324m9l3y-vulkan-utility-libraries-1.3.270/include/vulkan/utility/vk_dispatch_table.h:1191:12:[m[K [01;31m[Kerror: [m[K'[01m[KVkuDeviceDispatchTable[m[K' {aka '[01m[Kstruct VkuDeviceDispatchTable_[m[K'} has no member named '[01m[KDestroyCudaModuleNV[m[K'; did you mean '[01m[KDestroyCuModuleNVX[m[K'?
 1191 |     table->[01;31m[KDestroyCudaModuleNV[m[K = (PFN_vkDestroyCudaModuleNV)gdpa(device, "vkDestroyCudaModuleNV");
      |            [01;31m[K^~~~~~~~~~~~~~~~~~~[m[K
      |            [32m[KDestroyCuModuleNVX[m[K
[01m[K/nix/store/m4i01ddzjkdmr1fmidmin7by324m9l3y-vulkan-utility-libraries-1.3.270/include/vulkan/utility/vk_dispatch_table.h:1191:35:[m[K [01;31m[Kerror: [m[K'[01m[KPFN_vkDestroyCudaModuleNV[m[K' was not declared in this scope; did you mean '[01m[KPFN_vkDestroyCuModuleNVX[m[K'?
 1191 |     table->DestroyCudaModuleNV = ([01;31m[KPFN_vkDestroyCudaModuleNV[m[K)gdpa(device, "vkDestroyCudaModuleNV");
      |                                   [01;31m[K^~~~~~~~~~~~~~~~~~~~~~~~~[m[K
      |                                   [32m[KPFN_vkDestroyCuModuleNVX[m[K
[01m[K/nix/store/m4i01ddzjkdmr1fmidmin7by324m9l3y-vulkan-utility-libraries-1.3.270/include/vulkan/utility/vk_dispatch_table.h:1192:12:[m[K [01;31m[Kerror: [m[K'[01m[KVkuDeviceDispatchTable[m[K' {aka '[01m[Kstruct VkuDeviceDispatchTable_[m[K'} has no member named '[01m[KDestroyCudaFunctionNV[m[K'; did you mean '[01m[KDestroyCuFunctionNVX[m[K'?
 1192 |     table->[01;31m[KDestroyCudaFunctionNV[m[K = (PFN_vkDestroyCudaFunctionNV)gdpa(device, "vkDestroyCudaFunctionNV");
      |            [01;31m[K^~~~~~~~~~~~~~~~~~~~~[m[K
      |            [32m[KDestroyCuFunctionNVX[m[K
[01m[K/nix/store/m4i01ddzjkdmr1fmidmin7by324m9l3y-vulkan-utility-libraries-1.3.270/include/vulkan/utility/vk_dispatch_table.h:1192:37:[m[K [01;31m[Kerror: [m[K'[01m[KPFN_vkDestroyCudaFunctionNV[m[K' was not declared in this scope; did you mean '[01m[KPFN_vkDestroyCuFunctionNVX[m[K'?
 1192 |     table->DestroyCudaFunctionNV = ([01;31m[KPFN_vkDestroyCudaFunctionNV[m[K)gdpa(device, "vkDestroyCudaFunctionNV");
      |                                     [01;31m[K^~~~~~~~~~~~~~~~~~~~~~~~~~~[m[K
      |                                     [32m[KPFN_vkDestroyCuFunctionNVX[m[K
[01m[K/nix/store/m4i01ddzjkdmr1fmidmin7by324m9l3y-vulkan-utility-libraries-1.3.270/include/vulkan/utility/vk_dispatch_table.h:1193:12:[m[K [01;31m[Kerror: [m[K'[01m[KVkuDeviceDispatchTable[m[K' {aka '[01m[Kstruct VkuDeviceDispatchTable_[m[K'} has no member named '[01m[KCmdCudaLaunchKernelNV[m[K'; did you mean '[01m[KCmdCuLaunchKernelNVX[m[K'?
 1193 |     table->[01;31m[KCmdCudaLaunchKernelNV[m[K = (PFN_vkCmdCudaLaunchKernelNV)gdpa(device, "vkCmdCudaLaunchKernelNV");
      |            [01;31m[K^~~~~~~~~~~~~~~~~~~~~[m[K
      |            [32m[KCmdCuLaunchKernelNVX[m[K
[01m[K/nix/store/m4i01ddzjkdmr1fmidmin7by324m9l3y-vulkan-utility-libraries-1.3.270/include/vulkan/utility/vk_dispatch_table.h:1193:37:[m[K [01;31m[Kerror: [m[K'[01m[KPFN_vkCmdCudaLaunchKernelNV[m[K' was not declared in this scope; did you mean '[01m[KPFN_vkCmdCuLaunchKernelNVX[m[K'?
 1193 |     table->CmdCudaLaunchKernelNV = ([01;31m[KPFN_vkCmdCudaLaunchKernelNV[m[K)gdpa(device, "vkCmdCudaLaunchKernelNV");
      |                                     [01;31m[K^~~~~~~~~~~~~~~~~~~~~~~~~~~[m[K
      |                                     [32m[KPFN_vkCmdCuLaunchKernelNVX[m[K
* Generated  api_dump_text.h
* Generated  api_dump_html.h
[ 69%] Built target generate_api_text_h
[ 69%] Built target generate_api_html_h
make[2]: *** [layersvt/CMakeFiles/VkLayer_screenshot.dir/build.make:76: layersvt/CMakeFiles/VkLayer_screenshot.dir/screenshot.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:459: layersvt/CMakeFiles/VkLayer_screenshot.dir/all] Error 2
* Generated  api_dump_json.h
[ 69%] Built target generate_api_json_h
[ 73%] [32m[1mLinking CXX executable vkvia[0m
[ 73%] Built target vkvia
make: *** [Makefile:136: all] Error 2
```
### Additional context

Add any other context about the problem here.

### Notify maintainers

@expipiplus1

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.62, NixOS, 23.11 (Tapir), 23.11.20231119.e4ad989`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
### Priorities

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/268938
