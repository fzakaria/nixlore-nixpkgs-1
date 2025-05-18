From: "BBArikL" <BBArikL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: DXVK-NVAPI: Symbol not declated in scope
Date: Sun, 18 May 2025 18:48:29 +0000
Message-ID: <408466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/408466
X-GitHub-Login: BBArikL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

DXVK-NVAPI fails to build because it cannot find a specific symbol that has been added since at least version 0.7. I am not sure if it is a Nixpkg bug (#144126), an other package that use dxvk-nvapi or a specific bug to the package itself. See the logs below:

### Steps to reproduce

Not exactly sure since dxvk is not yet in the repo (see #365370). I could not find the package that uses dxvk-nvapi.

### Expected behaviour

dxvk-nvapi should build.

### Screenshots

_No response_

### Relevant log output
```console
structuredAttrs is enabled
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/v1sqyiinycrrac29rrhagw464yj1pxi8-dxvk-nvapi.git-e870088
source root is dxvk-nvapi.git-e870088
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
mesonConfigurePhase flags: --prefix=/nix/store/xqf4l8cgg43v7avvj1hbgh8nvmm65n9d-dxvk-nvapi-i686-w64-mingw32-v0.9.0 --libdir=/nix/store/xqf4l8cgg43v7avvj1hbgh8nvmm65n9d-dxvk-nvapi-i686-w64-mingw32-v0.9.0/lib --libexecdir=/nix/store/xqf4>
The Meson build system
Version: 1.7.2
Source dir: /build/dxvk-nvapi.git-e870088
Build dir: /build/dxvk-nvapi.git-e870088/build
Build type: cross build
Project name: dxvk-nvapi
Project version: v0.9.0
C++ compiler for the host machine: i686-w64-mingw32-g++ (gcc 14.2.1 "i686-w64-mingw32-g++ (GCC) 14.2.1 20250322")
C++ linker for the host machine: i686-w64-mingw32-g++ ld.bfd 2.44
Compiler for language cpp for the build machine not found.
Build machine cpu family: x86_64
Build machine cpu: x86_64
Host machine cpu family: x86
Host machine cpu: i686
Target machine cpu family: x86
Target machine cpu: i686
Compiler for C++ supports arguments -DNOMINMAX: YES 
Compiler for C++ supports arguments -DWIN32_LEAN_AND_MEAN: YES 
Compiler for C++ supports arguments -Wno-unused-parameter: YES 
Compiler for C++ supports link arguments -static: YES 
Compiler for C++ supports link arguments -static-libgcc: YES 
Compiler for C++ supports link arguments -static-libstdc++: YES 
Compiler for C++ supports link arguments -Wl,--file-alignment=4096: YES 
Library dxgi found: YES
Library d3d11 found: YES
Library version found: YES
Configuring config.h using configuration
Build targets in project: 2

dxvk-nvapi v0.9.0

  User defined options
    Cross files  : /nix/store/4rcjj2d7zdj3k7bxgm1gpszl2fa62g5h-cross-file.conf
    auto_features: enabled
    bindir       : /nix/store/xqf4l8cgg43v7avvj1hbgh8nvmm65n9d-dxvk-nvapi-i686-w64-mingw32-v0.9.0/bin
    buildtype    : release
    includedir   : /nix/store/xqf4l8cgg43v7avvj1hbgh8nvmm65n9d-dxvk-nvapi-i686-w64-mingw32-v0.9.0/include
    infodir      : /nix/store/xqf4l8cgg43v7avvj1hbgh8nvmm65n9d-dxvk-nvapi-i686-w64-mingw32-v0.9.0/share/info
    libdir       : /nix/store/xqf4l8cgg43v7avvj1hbgh8nvmm65n9d-dxvk-nvapi-i686-w64-mingw32-v0.9.0/lib
    libexecdir   : /nix/store/xqf4l8cgg43v7avvj1hbgh8nvmm65n9d-dxvk-nvapi-i686-w64-mingw32-v0.9.0/libexec
    localedir    : /nix/store/xqf4l8cgg43v7avvj1hbgh8nvmm65n9d-dxvk-nvapi-i686-w64-mingw32-v0.9.0/share/locale
    mandir       : /nix/store/xqf4l8cgg43v7avvj1hbgh8nvmm65n9d-dxvk-nvapi-i686-w64-mingw32-v0.9.0/share/man
    prefix       : /nix/store/xqf4l8cgg43v7avvj1hbgh8nvmm65n9d-dxvk-nvapi-i686-w64-mingw32-v0.9.0
    sbindir      : /nix/store/xqf4l8cgg43v7avvj1hbgh8nvmm65n9d-dxvk-nvapi-i686-w64-mingw32-v0.9.0/sbin
    wrap_mode    : nodownload

Found ninja-1.12.1 at /nix/store/93p8lzm2pajznwjanciiq3zggqndykyy-ninja-1.12.1/bin/ninja
mesonConfigurePhase: enabled\ parallel\ building
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j12
[1/33] Generating version.h with a custom command
[2/33] Compiling C++ object src/nvapi.dll.p/shared_resource_factory.cpp.obj
[3/33] Compiling C++ object src/nvapi.dll.p/nvapi_low_latency_frame_id_generator.cpp.obj
[4/33] Compiling C++ object src/nvapi.dll.p/nvapi_nvapi_resource_factory.cpp.obj
[5/33] Compiling C++ object src/nvapi.dll.p/shared_vk.cpp.obj
[6/33] Compiling C++ object src/nvapi.dll.p/nvapi_nvapi_vulkan_low_latency_device.cpp.obj
[7/33] Compiling C++ object src/nvapi.dll.p/nvapi_nvapi_output.cpp.obj
[8/33] Compiling C++ object src/nvapi.dll.p/nvapi_nvml.cpp.obj
[9/33] Compiling C++ object src/nvapi.dll.p/util_util_env.cpp.obj
[10/33] Compiling C++ object src/nvapi.dll.p/nvapi_nvapi_d3d_low_latency_device.cpp.obj
[11/33] Compiling C++ object src/nvapi.dll.p/util_util_log.cpp.obj
[12/33] Compiling C++ object src/nvapi.dll.p/nvapi_nvapi_d3d12_graphics_command_list.cpp.obj
[13/33] Compiling C++ object src/nvapi.dll.p/nvapi_nvapi_adapter_registry.cpp.obj
[14/33] Compiling C++ object src/nvapi.dll.p/nvapi_nvapi_adapter.cpp.obj
FAILED: src/nvapi.dll.p/nvapi_nvapi_adapter.cpp.obj 
i686-w64-mingw32-g++ -Isrc/nvapi.dll.p -Isrc -I../src -I../external/nvapi -I/nix/store/3mhgg1jrbg2gj55ymy6l5bx6nqvz2i6y-vulkan-headers-i686-w64-mingw32-1.4.313.0/include -I. -fdiagnostics-color=always -D_GLIBCXX_ASSERTIONS=1 -D_FILE_OF>
../src/nvapi/nvapi_adapter.cpp: In member function 'bool dxvk::NvapiAdapter::Initialize(uint32_t, std::vector<dxvk::NvapiOutput*>&)':
../src/nvapi/nvapi_adapter.cpp:76:52: error: 'VK_STRUCTURE_TYPE_PHYSICAL_DEVICE_CUDA_KERNEL_LAUNCH_PROPERTIES_NV' was not declared in this scope; did you mean 'VK_STRUCTURE_TYPE_PHYSICAL_DEVICE_SHADER_SM_BUILTINS_PROPERTIES_NV'?
   76 |             m_vkCudaKernelLaunchProperties.sType = VK_STRUCTURE_TYPE_PHYSICAL_DEVICE_CUDA_KERNEL_LAUNCH_PROPERTIES_NV;
      |                                                    ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
      |                                                    VK_STRUCTURE_TYPE_PHYSICAL_DEVICE_SHADER_SM_BUILTINS_PROPERTIES_NV
[15/33] Compiling C++ object src/nvapi.dll.p/nvapi_nvapi_d3d12_command_queue.cpp.obj
[16/33] Compiling C++ object src/nvapi.dll.p/nvapi_globals.cpp.obj
[17/33] Compiling C++ object src/nvapi.dll.p/nvapi_nvapi_d3d11_device.cpp.obj
[18/33] Compiling C++ object src/nvapi.dll.p/nvapi_nvapi_d3d12_device.cpp.obj
[19/33] Compiling C++ object src/nvapi.dll.p/util_util_string.cpp.obj
[20/33] Compiling C++ object src/nvapi.dll.p/nvapi_d3d11.cpp.obj
[21/33] Compiling C++ object src/nvapi.dll.p/nvapi.cpp.obj
[22/33] Compiling C++ object src/nvapi.dll.p/nvapi_d3d.cpp.obj
[23/33] Compiling C++ object src/nvapi.dll.p/util_util_drs.cpp.obj
[24/33] Compiling C++ object src/nvapi.dll.p/nvapi_disp.cpp.obj
[25/33] Compiling C++ object src/nvapi.dll.p/nvapi_d3d12.cpp.obj
ninja: build stopped: subcommand failed.
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.25, NixOS, 25.05 (Warbler), 25.05.20250501.f02fddb`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"home-manager-24.11.tar.gz, nixos, nixpkgs"`
 - nixpkgs: `/nix/store/zggank8h7rfa8p2rrnwymjcpj3k4ds5l-source`

### Notify maintainers

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/408466
