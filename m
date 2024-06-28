From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] rocmPackages: use compressed device binaries to save space
Date: Fri, 28 Jun 2024 10:24:17 +0000
Message-ID: <305920.c2196586947@nixpkgs.nixlore.dev>
In-Reply-To: <305920@nixpkgs.nixlore.dev>
References: <305920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305920#issuecomment-2196586947
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right now the review run seems to be tripping over the `fakeHash` for `rocm-smi`:

Result of `nixpkgs-review pr 305920` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  129 packages marked as broken and skipped:

- blender-hip
- ollama-rocm
- rocmPackages.clang-ocl
- rocmPackages.clr
- rocmPackages.clr.icd
- rocmPackages.composable_kernel
- rocmPackages.half
- rocmPackages.hipblas
- rocmPackages.hipcub
- rocmPackages.hipfft
- rocmPackages.hipfort
- rocmPackages.hipify
- rocmPackages.hiprand
- rocmPackages.hipsolver
- rocmPackages.hipsparse
- rocmPackages.hsa-amd-aqlprofile-bin
- rocmPackages.llvm.flang
- rocmPackages.llvm.flang.doc
- rocmPackages.llvm.flang.info
- rocmPackages.llvm.flang.man
- rocmPackages.llvm.libclc
- rocmPackages.llvm.mlir
- rocmPackages.llvm.openmp
- rocmPackages.llvm.openmp.doc
- rocmPackages.llvm.openmp.info
- rocmPackages.llvm.openmp.man
- rocmPackages.migraphx
- rocmPackages.miopen
- rocmPackages.miopen-hip
- rocmPackages.mivisionx
- rocmPackages.mivisionx-cpu
- rocmPackages.mivisionx-hip
- rocmPackages.rccl
- rocmPackages.rdc
- rocmPackages.rdc.doc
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
- rocmPackages.rocm-runtime
- rocmPackages.rocminfo
- rocmPackages.rocmlir
- rocmPackages.rocmlir-rock
- rocmPackages.rocmlir.external
- rocmPackages.rocprim
- rocmPackages.rocprofiler
- rocmPackages.rocr-debug-agent
- rocmPackages.rocrand
- rocmPackages.rocsolver
- rocmPackages.rocsparse
- rocmPackages.rocthrust
- rocmPackages.roctracer
- rocmPackages.rocwmma
- rocmPackages.rpp
- rocmPackages.rpp-cpu
- rocmPackages.rpp-hip
- rocmPackages.rpp-opencl
- rocmPackages.tensile
- rocmPackages.tensile.dist
- rocmPackages_6.clang-ocl
- rocmPackages_6.clr
- rocmPackages_6.clr.icd
- rocmPackages_6.composable_kernel
- rocmPackages_6.half
- rocmPackages_6.hipblas
- rocmPackages_6.hipcub
- rocmPackages_6.hipfft
- rocmPackages_6.hipfort
- rocmPackages_6.hipify
- rocmPackages_6.hiprand
- rocmPackages_6.hipsolver
- rocmPackages_6.hipsparse
- rocmPackages_6.hsa-amd-aqlprofile-bin
- rocmPackages_6.llvm.flang
- rocmPackages_6.llvm.flang.doc
- rocmPackages_6.llvm.flang.info
- rocmPackages_6.llvm.flang.man
- rocmPackages_6.llvm.libclc
- rocmPackages_6.llvm.mlir
- rocmPackages_6.llvm.openmp
- rocmPackages_6.llvm.openmp.doc
- rocmPackages_6.llvm.openmp.info
- rocmPackages_6.llvm.openmp.man
- rocmPackages_6.migraphx
- rocmPackages_6.miopen
- rocmPackages_6.miopen-hip
- rocmPackages_6.mivisionx
- rocmPackages_6.mivisionx-cpu
- rocmPackages_6.mivisionx-hip
- rocmPackages_6.rccl
- rocmPackages_6.rdc
- rocmPackages_6.rdc.doc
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
- rocmPackages_6.rocm-runtime
- rocmPackages_6.rocminfo
- rocmPackages_6.rocmlir
- rocmPackages_6.rocmlir-rock
- rocmPackages_6.rocmlir.external
- rocmPackages_6.rocprim
- rocmPackages_6.rocprofiler
- rocmPackages_6.rocr-debug-agent
- rocmPackages_6.rocrand
- rocmPackages_6.rocsolver
- rocmPackages_6.rocsparse
- rocmPackages_6.rocthrust
- rocmPackages_6.roctracer
- rocmPackages_6.rocwmma
- rocmPackages_6.rpp
- rocmPackages_6.rpp-cpu
- rocmPackages_6.rpp-hip
- rocmPackages_6.rpp-opencl
- rocmPackages_6.tensile
- rocmPackages_6.tensile.dist
- zluda

  1 package failed to build:

- rocmPackages.rocm-smi (rocmPackages_6.rocm-smi)

  37 packages built:

- rocmPackages.hip-common (rocmPackages_6.hip-common)
- rocmPackages.hipcc (rocmPackages_6.hipcc)
- rocmPackages.llvm.bintools (rocmPackages_6.llvm.bintools)
- rocmPackages.llvm.clang (rocmPackages_6.llvm.clang)
- rocmPackages.llvm.clang-tools-extra (rocmPackages_6.llvm.clang-tools-extra)
- rocmPackages.llvm.clang-tools-extra.doc (rocmPackages_6.llvm.clang-tools-extra.doc)
- rocmPackages.llvm.clang-tools-extra.info (rocmPackages_6.llvm.clang-tools-extra.info)
- rocmPackages.llvm.clang-tools-extra.man (rocmPackages_6.llvm.clang-tools-extra.man)
- rocmPackages.llvm.clang-unwrapped (rocmPackages_6.llvm.clang-unwrapped)
- rocmPackages.llvm.clang-unwrapped.doc (rocmPackages_6.llvm.clang-unwrapped.doc)
- rocmPackages.llvm.clang-unwrapped.info (rocmPackages_6.llvm.clang-unwrapped.info)
- rocmPackages.llvm.clang-unwrapped.man (rocmPackages_6.llvm.clang-unwrapped.man)
- rocmPackages.llvm.compiler-rt (rocmPackages_6.llvm.compiler-rt)
- rocmPackages.llvm.libc (rocmPackages_6.llvm.libc)
- rocmPackages.llvm.libc.doc (rocmPackages_6.llvm.libc.doc)
- rocmPackages.llvm.libcxx (rocmPackages_6.llvm.libcxx)
- rocmPackages.llvm.libcxx.doc (rocmPackages_6.llvm.libcxx.doc)
- rocmPackages.llvm.libcxxabi (rocmPackages_6.llvm.libcxxabi)
- rocmPackages.llvm.libunwind (rocmPackages_6.llvm.libunwind)
- rocmPackages.llvm.libunwind.doc (rocmPackages_6.llvm.libunwind.doc)
- rocmPackages.llvm.lld (rocmPackages_6.llvm.lld)
- rocmPackages.llvm.lld.doc (rocmPackages_6.llvm.lld.doc)
- rocmPackages.llvm.lldb (rocmPackages_6.llvm.lldb)
- rocmPackages.llvm.lldb.doc (rocmPackages_6.llvm.lldb.doc)
- rocmPackages.llvm.lldb.info (rocmPackages_6.llvm.lldb.info)
- rocmPackages.llvm.lldb.man (rocmPackages_6.llvm.lldb.man)
- rocmPackages.llvm.llvm (rocmPackages_6.llvm.llvm)
- rocmPackages.llvm.llvm.doc (rocmPackages_6.llvm.llvm.doc)
- rocmPackages.llvm.llvm.info (rocmPackages_6.llvm.llvm.info)
- rocmPackages.llvm.llvm.man (rocmPackages_6.llvm.llvm.man)
- rocmPackages.llvm.polly (rocmPackages_6.llvm.polly)
- rocmPackages.llvm.polly.doc (rocmPackages_6.llvm.polly.doc)
- rocmPackages.llvm.polly.info (rocmPackages_6.llvm.polly.info)
- rocmPackages.llvm.polly.man (rocmPackages_6.llvm.polly.man)
- rocmPackages.llvm.pstl (rocmPackages_6.llvm.pstl)
- rocmPackages.llvm.rocmClangStdenv (rocmPackages_6.llvm.rocmClangStdenv)
- rocmPackages.rocm-thunk (rocmPackages_6.rocm-thunk)

I fixed that hash locally and am rerunning the review with that change.
``` diff
diff --git a/pkgs/development/rocm-modules/6/rocm-smi/default.nix b/pkgs/development/rocm-modules/6/rocm-smi/default.nix
index c0126db03672..06457af7a257 100644
--- a/pkgs/development/rocm-modules/6/rocm-smi/default.nix
+++ b/pkgs/development/rocm-modules/6/rocm-smi/default.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "ROCm";
     repo = "rocm_smi_lib";
     rev = "rocm-${finalAttrs.version}";
-    hash = lib.fakeHash;
+    hash = "sha256-jqcw/KXpk82YgO/lrRuTHCnKUatareQ49RyOopqY4zg=";
   };
 
   patches = [ ./cmake.patch ];
```
