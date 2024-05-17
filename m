From: "nicolas-goudry" <nicolas-goudry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `realesrgan-ncnn-vulkan` fails to build on unstable with version 0.2.0
Date: Fri, 17 May 2024 18:08:30 +0000
Message-ID: <312498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312498
X-GitHub-Login: nicolas-goudry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The `realesrgan-ncnn-vulkan` package fails to build on `nixos-unstable` at its `0.2.0` version. It builds and works fine on `nixos-23.11` at its `0.1.3.2` version.

```
this derivation will be built:
  /nix/store/j63gs2h97jnllllf2m828scj1b962r1l-Real-ESRGAN-ncnn-vulkan-0.2.0.drv
building '/nix/store/j63gs2h97jnllllf2m828scj1b962r1l-Real-ESRGAN-ncnn-vulkan-0.2.0.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/qghd7p96y55wqvym8nq4fb56pwrhis4w-source
source root is source/src
Running phase: patchPhase
applying patch /nix/store/2qylwgdzaf1mx05qg94s6fcji87s2xlx-cmakelists.patch
patching file CMakeLists.txt
applying patch /nix/store/ac63jyzkan3ivar36i7v4jhr70pqx724-models_path.patch
patching file main.cpp
substituteStream(): WARNING: '--replace' is deprecated, use --replace-{fail,warn,quiet}. (file 'main.cpp')
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
fixing cmake files...
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/rs7wy37rh4vnqf8cb65xgl69ag65sgqg-Real-ESRGAN-ncnn-vulkan-0.2.0/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/rs7wy37rh4vnqf8cb65xgl69ag65sgqg-Real-ESRGAN-ncnn-vulkan-0.2.0/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/rs7wy37rh4vnqf8cb65xgl69ag65sgqg-Real-ESRGAN-ncnn-vulkan-0.2.0/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/rs7wy37rh4vnqf8cb65xgl69ag65sgqg-Real-ESRGAN-ncnn-vulkan-0.2.0/share/doc/realesrgan-ncnn-vulkan -DCMAKE_INSTALL_INFODIR=/nix/store/rs7wy37rh4vnqf8cb65xgl69ag65sgqg-Real-ESRGAN-ncnn-vulkan-0.2.0/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/rs7wy37rh4vnqf8cb65xgl69ag65sgqg-Real-ESRGAN-ncnn-vulkan-0.2.0/share/man -DCMAKE_INSTALL_OLDINCLUDEDIR=/nix/store/rs7wy37rh4vnqf8cb65xgl69ag65sgqg-Real-ESRGAN-ncnn-vulkan-0.2.0/include -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/rs7wy37rh4vnqf8cb65xgl69ag65sgqg-Real-ESRGAN-ncnn-vulkan-0.2.0/include -DCMAKE_INSTALL_SBINDIR=/nix/store/rs7wy37rh4vnqf8cb65xgl69ag65sgqg-Real-ESRGAN-ncnn-vulkan-0.2.0/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/rs7wy37rh4vnqf8cb65xgl69ag65sgqg-Real-ESRGAN-ncnn-vulkan-0.2.0/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/rs7wy37rh4vnqf8cb65xgl69ag65sgqg-Real-ESRGAN-ncnn-vulkan-0.2.0/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_OSX_SYSROOT= -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/ac1hb5dc2z4biwgy8mjrhlifffkkrvdq-gcc-wrapper-13.2.0/bin/strip -DCMAKE_RANLIB=/nix/store/ac1hb5dc2z4biwgy8mjrhlifffkkrvdq-gcc-wrapper-13.2.0/bin/ranlib -DCMAKE_AR=/nix/store/ac1hb5dc2z4biwgy8mjrhlifffkkrvdq-gcc-wrapper-13.2.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/rs7wy37rh4vnqf8cb65xgl69ag65sgqg-Real-ESRGAN-ncnn-vulkan-0.2.0 -DUSE_SYSTEM_NCNN=1 -DUSE_SYSTEM_WEBP=1 -DGLSLANG_TARGET_DIR=/nix/store/4pjs77djxxm34yd27pfsyaps3i6pq2cb-glslang-14.1.0/lib/cmake 
CMake Warning (dev) at CMakeLists.txt:17 (project):
  cmake_minimum_required() should be called prior to this top-level project()
  call.  Please see the cmake-commands(7) manual for usage documentation of
  both commands.
This warning is for project developers.  Use -Wno-dev to suppress it.

-- The C compiler identification is GNU 13.2.0
-- The CXX compiler identification is GNU 13.2.0
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/ac1hb5dc2z4biwgy8mjrhlifffkkrvdq-gcc-wrapper-13.2.0/bin/gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/ac1hb5dc2z4biwgy8mjrhlifffkkrvdq-gcc-wrapper-13.2.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Success
-- Found Threads: TRUE  
-- Found OpenMP_C: -fopenmp (found version "4.5") 
-- Found OpenMP_CXX: -fopenmp (found version "4.5") 
-- Found OpenMP: TRUE (found version "4.5")  
-- Found Vulkan: /nix/store/3biyl1c3s7cqmdsjcx395vrybi1ha4kp-vulkan-loader-1.3.280.0/lib/libvulkan.so (found version "1.3.280") found components: glslangValidator missing components: glslc
-- Found glslangValidator: /nix/store/4pjs77djxxm34yd27pfsyaps3i6pq2cb-glslang-14.1.0/bin/glslangValidator
-- Using glslang install located at /nix/store/4pjs77djxxm34yd27pfsyaps3i6pq2cb-glslang-14.1.0/lib/cmake
CMake Error at CMakeLists.txt:111 (include):
  include could not find requested file:

    /nix/store/4pjs77djxxm34yd27pfsyaps3i6pq2cb-glslang-14.1.0/lib/cmake/OSDependentTargets.cmake


CMake Error at CMakeLists.txt:116 (include):
  include could not find requested file:

    /nix/store/4pjs77djxxm34yd27pfsyaps3i6pq2cb-glslang-14.1.0/lib/cmake/glslangTargets.cmake


CMake Error at CMakeLists.txt:117 (include):
  include could not find requested file:

    /nix/store/4pjs77djxxm34yd27pfsyaps3i6pq2cb-glslang-14.1.0/lib/cmake/SPIRVTargets.cmake


CMake Warning at CMakeLists.txt:120 (message):
  glslang or SPIRV target not found! USE_SYSTEM_NCNN will be turned off.


CMake Error at CMakeLists.txt:137 (message):
  The submodules were not downloaded! Please update submodules with "git
  submodule update --init --recursive" and try again.
```

### Steps To Reproduce

Steps to reproduce the behavior:

```
nix-shell -p realesrgan-ncnn-vulkan
```

### Expected behavior

The package succeeds to build

### Screenshots

N/A

### Additional context

N/A

### Notify maintainers

@TilCreator @iynaix

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.26, NixOS, 24.05 (Uakari), 24.05.20240412.cfd6b5f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/yy5l09gfsagkv8rswblknmsjc2gyr20d-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/312498
