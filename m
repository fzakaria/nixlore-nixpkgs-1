From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] rocmPackages_6: init at 6.0.2(?)
Date: Tue, 20 Feb 2024 16:47:03 +0000
Message-ID: <289187.c1954626158@nixpkgs.nixlore.dev>
In-Reply-To: <289187@nixpkgs.nixlore.dev>
References: <289187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289187#issuecomment-1954626158
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to get a complete run of
```
nix run github:mic92/nixpkgs-review -- rev --build-args="--max-jobs 1" HEAD
```
for this branch now.

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages marked as broken and skipped:

- rocmPackages_6.llvm.flang
- rocmPackages_6.llvm.flang.doc
- rocmPackages_6.llvm.flang.info
- rocmPackages_6.llvm.flang.man
- rocmPackages_6.llvm.libclc
- rocmPackages_6.rdc
- rocmPackages_6.rdc.doc

  7 packages failed to build:

- rocmPackages_6.migraphx
- rocmPackages_6.miopen-opencl
- rocmPackages_6.mivisionx (rocmPackages_6.mivisionx-hip)
- rocmPackages_6.mivisionx-cpu
- rocmPackages_6.mivisionx-opencl
- rocmPackages_6.rocmlir
- rocmPackages_6.rocmlir.external

  87 packages built:

- rocmPackages_6.clang-ocl
- rocmPackages_6.clr
- rocmPackages_6.clr.icd
- rocmPackages_6.composable_kernel
- rocmPackages_6.half
- rocmPackages_6.hip-common
- rocmPackages_6.hipblas
- rocmPackages_6.hipcc
- rocmPackages_6.hipcub
- rocmPackages_6.hipfft
- rocmPackages_6.hipfort
- rocmPackages_6.hipify
- rocmPackages_6.hiprand
- rocmPackages_6.hipsolver
- rocmPackages_6.hipsparse
- rocmPackages_6.hsa-amd-aqlprofile-bin
- rocmPackages_6.llvm.bintools
- rocmPackages_6.llvm.clang
- rocmPackages_6.llvm.clang-tools-extra
- rocmPackages_6.llvm.clang-tools-extra.doc
- rocmPackages_6.llvm.clang-tools-extra.info
- rocmPackages_6.llvm.clang-tools-extra.man
- rocmPackages_6.llvm.clang-unwrapped
- rocmPackages_6.llvm.clang-unwrapped.doc
- rocmPackages_6.llvm.clang-unwrapped.info
- rocmPackages_6.llvm.clang-unwrapped.man
- rocmPackages_6.llvm.compiler-rt
- rocmPackages_6.llvm.libc
- rocmPackages_6.llvm.libc.doc
- rocmPackages_6.llvm.libcxx
- rocmPackages_6.llvm.libcxx.doc
- rocmPackages_6.llvm.libcxxabi
- rocmPackages_6.llvm.libunwind
- rocmPackages_6.llvm.libunwind.doc
- rocmPackages_6.llvm.lld
- rocmPackages_6.llvm.lld.doc
- rocmPackages_6.llvm.lldb
- rocmPackages_6.llvm.lldb.doc
- rocmPackages_6.llvm.lldb.info
- rocmPackages_6.llvm.lldb.man
- rocmPackages_6.llvm.llvm
- rocmPackages_6.llvm.llvm.doc
- rocmPackages_6.llvm.llvm.info
- rocmPackages_6.llvm.llvm.man
- rocmPackages_6.llvm.mlir
- rocmPackages_6.llvm.openmp
- rocmPackages_6.llvm.openmp.doc
- rocmPackages_6.llvm.openmp.info
- rocmPackages_6.llvm.openmp.man
- rocmPackages_6.llvm.polly
- rocmPackages_6.llvm.polly.doc
- rocmPackages_6.llvm.polly.info
- rocmPackages_6.llvm.polly.man
- rocmPackages_6.llvm.pstl
- rocmPackages_6.llvm.rocmClangStdenv
- rocmPackages_6.miopen (rocmPackages_6.miopen-hip)
- rocmPackages_6.rccl
- rocmPackages_6.rocalution
- rocmPackages_6.rocblas
- rocmPackages_6.rocdbgapi
- rocmPackages_6.rocdbgapi.doc
- rocmPackages_6.rocfft
- rocmPackages_6.rocgdb
- rocmPackages_6.rocm-cmake
- rocmPackages_6.rocm-comgr
- rocmPackages_6.rocm-core
- rocmPackages_6.rocm-device-libs
- rocmPackages_6.rocm-docs-core
- rocmPackages_6.rocm-docs-core.dist
- rocmPackages_6.rocm-runtime
- rocmPackages_6.rocm-smi
- rocmPackages_6.rocm-thunk
- rocmPackages_6.rocminfo
- rocmPackages_6.rocmlir-rock
- rocmPackages_6.rocprim
- rocmPackages_6.rocprofiler
- rocmPackages_6.rocr-debug-agent
- rocmPackages_6.rocsolver
- rocmPackages_6.rocsparse
- rocmPackages_6.rocthrust
- rocmPackages_6.roctracer
- rocmPackages_6.rocwmma
- rocmPackages_6.rpp (rocmPackages_6.rpp-hip)
- rocmPackages_6.rpp-cpu
- rocmPackages_6.rpp-opencl
- rocmPackages_6.tensile
- rocmPackages_6.tensile.dist

EDIT: as far as I can tell the build for those failing packages did not even run because of `libjpeg-turbo` being broken.
