From: "DaRacci" <DaRacci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: orca-slicer: Fails to build with config.cudaSupport enabled
Date: Mon, 24 Mar 2025 09:01:07 +0000
Message-ID: <392658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/392658
X-GitHub-Login: DaRacci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

When building with cuda support there is a CMAKE error related to the cuda toolkit.

I'm able to resolve this through an overlay with the following
```nix
orca-slicer = prev.orca-slicer.overrideAttrs (oldAttrs: {
  cmakeFlags = oldAttrs.cmakeFlags ++ [
    (lib.cmakeFeature "CUDA_TOOLKIT_ROOT_DIR" "${prev.cudaPackages.cudatoolkit}")
  ];
});
```
### Steps to reproduce

* Set `config.cudaSupport` to true
* Build orca-slicer

### Expected behaviour

Build without error

### Screenshots

_No response_

### Relevant log output
```console
Sourcing auto-add-driver-runpath-hook
Using autoAddDriverRunpath
Sourcing fix-elf-files.sh
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/hk8jy22b6fz47hyd4035grslbbnzaan8-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/7jq52w8wjqykpiycbvhy1qkfw9rfr339-0001-not-for-upstream-CMakeLists-Link-against-webkit2gtk-.patch
patching file src/CMakeLists.txt
Hunk #1 succeeded at 188 with fuzz 1 (offset 13 lines).
applying patch /nix/store/8q9al4a2gqgqpskq2nfs0mlhkr2k8307-dont-link-opencv-world-orca.patch
patching file src/libslic3r/CMakeLists.txt
applying patch /nix/store/61yr7xm4pisd47kkvs6cs6ayl7bz8fjg-no-osmesa.patch
patching file src/slic3r/CMakeLists.txt
Hunk #1 succeeded at 631 (offset 44 lines).
applying patch /nix/store/bzkrs4msvh50wwqq3jgm7s10a9a1f6wj-pr-7650-configurable-update-check.patch
patching file CMakeLists.txt
Hunk #1 succeeded at 82 (offset 12 lines).
patching file README.md
Hunk #1 succeeded at 132 with fuzz 2 (offset 12 lines).
patching file src/libslic3r/AppConfig.cpp
Hunk #1 succeeded at 408 (offset 2 lines).
patching file src/slic3r/GUI/GUI_App.cpp
Hunk #1 succeeded at 974 (offset 3 lines).
Hunk #2 succeeded at 1996 (offset 29 lines).
patching file src/slic3r/Utils/PresetUpdater.cpp
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
fixing cmake files...
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DCMAKE_INSTALL_LO>
-- The C compiler identification is GNU 14.2.1
-- The CXX compiler identification is GNU 14.2.1
...skipping...
-- Found Boost: /nix/store/fhzrv8fh4drb0dnjhfyhvza0a48wb175-boost-1.86.0-dev/lib/cmake/Boost-1.86.0/BoostConfig.cmake (found version "1.86.0") found components: iostreams system
-- find_package could not find Blosc. Using fallback blosc search...
-- Performing Test HAVE_CXX_ATOMICS64_WITHOUT_LIB
-- Performing Test HAVE_CXX_ATOMICS64_WITHOUT_LIB - Success
-- Performing Test LLVM_HAS_ATOMICS
-- Performing Test LLVM_HAS_ATOMICS - Success
-- OpenVDB libraries: /nix/store/dc222y2ph547skg84h225qj2lsrm56d0-openvdb-12.0.0/lib/libopenvdb.so
-- SPNAV library NOT found, Spacenavd not supported
-- Minilzo using bundled version...
-- qhull Version: 7.2.0 (static linking)
-- IGL NOT found, using bundled version...
-- [MCUT] version: 1.2.0
-- [MCUT] MCUT_INCLUDE_DIR=/build/source/src/mcut/include
-- [MCUT] compilation_flags=-Wall;-Wextra
-- [MCUT] preprocessor_defs=-DMCUT_WITH_COMPUTE_HELPER_THREADPOOL=1
-- [MCUT] extra_libs=Threads::Threads
-- [MCUT] create target: name=mcut type=STATIC
-- [MCUT] MCUT_LIB_PATH=$<TARGET_FILE:mcut>
-- Using header-only CGAL
-- Targeting Unix Makefiles
-- Using /nix/store/gj9lra51hwhxnhz05jqk5lh03wipamv0-gcc-wrapper-14-20241116/bin/g++ compiler.
-- Found GMP: /nix/store/0gk9vq3g3s7vc01czb11sj7kffypnhcw-gmp-with-cxx-6.3.0/lib/libgmp.so
-- Found MPFR: /nix/store/z0b56fa1y8zalkakhzrjpympkm3djb5x-mpfr-4.2.1/lib/libmpfr.so
-- Found Boost: /nix/store/fhzrv8fh4drb0dnjhfyhvza0a48wb175-boost-1.86.0-dev/lib/cmake/Boost-1.86.0/BoostConfig.cmake (found suitable version "1.86.0", minimum required is "1.66")
-- Boost include dirs: /nix/store/fhzrv8fh4drb0dnjhfyhvza0a48wb175-boost-1.86.0-dev/include
-- Boost libraries:
-- Using gcc version 4 or later. Adding -frounding-math
CMake Error at /nix/store/j3f4j0i2h5d7h3sbfnlgva8nk0cydvwq-cmake-3.31.5/share/cmake-3.31/Modules/FindCUDA.cmake:883 (message):
  Specify CUDA_TOOLKIT_ROOT_DIR
Call Stack (most recent call first):
  /nix/store/vfpb2gw8hggwacfp9jm6lcr7i434im0a-opencv-4.11.0/lib/cmake/opencv4/OpenCVConfig.cmake:86 (find_package)
  /nix/store/vfpb2gw8hggwacfp9jm6lcr7i434im0a-opencv-4.11.0/lib/cmake/opencv4/OpenCVConfig.cmake:108 (find_host_package)
  src/libslic3r/CMakeLists.txt:478 (find_package)


-- Configuring incomplete, errors occurred!
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.6-xanmod1, NixOS, 25.05 (Warbler), 25.05.20250315.c80f6a7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.1
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/racci/.config/nix/nix.conf:/nix/store/1nmjv4g3sf1jr8h2lfy36i6d0fpza1iv-stylix-kde-config/nix/store/1nmjv4g3sf1jr8h2lfy36i6d0fpza1iv-stylix-kde-config/etc/xdg/nix/nix.conf:/home/racci/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/racci/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/racci/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/racci/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/riqr33jgc60nsk8w2d0blq17y8skp0yn-lix-2.91.1/share`
 - nixpkgs: `/nix/store/alzxn3hjisc84hrlv44x6hni48crww26-source`

### Notify maintainers

@zhaofengli @ovlach @pinpox

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/392658
