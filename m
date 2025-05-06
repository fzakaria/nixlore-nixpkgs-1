From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python312Packages.torch: 2.6.0 -> 2.7.0
Date: Tue, 06 May 2025 10:58:20 +0000
Message-ID: <401807.c2854144217@nixpkgs.nixlore.dev>
In-Reply-To: <401807@nixpkgs.nixlore.dev>
References: <401807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401807#issuecomment-2854144217
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `torchWithCuda` fails with:
> 
> ```
> 
> torch-aarch64-linux> FAILED: caffe2/CMakeFiles/torch_cuda.dir/__/third_party/flash-attention/csrc/flash_attn/src/flash_bwd_hdim256_fp16_causal_sm80.cu.o
> 
> torch-aarch64-linux> /nix/store/k6l935amcpha7fd2qfclb3ldg73lmgp2-cuda_nvcc-12.8.93/bin/nvcc -forward-unknown-to-host-compiler -ccbin=/nix/store/563bvi0rqscjpz2sjh2srma65v57wwsv-gcc-wrapper-14.2.1.20250322/bin/c++ -DAT_BUILD_ARM_VEC256_WITH_SLEEF -DAT_PER_OPERATOR_HEADERS -DCAFFE2_PERF_WITH_SVE=1 -DFLASHATTENTION_DISABLE_ALIBI -DFLASHATTENTION_DISABLE_SOFTCAP -DFLASH_NAMESPACE=pytorch_flash -DFMT_HEADER_ONLY=1 -DHAVE_MALLOC_USABLE_SIZE=1 -DHAVE_MMAP=1 -DHAVE_SHM_OPEN=1 -DHAVE_SHM_UNLINK=1 -DMINIZ_DISABLE_ZIP_READER_CRC32_CHECKS -DONNXIFI_ENABLE_EXT=1 -DONNX_ML=1 -DONNX_NAMESPACE=onnx_torch -DTORCH_CUDA_BUILD_MAIN_LIB -DTORCH_CUDA_USE_NVTX3 -DUNFUSE_FMA -DUSE_C10D_GLOO -DUSE_C10D_NCCL -DUSE_CUDA -DUSE_CUFILE -DUSE_CUSPARSELT -DUSE_DISTRIBUTED -DUSE_EXTERNAL_MZCRC -DUSE_FLASH_ATTENTION -DUSE_MEM_EFF_ATTENTION -DUSE_NCCL -DUSE_RPC -DUSE_TENSORPIPE -D_FILE_OFFSET_BITS=64 -Dtorch_cuda_EXPORTS -DTORCH_ASSERT_NO_OPERATORS -I/build/pytorch/build/aten/src -I/build/pytorch/aten/src -I/build/pytorch/build -I/build/pytorch -I/build/pytorch/third_party/onnx -I/build/pytorch/build/third_party/onnx -I/build/pytorch/nlohmann -I/build/pytorch/third_party/flash-attention/csrc/flash_attn/src -I/build/pytorch/aten/src/THC -I/build/pytorch/aten/src/ATen/cuda -I/build/pytorch/third_party/fmt/include -I/build/pytorch/aten/src/ATen/../../../third_party/cutlass/include -I/build/pytorch/aten/src/ATen/../../../third_party/cutlass/tools/util/include -I/build/pytorch/build/caffe2/aten/src -I/build/pytorch/aten/src/ATen/.. -I/build/pytorch/c10/cuda/../.. -I/build/pytorch/c10/.. -I/build/pytorch/third_party/tensorpipe -I/build/pytorch/build/third_party/tensorpipe -I/build/pytorch/third_party/tensorpipe/third_party/libnop/include -I/build/pytorch/torch/csrc/api -I/build/pytorch/torch/csrc/api/include -isystem /build/pytorch/build/third_party/gloo -isystem /build/pytorch/cmake/../third_party/gloo -isystem /build/pytorch/cmake/../third_party/tensorpipe/third_party/libuv/include -isystem /build/pytorch/third_party/protobuf/src -isystem /build/pytorch/third_party/XNNPACK/include -isystem /build/pytorch/cmake/../third_party/eigen -isystem /build/pytorch/third_party/ideep/mkl-dnn/include/oneapi/dnnl -isystem /build/pytorch/third_party/ideep/include -isystem /build/pytorch/INTERFACE -isystem /build/pytorch/third_party/kleidiai -isystem /build/pytorch/third_party/kleidiai/kai -isystem /build/pytorch/third_party/kleidiai/kai/ukernels -isystem /build/pytorch/third_party/kleidiai/kai/ukernels/matmul -isystem /build/pytorch/third_party/kleidiai/kai/ukernels/matmul/matmul_clamp_f32_qai8dxp_qsi4cxp -isystem /build/pytorch/third_party/kleidiai/kai/ukernels/matmul/matmul_clamp_f32_qsi8d32p_qsi4c32p -isystem /build/pytorch/third_party/kleidiai/kai/ukernels/matmul/matmul_clamp_f32_qai8dxp_qsi4c32p -isystem /build/pytorch/third_party/kleidiai/kai/ukernels/matmul/pack -isystem /build/pytorch/third_party/nlohmann/include -isystem /nix/store/k6l935amcpha7fd2qfclb3ldg73lmgp2-cuda_nvcc-12.8.93/include -isystem /build/pytorch/third_party/NVTX/c/include -isystem /build/pytorch/cmake/../third_party/cudnn_frontend/include -DLIBCUDACXX_ENABLE_SIMPLIFIED_COMPLEX_OPERATIONS -D_GLIBCXX_USE_CXX11_ABI=1 -Xfatbin -compress-all -DONNX_NAMESPACE=onnx_torch -gencode arch=compute_60,code=sm_60 -gencode arch=compute_61,code=sm_61 -gencode arch=compute_70,code=sm_70 -gencode arch=compute_75,code=sm_75 -gencode arch=compute_80,code=sm_80 -gencode arch=compute_86,code=sm_86 -gencode arch=compute_89,code=sm_89 -gencode arch=compute_90,code=sm_90 -gencode arch=compute_90a,code=sm_90a -gencode arch=compute_100,code=sm_100 -gencode arch=compute_120,code=sm_120 -Xcudafe --diag_suppress=cc_clobber_ignored,--diag_suppress=field_without_dll_interface,--diag_suppress=base_class_has_different_dll_interface,--diag_suppress=dll_interface_conflict_none_assumed,--diag_suppress=dll_interface_conflict_dllexport_assumed,--diag_suppress=bad_friend_decl --expt-relaxed-constexpr --expt-extended-lambda  -Wno-deprecated-gpu-targets --expt-extended-lambda -DCUB_WRAPPED_NAMESPACE=at_cuda_detail -DCUDA_HAS_FP16=1 -D__CUDA_NO_HALF_OPERATORS__ -D__CUDA_NO_HALF_CONVERSIONS__ -D__CUDA_NO_HALF2_OPERATORS__ -D__CUDA_NO_BFLOAT16_CONVERSIONS__ -O3 -DNDEBUG -std=c++17 -Xcompiler=-fPIC -DTORCH_USE_LIBUV -DCAFFE2_USE_GLOO -D__NEON__ -Xcompiler -Wall -Wextra -Wdeprecated -Wno-unused-parameter -Wno-missing-field-initializers -Wno-array-bounds -Wno-unknown-pragmas -Wno-strict-overflow -Wno-strict-aliasing -Wunused-function -Wunused-variable -Wunused-but-set-variable -Wno-maybe-uninitialized -MD -MT caffe2/CMakeFiles/torch_cuda.dir/__/third_party/flash-attention/csrc/flash_attn/src/flash_bwd_hdim256_fp16_causal_sm80.cu.o -MF caffe2/CMakeFiles/torch_cuda.dir/__/third_party/flash-attention/csrc/flash_attn/src/flash_bwd_hdim256_fp16_causal_sm80.cu.o.d -x cu -c /build/pytorch/third_party/flash-attention/csrc/flash_attn/src/flash_bwd_hdim256_fp16_causal_sm80.cu -o caffe2/CMakeFiles/torch_cuda.dir/__/third_party/flash-attention/csrc/flash_attn/src/flash_bwd_hdim256_fp16_causal_sm80.cu.o
> 
> torch-aarch64-linux> nvcc error   : '"$CICC_PATH/cicc"' died due to signal 9 (Kill signal)
> 
> ```
> 
> 
> 
> Tested on both `x86_64-linux` and `aarch64-linux`.

Were you able to fix the `CUDA::cuFile` missing issue mentioned earlier?
