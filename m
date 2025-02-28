From: "deftdawg" <deftdawg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.0.2 -> 6.3.3, and various ROCm build fixes and new packages
Date: Fri, 28 Feb 2025 20:06:09 +0000
Message-ID: <367695.c2691458517@nixpkgs.nixlore.dev>
In-Reply-To: <367695@nixpkgs.nixlore.dev>
References: <367695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367695#issuecomment-2691458517
X-GitHub-Login: deftdawg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I repaired exo to properly [detect AMD last night](https://github.com/exo-explore/exo/issues/434#issuecomment-2689744868), however tinygrad needs `tinygrad.runtime.autogen.am` to be able to inference. 

Was unable to rebuild tinygrad w/ ROCMSupport because of Pytorch being marked as broken (overriding fails building magma-2.9.0).   This morning I repointed my nixpkgs to your branch to attempt to build against, it spent a very long time to compiling on my 13900K (w/ 6900XT) before eventually dying on `qmxjrkqr6lrcyyk7bfdyac8jpam7nvhk-composable_kernel-6.4.0-unstable-20241220.drv`; I retried and it failed a second time same spot... 

Curious how you got composable_kernel to build successfully on your set-up?   Also I want to thank you for your Herculean efforts on this PR! :beers: 
```
ninja: build stopped: subcommand failed.
error: builder for '/nix/store/qmxjrkqr6lrcyyk7bfdyac8jpam7nvhk-composable_kernel-6.4.0-unstable-20241220.drv' failed with exit code 1;
       last 25 log lines:
       > Job completed: /build/device_batchnorm_infer_f32_instance-gfx90a-a5f5df.o
       > Job completed: /build/device_batchnorm_infer_f32_instance-gfx942-b05648.o
       > Job completed: library/src/tensor_operation_instance/gpu/batchnorm/CMakeFiles/device_batchnorm_instance.dir/device_batchnorm_infer_f32_instance.cpp.o
       > [3 jobs |   1% 57/4212 @ 0.0/s | 0:24:17 | ETA 29:31:15 ] Building CXX object library/src/tensor_operation_instance/gpu/batchnorm/CMakeFiles/device_batchnorm_instance.dir/device_batchnorm_infer_bf16_instance.cpp.o
       > Job completed: /build/device_batchnorm_infer_bf16_instance-gfx1030-dbc639.o
       > Job completed: /build/device_batchnorm_infer_bf16_instance-gfx1100-e8893f.o
       > Job completed: /build/device_batchnorm_infer_bf16_instance-gfx1101-4739c6.o
       > Job completed: /build/device_batchnorm_infer_bf16_instance-gfx1102-e403a4.o
       > Job completed: /build/device_batchnorm_infer_bf16_instance-gfx900-c0398a.o
       > Job completed: /build/device_batchnorm_infer_bf16_instance-gfx906-8dd78e.o
       > Job completed: /build/device_batchnorm_infer_bf16_instance-gfx908-9815d3.o
       > Job completed: /build/device_batchnorm_infer_bf16_instance-gfx90a-d60170.o
       > Job completed: /build/device_batchnorm_infer_bf16_instance-gfx942-bcb898.o
       > Job completed: library/src/tensor_operation_instance/gpu/batchnorm/CMakeFiles/device_batchnorm_instance.dir/device_batchnorm_infer_bf16_instance.cpp.o
       > [2 jobs |   1% 58/4212 @ 0.0/s | 0:24:56 | ETA 29:46:24 ] Building CXX object library/src/tensor_operation_instance/gpu/batched_gemm_softmax_gemm_permute/CMakeFiles/device_batched_gemm_softmax_gemm_permute_instance.dir/device_batched_gemm_bias_softmax_gemm_permute_xdl_cshuffle_f16_f16_f16_f16_gmk_gnk_gno_gmo_instance.cpp.o
       > Job completed: /build/device_batched_gemm_bias_softmax_gemm_permute_xdl_cshuffle_f16_f16_f16_f16_gmk_gnk_gno_gmo_instance-gfx908-40d591.o
       > Job completed: /build/device_batched_gemm_bias_softmax_gemm_permute_xdl_cshuffle_f16_f16_f16_f16_gmk_gnk_gno_gmo_instance-gfx90a-591a37.o
       > Job completed: /build/device_batched_gemm_bias_softmax_gemm_permute_xdl_cshuffle_f16_f16_f16_f16_gmk_gnk_gno_gmo_instance-gfx942-165c4b.o
       > Job completed: library/src/tensor_operation_instance/gpu/batched_gemm_softmax_gemm_permute/CMakeFiles/device_batched_gemm_softmax_gemm_permute_instance.dir/device_batched_gemm_bias_softmax_gemm_permute_xdl_cshuffle_f16_f16_f16_f16_gmk_gnk_gno_gmo_instance.cpp.o
       > [1 jobs |   1% 59/4212 @ 0.0/s | 0:25:57 | ETA 30:27:09 ] Building CXX object library/src/tensor_operation_instance/gpu/batched_gemm_softmax_gemm_permute/CMakeFiles/device_batched_gemm_softmax_gemm_permute_instance.dir/device_batched_gemm_bias_softmax_gemm_permute_xdl_cshuffle_bf16_bf16_bf16_bf16_gmk_gnk_gno_gmo_instance.cpp.o
       > Job completed: /build/device_batched_gemm_bias_softmax_gemm_permute_xdl_cshuffle_bf16_bf16_bf16_bf16_gmk_gnk_gno_gmo_instance-gfx908-fa06fc.o
       > Job completed: /build/device_batched_gemm_bias_softmax_gemm_permute_xdl_cshuffle_bf16_bf16_bf16_bf16_gmk_gnk_gno_gmo_instance-gfx90a-ce2321.o
       > Job completed: /build/device_batched_gemm_bias_softmax_gemm_permute_xdl_cshuffle_bf16_bf16_bf16_bf16_gmk_gnk_gno_gmo_instance-gfx942-2da746.o
       > Job completed: library/src/tensor_operation_instance/gpu/batched_gemm_softmax_gemm_permute/CMakeFiles/device_batched_gemm_softmax_gemm_permute_instance.dir/device_batched_gemm_bias_softmax_gemm_permute_xdl_cshuffle_bf16_bf16_bf16_bf16_gmk_gnk_gno_gmo_instance.cpp.o
       > ninja: build stopped: subcommand failed.
       For full logs, run 'nix log /nix/store/qmxjrkqr6lrcyyk7bfdyac8jpam7nvhk-composable_kernel-6.4.0-unstable-20241220.drv'.
error: 1 dependencies of derivation '/nix/store/lmp7nxhhq373l7fpld4icyb2mpw6gl2s-miopen-6.3.3.drv' failed to build
error: 1 dependencies of derivation '/nix/store/sza8qn4v1xczjybq58s7ck79j0pakgli-rocm-merged.drv' failed to build
error: 1 dependencies of derivation '/nix/store/4nah1dx2x87ym2dsm9wh9qyw6vkg7603-python3.12-torch-2.5.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/dl5rp696y1d5q98kzcv242snjj5qgs2m-python3.12-safetensors-0.5.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/sfrbpa2314bfc6k50r3c0h64cb19f8xz-python3.12-tinygrad-0.10.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/w0g9fvnmn15a7pv14jl7fv3qyrqwf83z-exo-0.15.0-alpha.drv' failed to build
```
