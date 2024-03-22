From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/33]_rocmPackages.*_5.7.1=E2=86=92_6.0.2?=
Date: Fri, 22 Mar 2024 12:29:25 +0000
Message-ID: <287846.c2014975237@nixpkgs.nixlore.dev>
In-Reply-To: <287846@nixpkgs.nixlore.dev>
References: <287846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287846#issuecomment-2014975237
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Technically some reviews happened that left comments and not approvals.
I think I addressed those comments reasonably, but I don't know if I should still wait for those reviewers approve or leave further comments.

@ulrikstrid, if you say those reviewers left their comments and we don't have to go through the motions of waiting for their approval I'm fine with you merging this now. I would give them some more time, because I don't have that confidence, but I get that there is also a cost to dragging things out unnecessarily.

---

These are the results of my run (of just the commit, not merging the PR into master).

The build of rocprofiler for both 5.7 and 6.0 seems a bit flaky. With ´nixpkgs-review´ it fails quite often for me.

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  15 packages marked as broken and skipped:

- rocmPackages.llvm.flang
- rocmPackages.llvm.flang.doc
- rocmPackages.llvm.flang.info
- rocmPackages.llvm.flang.man
- rocmPackages.llvm.libclc
- rocmPackages.migraphx
- rocmPackages.rdc
- rocmPackages.rdc.doc
- rocmPackages_5.llvm.flang
- rocmPackages_5.llvm.flang.doc
- rocmPackages_5.llvm.flang.info
- rocmPackages_5.llvm.flang.man
- rocmPackages_5.llvm.libclc
- rocmPackages_5.rdc
- rocmPackages_5.rdc.doc

  1 package failed to build:

- rocmPackages_5.rocprofiler

  182 packages built:

- blender-hip
- rocmPackages.clang-ocl
- rocmPackages.clr
- rocmPackages.clr.icd
- rocmPackages.composable_kernel
- rocmPackages.half
- rocmPackages.hip-common
- rocmPackages.hipblas
- rocmPackages.hipcc
- rocmPackages.hipcub
- rocmPackages.hipfft
- rocmPackages.hipfort
- rocmPackages.hipify
- rocmPackages.hiprand
- rocmPackages.hipsolver
- rocmPackages.hipsparse
- rocmPackages.hsa-amd-aqlprofile-bin
- rocmPackages.llvm.bintools
- rocmPackages.llvm.clang
- rocmPackages.llvm.clang-tools-extra
- rocmPackages.llvm.clang-tools-extra.doc
- rocmPackages.llvm.clang-tools-extra.info
- rocmPackages.llvm.clang-tools-extra.man
- rocmPackages.llvm.clang-unwrapped
- rocmPackages.llvm.clang-unwrapped.doc
- rocmPackages.llvm.clang-unwrapped.info
- rocmPackages.llvm.clang-unwrapped.man
- rocmPackages.llvm.compiler-rt
- rocmPackages.llvm.libc
- rocmPackages.llvm.libc.doc
- rocmPackages.llvm.libcxx
- rocmPackages.llvm.libcxx.doc
- rocmPackages.llvm.libcxxabi
- rocmPackages.llvm.libunwind
- rocmPackages.llvm.libunwind.doc
- rocmPackages.llvm.lld
- rocmPackages.llvm.lld.doc
- rocmPackages.llvm.lldb
- rocmPackages.llvm.lldb.doc
- rocmPackages.llvm.lldb.info
- rocmPackages.llvm.lldb.man
- rocmPackages.llvm.llvm
- rocmPackages.llvm.llvm.doc
- rocmPackages.llvm.llvm.info
- rocmPackages.llvm.llvm.man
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
- rocmPackages.miopen
- rocmPackages.rccl
- rocmPackages.rocalution
- rocmPackages.rocblas
- rocmPackages.rocdbgapi
- rocmPackages.rocdbgapi.doc
- rocmPackages.rocfft
- rocmPackages.rocgdb
- rocmPackages.rocm-cmake
- rocmPackages.rocm-comgr
- rocmPackages.rocm-core
- rocmPackages.rocm-device-libs
- rocmPackages.rocm-docs-core
- rocmPackages.rocm-docs-core.dist
- rocmPackages.rocm-runtime
- rocmPackages.rocm-smi
- rocmPackages.rocm-thunk
- rocmPackages.rocminfo
- rocmPackages.rocmlir
- rocmPackages.rocmlir-rock
- rocmPackages.rocmlir.external
- rocmPackages.rocprim
- rocmPackages.rocprofiler
- rocmPackages.rocr-debug-agent
- rocmPackages.rocsolver
- rocmPackages.rocsparse
- rocmPackages.rocthrust
- rocmPackages.roctracer
- rocmPackages.rocwmma
- rocmPackages.rpp (rocmPackages.rpp-hip)
- rocmPackages.rpp-cpu
- rocmPackages.rpp-opencl
- rocmPackages.tensile
- rocmPackages.tensile.dist
- rocmPackages_5.clang-ocl
- rocmPackages_5.clr
- rocmPackages_5.clr.icd
- rocmPackages_5.composable_kernel
- rocmPackages_5.half
- rocmPackages_5.hip-common
- rocmPackages_5.hipblas
- rocmPackages_5.hipcc
- rocmPackages_5.hipcub
- rocmPackages_5.hipfft
- rocmPackages_5.hipfort
- rocmPackages_5.hipify
- rocmPackages_5.hiprand
- rocmPackages_5.hipsolver
- rocmPackages_5.hipsparse
- rocmPackages_5.hsa-amd-aqlprofile-bin
- rocmPackages_5.llvm.bintools
- rocmPackages_5.llvm.clang
- rocmPackages_5.llvm.clang-tools-extra
- rocmPackages_5.llvm.clang-tools-extra.doc
- rocmPackages_5.llvm.clang-tools-extra.info
- rocmPackages_5.llvm.clang-tools-extra.man
- rocmPackages_5.llvm.clang-unwrapped
- rocmPackages_5.llvm.clang-unwrapped.doc
- rocmPackages_5.llvm.clang-unwrapped.info
- rocmPackages_5.llvm.clang-unwrapped.man
- rocmPackages_5.llvm.compiler-rt
- rocmPackages_5.llvm.libc
- rocmPackages_5.llvm.libc.doc
- rocmPackages_5.llvm.libcxx
- rocmPackages_5.llvm.libcxx.doc
- rocmPackages_5.llvm.libcxxabi
- rocmPackages_5.llvm.libunwind
- rocmPackages_5.llvm.libunwind.doc
- rocmPackages_5.llvm.lld
- rocmPackages_5.llvm.lld.doc
- rocmPackages_5.llvm.lldb
- rocmPackages_5.llvm.lldb.doc
- rocmPackages_5.llvm.lldb.info
- rocmPackages_5.llvm.lldb.man
- rocmPackages_5.llvm.llvm
- rocmPackages_5.llvm.llvm.doc
- rocmPackages_5.llvm.llvm.info
- rocmPackages_5.llvm.llvm.man
- rocmPackages_5.llvm.mlir
- rocmPackages_5.llvm.openmp
- rocmPackages_5.llvm.openmp.doc
- rocmPackages_5.llvm.openmp.info
- rocmPackages_5.llvm.openmp.man
- rocmPackages_5.llvm.polly
- rocmPackages_5.llvm.polly.doc
- rocmPackages_5.llvm.polly.info
- rocmPackages_5.llvm.polly.man
- rocmPackages_5.llvm.pstl
- rocmPackages_5.llvm.rocmClangStdenv
- rocmPackages_5.migraphx
- rocmPackages_5.miopen (rocmPackages_5.miopen-hip)
- rocmPackages_5.miopen-opencl
- rocmPackages_5.miopengemm
- rocmPackages_5.miopengemm.doc
- rocmPackages_5.rccl
- rocmPackages_5.rocalution
- rocmPackages_5.rocblas
- rocmPackages_5.rocdbgapi
- rocmPackages_5.rocdbgapi.doc
- rocmPackages_5.rocfft
- rocmPackages_5.rocgdb
- rocmPackages_5.rocm-cmake
- rocmPackages_5.rocm-comgr
- rocmPackages_5.rocm-core
- rocmPackages_5.rocm-device-libs
- rocmPackages_5.rocm-docs-core
- rocmPackages_5.rocm-docs-core.dist
- rocmPackages_5.rocm-runtime
- rocmPackages_5.rocm-smi
- rocmPackages_5.rocm-thunk
- rocmPackages_5.rocminfo
- rocmPackages_5.rocmlir
- rocmPackages_5.rocmlir-rock
- rocmPackages_5.rocmlir.external
- rocmPackages_5.rocprim
- rocmPackages_5.rocr-debug-agent
- rocmPackages_5.rocsolver
- rocmPackages_5.rocsparse
- rocmPackages_5.rocthrust
- rocmPackages_5.roctracer
- rocmPackages_5.rocwmma
- rocmPackages_5.rpp (rocmPackages_5.rpp-hip)
- rocmPackages_5.rpp-cpu
- rocmPackages_5.rpp-opencl
- rocmPackages_5.tensile
- rocmPackages_5.tensile.dist
