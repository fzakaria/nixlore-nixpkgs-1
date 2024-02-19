From: "nonetrix" <nonetrix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: Real-ESRGAN-ncnn-vulkan
Date: Mon, 19 Feb 2024 06:49:42 +0000
Message-ID: <289910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289910
X-GitHub-Login: nonetrix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build Real-ESRGAN-ncnn-vulkan-0.2.0
2. See error

### Build log
```
nix { "action": "setPhase", "phase": "unpackPhase" }
Running phase: unpackPhase
unpacking source archive /nix/store/qghd7p96y55wqvym8nq4fb56pwrhis4w-source
source root is source/src
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: patchPhase
applying patch /nix/store/7mxx0p4lkw3h4kg5470da3nzma93h7zs-cmakelists.patch
patching file CMakeLists.txt
applying patch /nix/store/ac63jyzkan3ivar36i7v4jhr70pqx724-models_path.patch
patching file main.cpp
substituteStream(): WARNING: '--replace' is deprecated, use --replace-{fail,warn,quiet}. (file 'main.cpp')
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: configurePhase
fixing cmake files...
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/n>
CMake Warning (dev) at CMakeLists.txt:17 (project):
  cmake_minimum_required() should be called prior to this top-level project()
  call.  Please see the cmake-commands(7) manual for usage documentation of
  both commands.
This warning is for project developers.  Use -Wno-dev to suppress it.

-- The C compiler identification is GNU 13.2.0
-- The CXX compiler identification is GNU 13.2.0
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/4cjqvbp1jbkps185wl8qnbjpf8bdy8j9-gcc-wrapper-13.2.0/bin/gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/4cjqvbp1jbkps185wl8qnbjpf8bdy8j9-gcc-wrapper-13.2.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Success
-- Found Threads: TRUE
-- Found OpenMP_C: -fopenmp (found version "4.5")
-- Found OpenMP_CXX: -fopenmp (found version "4.5")
-- Found OpenMP: TRUE (found version "4.5")
-- Found Vulkan: /nix/store/ji07cn67ysm5b2i1fxmd6crgs7iks6qa-vulkan-loader-1.3.275.0/lib/libvulkan.so (found version "1.3.275") found components: glslangValidator missing components: glslc
-- Found glslangValidator: /nix/store/c9h11l07ldmkdss7jkd6r11sf49kn72w-glslang-14.0.0/bin/glslangValidator
-- Using glslang install located at /nix/store/c9h11l07ldmkdss7jkd6r11sf49kn72w-glslang-14.0.0/lib/cmake
CMake Warning at /nix/store/c9h11l07ldmkdss7jkd6r11sf49kn72w-glslang-14.0.0/lib/cmake/OSDependentTargets.cmake:2 (message):
  Using `OSDependentTargets.cmake` is deprecated: use `find_package(glslang)`
  to find glslang CMake targets.
Call Stack (most recent call first):
  CMakeLists.txt:112 (include)


CMake Error at CMakeLists.txt:113 (include):
  include could not find requested file:

    /nix/store/c9h11l07ldmkdss7jkd6r11sf49kn72w-glslang-14.0.0/lib/cmake/OGLCompilerTargets.cmake


CMake Warning at /nix/store/c9h11l07ldmkdss7jkd6r11sf49kn72w-glslang-14.0.0/lib/cmake/glslangTargets.cmake:2 (message):
  Using `glslangTargets.cmake` is deprecated: use `find_package(glslang)` to
  find glslang CMake targets.
Call Stack (most recent call first):
  CMakeLists.txt:118 (include)


CMake Warning at /nix/store/c9h11l07ldmkdss7jkd6r11sf49kn72w-glslang-14.0.0/lib/cmake/SPIRVTargets.cmake:2 (message):
  Using `SPIRVTargets.cmake` is deprecated: use `find_package(glslang)` to
  find glslang CMake targets.
Call Stack (most recent call first):
  CMakeLists.txt:119 (include)


-- Found OpenMP_C: -fopenmp (found version "4.5")
-- Found OpenMP_CXX: -fopenmp (found version "4.5")
-- Found WebP: /nix/store/76d3zi6hl8zrim5k4936g1xa651fh9rr-libwebp-1.3.2/include
-- Configuring incomplete, errors occurred!
```
### Additional context

None I can think of

### Notify maintainers

@tilcreator @GetPsyched @bjornfor @emilytrau @h7x4

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.7.4, NixOS, 24.05 (Uakari), 24.05.20240215.a4d4fe8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/289910
