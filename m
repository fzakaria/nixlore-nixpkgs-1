From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocmPackages.llvm: add setuptools
Date: Wed, 10 Jul 2024 00:19:10 +0000
Message-ID: <325909.c2219125825@nixpkgs.nixlore.dev>
In-Reply-To: <325909@nixpkgs.nixlore.dev>
References: <325909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325909#issuecomment-2219125825
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@superherointj This way seems to build it for me. But, it looks like it'll be a bigger rebuild... I'll try running a nixpkgs-review on it to see how it goes. Unless someone has a more clever way of attaching the `.withPackages (p: [ p.setuptools ]))` only to the compiler-rt derivation that gets passed to base.

```
73 packages updated:
blender clang-ocl clr composable_kernel half hip-common hipblas hipcc hipcub hipfft hipfort hipify hiprand hipsolver hipsparse hsa-amd-aqlprofile-bin migraphx miopen mivisionx-cpu mivisionx-hip mivisionx-hip ollama python3.12-tensile rccl rdc rocalution rocblas rocdbgapi rocfft rocgdb rocm-cmake rocm-comgr rocm-core rocm-device-libs rocm-llvm-binutils-wrapper rocm-llvm-clang-tools-extra rocm-llvm-clang-unwrapped rocm-llvm-clang-wrapper rocm-llvm-compiler-rt rocm-llvm-flang rocm-llvm-libc rocm-llvm-libclc rocm-llvm-libcxx rocm-llvm-libcxxabi rocm-llvm-libunwind rocm-llvm-lld rocm-llvm-lldb rocm-llvm-llvm rocm-llvm-mlir rocm-llvm-openmp rocm-llvm-polly rocm-llvm-pstl rocm-runtime rocm-smi rocm-thunk rocminfo rocmlir rocmlir-rock rocprim rocprofiler rocr-debug-agent rocrand rocsolver rocsparse rocthrust roctracer rocwmma rpp-cpu rpp-cpu rpp-hip rpp-hip stdenv-linux zluda
```
