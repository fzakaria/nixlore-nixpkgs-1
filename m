From: "nviets" <nviets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] xgboost: 2.0.3 -> 2.1.1
Date: Mon, 12 Aug 2024 03:00:01 +0000
Message-ID: <334044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334044
X-GitHub-Login: nviets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Updates xgboost to 2.1.1. Release notes:
- https://github.com/dmlc/xgboost/releases/tag/v2.1.1
- https://github.com/dmlc/xgboost/releases/tag/v2.1.0

The build with cudaSupport is failing, and the NCCL support option needs an update because the package switched to sourcing from pypi.

```
nix build --expr "with import ./. { }; xgboost.override{ cudaSupport = true; }" --impure
```

```
...
-- xgboost VERSION: 2.1.1
-- Configured CUDA host compiler: /nix/store/sv0iw9ywmg44qp6i6iiizh51lnkkwx4a-gcc-wrapper-12.4.0/bin/g++
CMake Error at /nix/store/aqckch626lg0vxh41dabyzrq0jx7gdk5-cmake-3.29.6/share/cmake-3.29/Modules/CMakeDetermineCompilerId.cmake:814 (message):
  Compiling the CUDA compiler identification source file
  "CMakeCUDACompilerId.cu" failed.

  Compiler:
  /nix/store/sivx7lk3c3pirp851g8rkgaqf0khx87f-cuda-merged-12.2/bin/nvcc
...
  /nix/store/qsx2xqqm0lp6d8hi86r4y0rz5v9m62wn-binutils-2.42/bin/ld: cannot
  find -lcudadevrt: No such file or directory

  /nix/store/qsx2xqqm0lp6d8hi86r4y0rz5v9m62wn-binutils-2.42/bin/ld: cannot
  find -lcudart_static: No such file or directory


  collect2: error: ld returned 1 exit status

  # --error 0x1 --





Call Stack (most recent call first):
  /nix/store/aqckch626lg0vxh41dabyzrq0jx7gdk5-cmake-3.29.6/share/cmake-3.29/Modules/CMakeDetermineCompilerId.cmake:8 (CMAKE_DETERMINE_COMPILER_ID_BUILD)
  /nix/store/aqckch626lg0vxh41dabyzrq0jx7gdk5-cmake-3.29.6/share/cmake-3.29/Modules/CMakeDetermineCompilerId.cmake:53 (__determine_compiler_id_test)
  /nix/store/aqckch626lg0vxh41dabyzrq0jx7gdk5-cmake-3.29.6/share/cmake-3.29/Modules/CMakeDetermineCUDACompiler.cmake:131 (CMAKE_DETERMINE_COMPILER_ID)
  CMakeLists.txt:217 (enable_language)


-- Configuring incomplete, errors occurred!
```

@SomeoneSerge - The cuda build is newly failing, but nothing appears to have changed in the xgboost build instructions or nixpkgs derivation. Any tips on what I should look at in the build? Looks like cudatoolkit isn't getting picked up by the linker.

- Built on platform(s)
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin

---
GitHub: https://github.com/NixOS/nixpkgs/pull/334044
base-commit: 4e7d996aa858660e3261b4834ab00415cfe9b0fe
