From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages.llvm.libcxx: fix build by disabling test
Date: Wed, 22 Jan 2025 22:06:27 +0000
Message-ID: <375850.c2608369022@nixpkgs.nixlore.dev>
In-Reply-To: <375850@nixpkgs.nixlore.dev>
References: <375850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375850#issuecomment-2608369022
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 375850`

---
### `x86_64-linux`

  :fast_forward: 13 packages marked as broken and skipped:

- python312Packages.vllm
- python312Packages.vllm.dist
- rocmPackages.llvm.flang
- rocmPackages.llvm.flang.doc
- rocmPackages.llvm.flang.info
- rocmPackages.llvm.flang.man
- rocmPackages.llvm.libclc
- rocmPackages.migraphx
- rocmPackages.mivisionx
- rocmPackages.mivisionx-cpu
- rocmPackages.mivisionx-hip
- rocmPackages.rdc
- rocmPackages.rdc.doc

  :x: 12 packages failed to build:

- ollama-rocm
- rocmPackages.hipblas
- rocmPackages.hipsolver
- rocmPackages.miopen
- rocmPackages.rocalution
- rocmPackages.rocblas
- rocmPackages.rocmlir
- rocmPackages.rocmlir-rock
- rocmPackages.rocmlir.external
- rocmPackages.rocprofiler
- rocmPackages.rocsolver
- zluda

  :white_check_mark: 63 packages built:

- blender-hip
- btop-rocm
- rocmPackages.clang-ocl
- rocmPackages.clr
- rocmPackages.clr.icd
- rocmPackages.composable_kernel
- rocmPackages.half
- rocmPackages.hip-common
- rocmPackages.hipcc
- rocmPackages.hipcub
- rocmPackages.hipfft
- rocmPackages.hipfort
- rocmPackages.hipify
- rocmPackages.hiprand
- rocmPackages.hipsparse
- rocmPackages.hsa-amd-aqlprofile-bin
- rocmPackages.llvm.clang
- rocmPackages.llvm.clang-tools-extra
- rocmPackages.llvm.clang-tools-extra.doc
- rocmPackages.llvm.clang-tools-extra.info
- rocmPackages.llvm.clang-tools-extra.man
- rocmPackages.llvm.libcxx
- rocmPackages.llvm.libcxx.doc
- rocmPackages.llvm.lldb
- rocmPackages.llvm.lldb.doc
- rocmPackages.llvm.lldb.info
- rocmPackages.llvm.lldb.man
- rocmPackages.llvm.mlir
- rocmPackages.llvm.openmp
- rocmPackages.llvm.openmp.doc
- rocmPackages.llvm.openmp.info
- rocmPackages.llvm.openmp.man
- rocmPackages.llvm.polly
- rocmPackages.llvm.polly.doc
- rocmPackages.llvm.polly.info
- rocmPackages.llvm.polly.man
- rocmPackages.llvm.pstl
- rocmPackages.llvm.rocmClangStdenv
- rocmPackages.rccl
- rocmPackages.rocdbgapi
- rocmPackages.rocdbgapi.doc
- rocmPackages.rocfft
- rocmPackages.rocgdb
- rocmPackages.rocm-cmake
- rocmPackages.rocm-comgr
- rocmPackages.rocm-core
- rocmPackages.rocm-device-libs
- rocmPackages.rocm-runtime
- rocmPackages.rocm-smi
- rocmPackages.rocm-thunk
- rocmPackages.rocminfo
- rocmPackages.rocprim
- rocmPackages.rocr-debug-agent
- rocmPackages.rocrand
- rocmPackages.rocsparse
- rocmPackages.rocthrust
- rocmPackages.roctracer
- rocmPackages.rocwmma
- rocmPackages.rpp (rocmPackages.rpp-hip)
- rocmPackages.rpp-cpu
- rocmPackages.rpp-opencl
- rocmPackages.tensile
- rocmPackages.tensile.dist

The key thing that still seems to be failing to build now is `rocblas`.

`ollama-rocm`, `hipblas`, `hipsolver`, `rocalution`,`rocsolver` were fine before this issue came up, but are downstream from `rocblas`.

The others were already broken, and should maybe be marked as such, or not, since 6.3 seems to be coming up anyways.

I have attached the build log for `rocblas` here: [rocmPackages.rocblas-x86_64-linux.log](https://github.com/user-attachments/files/18512134/rocmPackages.rocblas-x86_64-linux.log).

I'm still not sure yet if skipping that test is the right fix. Adding a mechanism to bypass the warning would be another possibility.
