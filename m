From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] cuda-modules: apply lessons learned from cross-compilation attempts
Date: Wed, 10 Apr 2024 21:15:33 +0000
Message-ID: <301416.c2048448127@nixpkgs.nixlore.dev>
In-Reply-To: <301416@nixpkgs.nixlore.dev>
References: <301416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301416#issuecomment-2048448127
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [!Important]
>
> This review was run against commit b1158d6ff287d1f9c726a516ab08330643f67a0a

> [!Note]
>
> Template `nixpkgs-review` command:
>
> ```console
> PR="301416"; \
> SYSTEM="aarch64-linux"; \
> CUDA_SUPPORT="true"; \
> CUDA_CAPABILITIES='[ "7.5" ]'; \
> nixpkgs-review pr "${PR:?}" \
>   --system "${SYSTEM:?}" \
>   --no-shell \
>   --checkout commit \
>   --allow aliases \
>   --build-args "--max-jobs 1" \
>   --build-graph nix \
>   --skip-package-regex 'python3(\d){1,2}Packages\.(pytorch-pfn-extras|ffcv)' \
>   --skip-package-regex 'python3(\d){1,2}Packages\.(shap|mlflow|optuna)' \
>   --skip-package-regex 'python3(\d){1,2}Packages\.(apricot-select)' \
>   --extra-nixpkgs-config "{
>     allowUnfree = true;
>     allowBroken = false;
>     checkMeta = true;
>     cudaSupport = ${CUDA_SUPPORT:?};
>     cudaCapabilities = ${CUDA_CAPABILITIES:?};
>   }"
> ```
>
> The packages `python3Packages.{pytorch-pfn-extras,shap,apricot-select}` are excluded because their checkPhase runs for multiple hours -- other excluded packages are dependent on these, and `nixpkgs-review` does not handle transitive dependencies, so we must find them ourselves.
>
> Template log archival command:
>
> ```bash
> PR="301416"; \
> RUN_NUMBER="13"; \
> SYSTEM="aarch64-linux"; \
> CUDA_CAPABILITIES="7_5"; \
> tar -cvf "${SYSTEM:?}-cap-${CUDA_CAPABILITIES:?}-pr-${PR:?}${RUN_NUMBER:+-$RUN_NUMBER}.tar.zst" \
>   -I "zstd -T0 --long=31 --ultra -22" \
>   -C "${HOME:?}/.cache/nixpkgs-review/pr-${PR:?}${RUN_NUMBER:+-$RUN_NUMBER}" \
>   .
> ```
>
> Logs are made available at <https://drive.google.com/drive/folders/1GgABhwa2ooKeZXMqf5He6PcyClNrE6cQ?usp=share_link>

## :white_check_mark: `aarch64-darwin`

Result of `nixpkgs-review pr 301416 --extra-nixpkgs-config '{
    allowUnfree = true;
    allowBroken = false;
    checkMeta = true;
    cudaSupport = false;
    cudaCapabilities = [ ];
  }'` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built:

- cudaPackages.markForCudatoolkitRootHook (cudaPackagesGoogle.markForCudatoolkitRootHook ,cudaPackages_10.markForCudatoolkitRootHook)
- cudaPackages.setupCudaHook
- cudaPackagesGoogle.setupCudaHook
- nvidia-optical-flow-sdk

## :white_check_mark: `x86_64-darwin`

Result of `nixpkgs-review pr 301416 --extra-nixpkgs-config '{
    allowUnfree = true;
    allowBroken = false;
    checkMeta = true;
    cudaSupport = false;
    cudaCapabilities = [ ];
  }'` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built:

- cudaPackages.markForCudatoolkitRootHook (cudaPackagesGoogle.markForCudatoolkitRootHook ,cudaPackages_10.markForCudatoolkitRootHook)
- cudaPackages.setupCudaHook
- cudaPackagesGoogle.setupCudaHook
- cudaPackages_10.setupCudaHook
- nvidia-optical-flow-sdk

## :clock1: `aarch64-linux`

### :clock1: CUDA (Non-Jetson)

In progress.

### :white_check_mark: CUDA (Jetson)

Result of `nixpkgs-review pr 301416 --extra-nixpkgs-config '{
    allowUnfree = true;
    allowBroken = false;
    checkMeta = true;
    cudaSupport = true;
    cudaCapabilities = [ "7.2" ];
  }'` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  93 packages marked as broken and skipped:

- caffe
- caffe.bin
- caffeWithCuda
- caffeWithCuda.bin
- colmapWithCuda
- cudaPackages.cutensor
- cudaPackages.cutensor_1_3
- cudaPackages.cutensor_1_4
- cudaPackages.cutensor_1_5
- cudaPackages.cutensor_1_6
- cudaPackages.cutensor_1_7
- cudaPackages.nccl
- cudaPackages.nccl-tests
- cudaPackages.nccl.dev
- cudaPackages.nvidia_driver
- cudaPackagesGoogle.cutensor
- cudaPackagesGoogle.cutensor_1_3
- cudaPackagesGoogle.cutensor_1_4
- cudaPackagesGoogle.cutensor_1_5
- cudaPackagesGoogle.cutensor_1_6
- cudaPackagesGoogle.cutensor_1_7
- cudaPackagesGoogle.nccl
- cudaPackagesGoogle.nccl-tests
- cudaPackagesGoogle.nccl.dev
- cudaPackagesGoogle.nvidia_driver
- cudaPackages_10.cutensor
- cudaPackages_10.cutensor_1_3
- cudaPackages_10.cutensor_1_4
- cudaPackages_10.cutensor_1_5
- cudaPackages_10.cutensor_1_6
- cudaPackages_10.cutensor_1_7
- cudaPackages_10.nccl
- cudaPackages_10.nccl-tests
- cudaPackages_10.nccl.dev
- cudaPackages_10.saxpy
- cudaPackages_11.cutensor
- cudaPackages_11.cutensor_1_3
- cudaPackages_11.cutensor_1_4
- cudaPackages_11.cutensor_1_5
- cudaPackages_11.cutensor_1_6
- cudaPackages_11.cutensor_1_7
- cudaPackages_11.nccl
- cudaPackages_11.nccl-tests
- cudaPackages_11.nccl.dev
- cudaPackages_11.nvidia_driver
- dcgm
- gpu-burn
- librealsenseWithCuda
- librealsenseWithCuda.dev
- nvtopPackages.full
- nvtopPackages.nvidia
- prometheus-dcgm-exporter
- python311Packages.caffe
- python311Packages.caffe.bin
- python311Packages.caffeWithCuda
- python311Packages.caffeWithCuda.bin
- python311Packages.encodec
- python311Packages.encodec.dist
- python311Packages.openllm
- python311Packages.openllm.dist
- python311Packages.pycuda
- python311Packages.pycuda.dist
- python311Packages.pyrealsense2WithCuda
- python311Packages.pyrealsense2WithCuda.dev
- python311Packages.tensorflowWithCuda
- python311Packages.tensorflowWithCuda.dist
- python311Packages.theanoWithCuda
- python311Packages.theanoWithCuda.dist
- python311Packages.torchaudio-bin
- python311Packages.torchaudio-bin.dist
- python312Packages.pycuda
- python312Packages.pycuda.dist
- python312Packages.pyrealsense2WithCuda
- python312Packages.pyrealsense2WithCuda.dev
- python312Packages.tensorflowWithCuda
- python312Packages.tensorflowWithCuda.dist
- tests.cuda.cudaPackages_10.saxpy
- tests.cuda.cudaPackages_10_0.saxpy
- tests.cuda.cudaPackages_10_1.saxpy
- tests.cuda.cudaPackages_10_2.saxpy
- tests.cuda.cudaPackages_11_0.saxpy
- tests.cuda.cudaPackages_11_1.saxpy
- tests.cuda.cudaPackages_11_2.saxpy
- tests.cuda.cudaPackages_11_3.saxpy
- tests.cuda.cudaPackages_11_4.saxpy
- tests.cuda.cudaPackages_11_5.saxpy
- tests.cuda.cudaPackages_11_6.saxpy
- tests.cuda.cudaPackages_11_7.saxpy
- tests.cuda.cudaPackages_12_3.saxpy
- truecrack-cuda
- xgboostWithCuda
- xpraWithNvenc
- xpraWithNvenc.dist

  20 packages failed to build:

- cudaPackages.cuda_gdb (cudaPackages.cuda_gdb.bin)
- cudaPackages.fabricmanager
- cudaPackages.libcudla (cudaPackages.libcudla.dev ,cudaPackages.libcudla.lib)
- cudaPackages.libnvidia_nscq
- cudaPackages.nsight_compute (cudaPackages.nsight_compute.bin)
- cudaPackages.nsight_systems
- cudaPackages_11.cuda_gdb (cudaPackagesGoogle.cuda_gdb ,cudaPackages_11.cuda_gdb.bin)
- cudaPackages_11.fabricmanager (cudaPackagesGoogle.fabricmanager)
- cudaPackages_11.libcudla (cudaPackagesGoogle.libcudla ,cudaPackages_11.libcudla.dev ,cudaPackages_11.libcudla.lib)
- cudaPackages_11.libnvidia_nscq (cudaPackagesGoogle.libnvidia_nscq)
- cudaPackages_11.libnvjpeg (cudaPackagesGoogle.libnvjpeg)
- cudaPackages_11.nsight_compute (cudaPackagesGoogle.nsight_compute ,cudaPackages_11.nsight_compute.bin)
- cudaPackages_11.nsight_systems (cudaPackagesGoogle.nsight_systems)
- python311Packages.bitsandbytes
- python311Packages.bitsandbytes.dist
- python311Packages.tiny-cuda-nn
- python312Packages.bitsandbytes
- python312Packages.bitsandbytes.dist
- python312Packages.tiny-cuda-nn
- tiny-cuda-nn

  78 packages built:

- cudaPackages.cuda_cccl (cudaPackages.cuda_cccl.dev)
- cudaPackages.cuda_cudart (cudaPackages.cuda_cudart.dev ,cudaPackages.cuda_cudart.lib ,cudaPackages.cuda_cudart.static ,cudaPackages.cuda_cudart.stubs)
- cudaPackages.cuda_cuobjdump (cudaPackages.cuda_cuobjdump.bin)
- cudaPackages.cuda_cupti (cudaPackages.cuda_cupti.dev ,cudaPackages.cuda_cupti.lib ,cudaPackages.cuda_cupti.sample)
- cudaPackages.cuda_cuxxfilt (cudaPackages.cuda_cuxxfilt.bin ,cudaPackages.cuda_cuxxfilt.dev ,cudaPackages.cuda_cuxxfilt.static)
- cudaPackages.cuda_documentation
- cudaPackages.cuda_nvcc (cudaPackages.cuda_nvcc.bin ,cudaPackages.cuda_nvcc.dev ,cudaPackages.cuda_nvcc.static)
- cudaPackages.cuda_nvdisasm (cudaPackages.cuda_nvdisasm.bin)
- cudaPackages.cuda_nvml_dev (cudaPackages.cuda_nvml_dev.dev ,cudaPackages.cuda_nvml_dev.lib)
- cudaPackages.cuda_nvprune (cudaPackages.cuda_nvprune.bin)
- cudaPackages.cuda_nvrtc (cudaPackages.cuda_nvrtc.dev ,cudaPackages.cuda_nvrtc.lib ,cudaPackages.cuda_nvrtc.static)
- cudaPackages.cuda_nvtx (cudaPackages.cuda_nvtx.dev ,cudaPackages.cuda_nvtx.lib)
- cudaPackages.cuda_profiler_api (cudaPackages.cuda_profiler_api.dev)
- cudaPackages.cuda_sanitizer_api (cudaPackages.cuda_sanitizer_api.bin)
- cudaPackages.libcublas (cudaPackages.libcublas.dev ,cudaPackages.libcublas.lib ,cudaPackages.libcublas.static)
- cudaPackages.libcufft (cudaPackages.libcufft.dev ,cudaPackages.libcufft.lib ,cudaPackages.libcufft.static)
- cudaPackages.libcufile (cudaPackages.libcufile.dev ,cudaPackages.libcufile.lib ,cudaPackages.libcufile.sample ,cudaPackages.libcufile.static)
- cudaPackages.libcurand (cudaPackages.libcurand.dev ,cudaPackages.libcurand.lib ,cudaPackages.libcurand.static)
- cudaPackages.libcusolver (cudaPackages.libcusolver.dev ,cudaPackages.libcusolver.lib ,cudaPackages.libcusolver.static)
- cudaPackages.libcusparse (cudaPackages.libcusparse.dev ,cudaPackages.libcusparse.lib ,cudaPackages.libcusparse.static)
- cudaPackages.libnpp (cudaPackages.libnpp.dev ,cudaPackages.libnpp.lib ,cudaPackages.libnpp.static)
- cudaPackages.libnvjitlink (cudaPackages.libnvjitlink.dev ,cudaPackages.libnvjitlink.lib ,cudaPackages.libnvjitlink.static)
- cudaPackages.libnvjpeg (cudaPackages.libnvjpeg.dev ,cudaPackages.libnvjpeg.lib ,cudaPackages.libnvjpeg.static)
- cudaPackages.nvidia_fs
- cudaPackages.saxpy (tests.cuda.cudaPackages.saxpy ,tests.cuda.cudaPackages_12.saxpy ,tests.cuda.cudaPackages_12_2.saxpy)
- cudaPackages_11.cuda_cccl (cudaPackagesGoogle.cuda_cccl ,cudaPackages_11.cuda_cccl.dev)
- cudaPackages_11.cuda_cudart (cudaPackagesGoogle.cuda_cudart ,cudaPackages_11.cuda_cudart.dev ,cudaPackages_11.cuda_cudart.lib ,cudaPackages_11.cuda_cudart.static ,cudaPackages_11.cuda_cudart.stubs)
- cudaPackages_11.cuda_cuobjdump (cudaPackagesGoogle.cuda_cuobjdump ,cudaPackages_11.cuda_cuobjdump.bin)
- cudaPackages_11.cuda_cupti (cudaPackagesGoogle.cuda_cupti ,cudaPackages_11.cuda_cupti.dev ,cudaPackages_11.cuda_cupti.lib ,cudaPackages_11.cuda_cupti.sample)
- cudaPackages_11.cuda_cuxxfilt (cudaPackagesGoogle.cuda_cuxxfilt ,cudaPackages_11.cuda_cuxxfilt.bin ,cudaPackages_11.cuda_cuxxfilt.dev ,cudaPackages_11.cuda_cuxxfilt.static)
- cudaPackages_11.cuda_documentation (cudaPackagesGoogle.cuda_documentation)
- cudaPackages_11.cuda_nvcc (cudaPackagesGoogle.cuda_nvcc ,cudaPackages_11.cuda_nvcc.bin ,cudaPackages_11.cuda_nvcc.dev ,cudaPackages_11.cuda_nvcc.static)
- cudaPackages_11.cuda_nvdisasm (cudaPackagesGoogle.cuda_nvdisasm ,cudaPackages_11.cuda_nvdisasm.bin)
- cudaPackages_11.cuda_nvml_dev (cudaPackagesGoogle.cuda_nvml_dev ,cudaPackages_11.cuda_nvml_dev.dev ,cudaPackages_11.cuda_nvml_dev.lib)
- cudaPackages_11.cuda_nvprune (cudaPackagesGoogle.cuda_nvprune ,cudaPackages_11.cuda_nvprune.bin)
- cudaPackages_11.cuda_nvrtc (cudaPackagesGoogle.cuda_nvrtc ,cudaPackages_11.cuda_nvrtc.dev ,cudaPackages_11.cuda_nvrtc.lib ,cudaPackages_11.cuda_nvrtc.static)
- cudaPackages_11.cuda_nvtx (cudaPackagesGoogle.cuda_nvtx ,cudaPackages_11.cuda_nvtx.dev ,cudaPackages_11.cuda_nvtx.lib)
- cudaPackages_11.cuda_profiler_api (cudaPackagesGoogle.cuda_profiler_api ,cudaPackages_11.cuda_profiler_api.dev)
- cudaPackages_11.cuda_sanitizer_api (cudaPackagesGoogle.cuda_sanitizer_api ,cudaPackages_11.cuda_sanitizer_api.bin)
- cudaPackages_11.libcublas (cudaPackagesGoogle.libcublas ,cudaPackages_11.libcublas.dev ,cudaPackages_11.libcublas.lib ,cudaPackages_11.libcublas.static)
- cudaPackages_11.libcufft (cudaPackagesGoogle.libcufft ,cudaPackages_11.libcufft.dev ,cudaPackages_11.libcufft.lib ,cudaPackages_11.libcufft.static)
- cudaPackages_11.libcufile (cudaPackagesGoogle.libcufile ,cudaPackages_11.libcufile.dev ,cudaPackages_11.libcufile.lib ,cudaPackages_11.libcufile.sample ,cudaPackages_11.libcufile.static)
- cudaPackages_11.libcurand (cudaPackagesGoogle.libcurand ,cudaPackages_11.libcurand.dev ,cudaPackages_11.libcurand.lib ,cudaPackages_11.libcurand.static)
- cudaPackages_11.libcusolver (cudaPackagesGoogle.libcusolver ,cudaPackages_11.libcusolver.dev ,cudaPackages_11.libcusolver.lib ,cudaPackages_11.libcusolver.static)
- cudaPackages_11.libcusparse (cudaPackagesGoogle.libcusparse ,cudaPackages_11.libcusparse.dev ,cudaPackages_11.libcusparse.lib ,cudaPackages_11.libcusparse.static)
- cudaPackages_11.libnpp (cudaPackagesGoogle.libnpp ,cudaPackages_11.libnpp.dev ,cudaPackages_11.libnpp.lib ,cudaPackages_11.libnpp.static)
- cudaPackages_11.nvidia_fs (cudaPackagesGoogle.nvidia_fs)
- cudaPackages_11.saxpy (cudaPackagesGoogle.saxpy ,tests.cuda.cudaPackagesGoogle.saxpy ,tests.cuda.cudaPackages_11.saxpy ,tests.cuda.cudaPackages_11_8.saxpy)
- faissWithCuda
- faissWithCuda.demos
- gromacsCudaMpi
- gromacsCudaMpi.dev
- gromacsCudaMpi.man
- magma-cuda
- magma-cuda-static
- magma-cuda-static.test
- magma-cuda.test
- nvidia-optical-flow-sdk
- python311Packages.numbaWithCuda
- python311Packages.numbaWithCuda.dist
- python311Packages.openai-triton-cuda
- python311Packages.openai-triton-cuda.dist
- python311Packages.torchWithCuda
- python311Packages.torchWithCuda.cxxdev
- python311Packages.torchWithCuda.dev
- python311Packages.torchWithCuda.dist
- python311Packages.torchWithCuda.lib
- python312Packages.numbaWithCuda
- python312Packages.numbaWithCuda.dist
- python312Packages.openai-triton-cuda
- python312Packages.openai-triton-cuda.dist
- python312Packages.torchWithCuda
- python312Packages.torchWithCuda.cxxdev
- python312Packages.torchWithCuda.dev
- python312Packages.torchWithCuda.dist
- python312Packages.torchWithCuda.lib
- tests.cuda.cudaPackages_12_0.saxpy
- tests.cuda.cudaPackages_12_1.saxpy

### :white_check_mark: Non-CUDA

Result of `nixpkgs-review pr 301416 --extra-nixpkgs-config '{
    allowUnfree = true;
    allowBroken = false;
    checkMeta = true;
    cudaSupport = false;
    cudaCapabilities = [ ];
  }'` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  84 packages marked as broken and skipped:

- caffe
- caffe.bin
- caffeWithCuda
- caffeWithCuda.bin
- colmapWithCuda
- cudaPackages.nccl-tests
- cudaPackages.nvidia_driver
- cudaPackages.nvidia_driver.bin
- cudaPackages.nvidia_driver.lib
- cudaPackagesGoogle.nccl-tests
- cudaPackagesGoogle.nvidia_driver
- cudaPackagesGoogle.nvidia_driver.bin
- cudaPackagesGoogle.nvidia_driver.lib
- cudaPackages_10.cutensor
- cudaPackages_10.cutensor.dev
- cudaPackages_10.cutensor.lib
- cudaPackages_10.cutensor.static
- cudaPackages_10.cutensor_1_3
- cudaPackages_10.cutensor_1_3.dev
- cudaPackages_10.cutensor_1_3.lib
- cudaPackages_10.cutensor_1_3.static
- cudaPackages_10.cutensor_1_4
- cudaPackages_10.cutensor_1_4.dev
- cudaPackages_10.cutensor_1_4.lib
- cudaPackages_10.cutensor_1_4.static
- cudaPackages_10.cutensor_1_5
- cudaPackages_10.cutensor_1_5.dev
- cudaPackages_10.cutensor_1_5.lib
- cudaPackages_10.cutensor_1_5.static
- cudaPackages_10.cutensor_1_6
- cudaPackages_10.cutensor_1_6.dev
- cudaPackages_10.cutensor_1_6.lib
- cudaPackages_10.cutensor_1_6.static
- cudaPackages_10.cutensor_1_7
- cudaPackages_10.cutensor_1_7.dev
- cudaPackages_10.cutensor_1_7.lib
- cudaPackages_10.cutensor_1_7.static
- cudaPackages_10.nccl
- cudaPackages_10.nccl-tests
- cudaPackages_10.nccl.dev
- cudaPackages_10.saxpy
- cudaPackages_11.nccl-tests
- cudaPackages_11.nvidia_driver
- cudaPackages_11.nvidia_driver.bin
- cudaPackages_11.nvidia_driver.lib
- dcgm
- gpu-burn
- librealsenseWithCuda
- librealsenseWithCuda.dev
- nvtopPackages.full
- nvtopPackages.nvidia
- prometheus-dcgm-exporter
- python311Packages.caffe
- python311Packages.caffe.bin
- python311Packages.caffeWithCuda
- python311Packages.caffeWithCuda.bin
- python311Packages.openllm
- python311Packages.openllm.dist
- python311Packages.pycuda
- python311Packages.pycuda.dist
- python311Packages.pyrealsense2WithCuda
- python311Packages.pyrealsense2WithCuda.dev
- python311Packages.tensorflowWithCuda
- python311Packages.tensorflowWithCuda.dist
- python311Packages.theanoWithCuda
- python311Packages.theanoWithCuda.dist
- python312Packages.pycuda
- python312Packages.pycuda.dist
- python312Packages.pyrealsense2WithCuda
- python312Packages.pyrealsense2WithCuda.dev
- python312Packages.tensorflowWithCuda
- python312Packages.tensorflowWithCuda.dist
- tests.cuda.cudaPackages_10.saxpy
- tests.cuda.cudaPackages_10_0.saxpy
- tests.cuda.cudaPackages_10_1.saxpy
- tests.cuda.cudaPackages_10_2.saxpy
- tests.cuda.cudaPackages_11_0.saxpy
- tests.cuda.cudaPackages_11_1.saxpy
- tests.cuda.cudaPackages_11_2.saxpy
- tests.cuda.cudaPackages_11_3.saxpy
- truecrack-cuda
- xgboostWithCuda
- xpraWithNvenc
- xpraWithNvenc.dist

  19 packages failed to build:

- cudaPackages.cuda_gdb (cudaPackages.cuda_gdb.bin)
- cudaPackages.cutensor_1_3 (cudaPackages.cutensor_1_3.dev ,cudaPackages.cutensor_1_3.lib ,cudaPackages.cutensor_1_3.static)
- cudaPackages.cutensor_1_4 (cudaPackages.cutensor_1_4.dev ,cudaPackages.cutensor_1_4.lib ,cudaPackages.cutensor_1_4.static)
- cudaPackages.cutensor_1_5 (cudaPackages.cutensor_1_5.dev ,cudaPackages.cutensor_1_5.lib ,cudaPackages.cutensor_1_5.static)
- cudaPackages.libcudla
- cudaPackages.nsight_compute (cudaPackages.nsight_compute.bin)
- cudaPackages.nsight_systems (cudaPackages.nsight_systems.bin)
- cudaPackages_11.cuda_gdb (cudaPackagesGoogle.cuda_gdb ,cudaPackages_11.cuda_gdb.bin)
- cudaPackages_11.libcudla (cudaPackagesGoogle.libcudla)
- cudaPackages_11.libcufile (cudaPackagesGoogle.libcufile)
- cudaPackages_11.nsight_systems (cudaPackagesGoogle.nsight_systems ,cudaPackages_11.nsight_systems.bin)
- cudaPackages_11.nvidia_fs (cudaPackagesGoogle.nvidia_fs)
- python311Packages.bitsandbytes
- python311Packages.bitsandbytes.dist
- python311Packages.tiny-cuda-nn
- python312Packages.bitsandbytes
- python312Packages.bitsandbytes.dist
- python312Packages.tiny-cuda-nn
- tiny-cuda-nn

  102 packages built:

- cudaPackages.cuda_cccl (cudaPackages.cuda_cccl.dev)
- cudaPackages.cuda_cudart (cudaPackages.cuda_cudart.dev ,cudaPackages.cuda_cudart.lib ,cudaPackages.cuda_cudart.static ,cudaPackages.cuda_cudart.stubs)
- cudaPackages.cuda_cuobjdump (cudaPackages.cuda_cuobjdump.bin)
- cudaPackages.cuda_cupti (cudaPackages.cuda_cupti.dev ,cudaPackages.cuda_cupti.lib ,cudaPackages.cuda_cupti.sample)
- cudaPackages.cuda_cuxxfilt (cudaPackages.cuda_cuxxfilt.bin ,cudaPackages.cuda_cuxxfilt.dev ,cudaPackages.cuda_cuxxfilt.static)
- cudaPackages.cuda_documentation
- cudaPackages.cuda_nvcc (cudaPackages.cuda_nvcc.bin ,cudaPackages.cuda_nvcc.dev ,cudaPackages.cuda_nvcc.static)
- cudaPackages.cuda_nvdisasm (cudaPackages.cuda_nvdisasm.bin)
- cudaPackages.cuda_nvml_dev (cudaPackages.cuda_nvml_dev.dev ,cudaPackages.cuda_nvml_dev.lib)
- cudaPackages.cuda_nvprune (cudaPackages.cuda_nvprune.bin)
- cudaPackages.cuda_nvrtc (cudaPackages.cuda_nvrtc.dev ,cudaPackages.cuda_nvrtc.lib ,cudaPackages.cuda_nvrtc.static)
- cudaPackages.cuda_nvtx (cudaPackages.cuda_nvtx.dev ,cudaPackages.cuda_nvtx.lib)
- cudaPackages.cuda_profiler_api (cudaPackages.cuda_profiler_api.dev)
- cudaPackages.cuda_sanitizer_api (cudaPackages.cuda_sanitizer_api.bin)
- cudaPackages.cutensor (cudaPackages.cutensor.dev ,cudaPackages.cutensor.lib ,cudaPackages.cutensor.static ,cudaPackages.cutensor_1_7 ,cudaPackages.cutensor_1_7.dev ,cudaPackages.cutensor_1_7.lib ,cudaPackages.cutensor_1_7.static)
- cudaPackages.cutensor_1_6 (cudaPackages.cutensor_1_6.dev ,cudaPackages.cutensor_1_6.lib ,cudaPackages.cutensor_1_6.static)
- cudaPackages.fabricmanager (cudaPackages.fabricmanager.bin ,cudaPackages.fabricmanager.dev ,cudaPackages.fabricmanager.lib)
- cudaPackages.libcublas (cudaPackages.libcublas.dev ,cudaPackages.libcublas.lib ,cudaPackages.libcublas.static)
- cudaPackages.libcufft (cudaPackages.libcufft.dev ,cudaPackages.libcufft.lib ,cudaPackages.libcufft.static)
- cudaPackages.libcufile (cudaPackages.libcufile.dev ,cudaPackages.libcufile.lib ,cudaPackages.libcufile.sample ,cudaPackages.libcufile.static)
- cudaPackages.libcurand (cudaPackages.libcurand.dev ,cudaPackages.libcurand.lib ,cudaPackages.libcurand.static)
- cudaPackages.libcusolver (cudaPackages.libcusolver.dev ,cudaPackages.libcusolver.lib ,cudaPackages.libcusolver.static)
- cudaPackages.libcusparse (cudaPackages.libcusparse.dev ,cudaPackages.libcusparse.lib ,cudaPackages.libcusparse.static)
- cudaPackages.libnpp (cudaPackages.libnpp.dev ,cudaPackages.libnpp.lib ,cudaPackages.libnpp.static)
- cudaPackages.libnvidia_nscq (cudaPackages.libnvidia_nscq.lib)
- cudaPackages.libnvjitlink (cudaPackages.libnvjitlink.dev ,cudaPackages.libnvjitlink.lib ,cudaPackages.libnvjitlink.static)
- cudaPackages.libnvjpeg (cudaPackages.libnvjpeg.dev ,cudaPackages.libnvjpeg.lib ,cudaPackages.libnvjpeg.static)
- cudaPackages.nccl
- cudaPackages.nccl.dev
- cudaPackages.nvidia_fs
- cudaPackages.saxpy (tests.cuda.cudaPackages.saxpy ,tests.cuda.cudaPackages_12.saxpy ,tests.cuda.cudaPackages_12_2.saxpy)
- cudaPackages_11.cuda_cccl (cudaPackagesGoogle.cuda_cccl ,cudaPackages_11.cuda_cccl.dev)
- cudaPackages_11.cuda_cudart (cudaPackagesGoogle.cuda_cudart ,cudaPackages_11.cuda_cudart.dev ,cudaPackages_11.cuda_cudart.lib ,cudaPackages_11.cuda_cudart.static ,cudaPackages_11.cuda_cudart.stubs)
- cudaPackages_11.cuda_cuobjdump (cudaPackagesGoogle.cuda_cuobjdump ,cudaPackages_11.cuda_cuobjdump.bin)
- cudaPackages_11.cuda_cupti (cudaPackagesGoogle.cuda_cupti ,cudaPackages_11.cuda_cupti.dev ,cudaPackages_11.cuda_cupti.lib ,cudaPackages_11.cuda_cupti.sample)
- cudaPackages_11.cuda_cuxxfilt (cudaPackagesGoogle.cuda_cuxxfilt ,cudaPackages_11.cuda_cuxxfilt.bin ,cudaPackages_11.cuda_cuxxfilt.dev ,cudaPackages_11.cuda_cuxxfilt.static)
- cudaPackages_11.cuda_documentation (cudaPackagesGoogle.cuda_documentation)
- cudaPackages_11.cuda_nvcc (cudaPackagesGoogle.cuda_nvcc ,cudaPackages_11.cuda_nvcc.bin ,cudaPackages_11.cuda_nvcc.dev ,cudaPackages_11.cuda_nvcc.static)
- cudaPackages_11.cuda_nvdisasm (cudaPackagesGoogle.cuda_nvdisasm ,cudaPackages_11.cuda_nvdisasm.bin)
- cudaPackages_11.cuda_nvml_dev (cudaPackagesGoogle.cuda_nvml_dev ,cudaPackages_11.cuda_nvml_dev.dev ,cudaPackages_11.cuda_nvml_dev.lib)
- cudaPackages_11.cuda_nvprune (cudaPackagesGoogle.cuda_nvprune ,cudaPackages_11.cuda_nvprune.bin)
- cudaPackages_11.cuda_nvrtc (cudaPackagesGoogle.cuda_nvrtc ,cudaPackages_11.cuda_nvrtc.dev ,cudaPackages_11.cuda_nvrtc.lib ,cudaPackages_11.cuda_nvrtc.static)
- cudaPackages_11.cuda_nvtx (cudaPackagesGoogle.cuda_nvtx ,cudaPackages_11.cuda_nvtx.dev ,cudaPackages_11.cuda_nvtx.lib)
- cudaPackages_11.cuda_profiler_api (cudaPackagesGoogle.cuda_profiler_api ,cudaPackages_11.cuda_profiler_api.dev)
- cudaPackages_11.cuda_sanitizer_api (cudaPackagesGoogle.cuda_sanitizer_api ,cudaPackages_11.cuda_sanitizer_api.bin)
- cudaPackages_11.cutensor (cudaPackagesGoogle.cutensor ,cudaPackages_11.cutensor.dev ,cudaPackages_11.cutensor.lib ,cudaPackages_11.cutensor.static ,cudaPackages_11.cutensor_1_7 ,cudaPackages_11.cutensor_1_7.dev ,cudaPackages_11.cutensor_1_7.lib ,cudaPackages_11.cutensor_1_7.static)
- cudaPackages_11.cutensor_1_3 (cudaPackagesGoogle.cutensor_1_3 ,cudaPackages_11.cutensor_1_3.dev ,cudaPackages_11.cutensor_1_3.lib ,cudaPackages_11.cutensor_1_3.static)
- cudaPackages_11.cutensor_1_4 (cudaPackagesGoogle.cutensor_1_4 ,cudaPackages_11.cutensor_1_4.dev ,cudaPackages_11.cutensor_1_4.lib ,cudaPackages_11.cutensor_1_4.static)
- cudaPackages_11.cutensor_1_5 (cudaPackagesGoogle.cutensor_1_5 ,cudaPackages_11.cutensor_1_5.dev ,cudaPackages_11.cutensor_1_5.lib ,cudaPackages_11.cutensor_1_5.static)
- cudaPackages_11.cutensor_1_6 (cudaPackagesGoogle.cutensor_1_6 ,cudaPackages_11.cutensor_1_6.dev ,cudaPackages_11.cutensor_1_6.lib ,cudaPackages_11.cutensor_1_6.static)
- cudaPackages_11.fabricmanager (cudaPackagesGoogle.fabricmanager ,cudaPackages_11.fabricmanager.bin ,cudaPackages_11.fabricmanager.dev ,cudaPackages_11.fabricmanager.lib)
- cudaPackages_11.libcublas (cudaPackagesGoogle.libcublas ,cudaPackages_11.libcublas.dev ,cudaPackages_11.libcublas.lib ,cudaPackages_11.libcublas.static)
- cudaPackages_11.libcufft (cudaPackagesGoogle.libcufft ,cudaPackages_11.libcufft.dev ,cudaPackages_11.libcufft.lib ,cudaPackages_11.libcufft.static)
- cudaPackages_11.libcurand (cudaPackagesGoogle.libcurand ,cudaPackages_11.libcurand.dev ,cudaPackages_11.libcurand.lib ,cudaPackages_11.libcurand.static)
- cudaPackages_11.libcusolver (cudaPackagesGoogle.libcusolver ,cudaPackages_11.libcusolver.dev ,cudaPackages_11.libcusolver.lib ,cudaPackages_11.libcusolver.static)
- cudaPackages_11.libcusparse (cudaPackagesGoogle.libcusparse ,cudaPackages_11.libcusparse.dev ,cudaPackages_11.libcusparse.lib ,cudaPackages_11.libcusparse.static)
- cudaPackages_11.libnpp (cudaPackagesGoogle.libnpp ,cudaPackages_11.libnpp.dev ,cudaPackages_11.libnpp.lib ,cudaPackages_11.libnpp.static)
- cudaPackages_11.libnvidia_nscq (cudaPackagesGoogle.libnvidia_nscq ,cudaPackages_11.libnvidia_nscq.lib)
- cudaPackages_11.libnvjpeg (cudaPackagesGoogle.libnvjpeg ,cudaPackages_11.libnvjpeg.dev ,cudaPackages_11.libnvjpeg.lib ,cudaPackages_11.libnvjpeg.static)
- cudaPackages_11.nccl (cudaPackagesGoogle.nccl)
- cudaPackages_11.nccl.dev (cudaPackagesGoogle.nccl.dev)
- cudaPackages_11.nsight_compute (cudaPackagesGoogle.nsight_compute ,cudaPackages_11.nsight_compute.bin)
- cudaPackages_11.saxpy (cudaPackagesGoogle.saxpy ,tests.cuda.cudaPackagesGoogle.saxpy ,tests.cuda.cudaPackages_11.saxpy ,tests.cuda.cudaPackages_11_8.saxpy)
- faissWithCuda
- faissWithCuda.demos
- gromacsCudaMpi
- gromacsCudaMpi.dev
- gromacsCudaMpi.man
- magma-cuda
- magma-cuda-static
- magma-cuda-static.test
- magma-cuda.test
- nvidia-optical-flow-sdk
- python311Packages.encodec
- python311Packages.encodec.dist
- python311Packages.numbaWithCuda
- python311Packages.numbaWithCuda.dist
- python311Packages.openai-triton-cuda
- python311Packages.openai-triton-cuda.dist
- python311Packages.torchWithCuda
- python311Packages.torchWithCuda.cxxdev
- python311Packages.torchWithCuda.dev
- python311Packages.torchWithCuda.dist
- python311Packages.torchWithCuda.lib
- python311Packages.torchaudio-bin
- python311Packages.torchaudio-bin.dist
- python312Packages.numbaWithCuda
- python312Packages.numbaWithCuda.dist
- python312Packages.openai-triton-cuda
- python312Packages.openai-triton-cuda.dist
- python312Packages.torchWithCuda
- python312Packages.torchWithCuda.cxxdev
- python312Packages.torchWithCuda.dev
- python312Packages.torchWithCuda.dist
- python312Packages.torchWithCuda.lib
- tests.cuda.cudaPackages_11_4.saxpy
- tests.cuda.cudaPackages_11_5.saxpy
- tests.cuda.cudaPackages_11_6.saxpy
- tests.cuda.cudaPackages_11_7.saxpy
- tests.cuda.cudaPackages_12_0.saxpy
- tests.cuda.cudaPackages_12_1.saxpy
- tests.cuda.cudaPackages_12_3.saxpy

## :white_check_mark: `x86_64-linux`

### :white_check_mark: CUDA (Non-Jetson)

Result of `nixpkgs-review pr 301416 --extra-nixpkgs-config '{
    allowUnfree = true;
    allowBroken = false;
    checkMeta = true;
    cudaSupport = true;
    cudaCapabilities = [ "7.5" ];
  }'` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  310 packages marked as broken and skipped:

- caffe
- caffe.bin
- caffeWithCuda
- caffeWithCuda.bin
- colmapWithCuda
- cudaPackages.cuda-samples
- cudaPackages.cudnn_7_4
- cudaPackages.cudnn_7_4.dev
- cudaPackages.cudnn_7_4.lib
- cudaPackages.cudnn_7_4.static
- cudaPackages.cudnn_7_6
- cudaPackages.cudnn_7_6.dev
- cudaPackages.cudnn_7_6.lib
- cudaPackages.cudnn_7_6.static
- cudaPackages.cudnn_8_0
- cudaPackages.cudnn_8_0.dev
- cudaPackages.cudnn_8_0.lib
- cudaPackages.cudnn_8_0.static
- cudaPackages.cudnn_8_1
- cudaPackages.cudnn_8_1.dev
- cudaPackages.cudnn_8_1.lib
- cudaPackages.cudnn_8_1.static
- cudaPackages.cudnn_8_2
- cudaPackages.cudnn_8_2.dev
- cudaPackages.cudnn_8_2.lib
- cudaPackages.cudnn_8_2.static
- cudaPackages.cudnn_8_3
- cudaPackages.cudnn_8_3.dev
- cudaPackages.cudnn_8_3.lib
- cudaPackages.cudnn_8_3.static
- cudaPackages.cudnn_8_4
- cudaPackages.cudnn_8_4.dev
- cudaPackages.cudnn_8_4.lib
- cudaPackages.cudnn_8_4.static
- cudaPackages.cudnn_8_5
- cudaPackages.cudnn_8_5.dev
- cudaPackages.cudnn_8_5.lib
- cudaPackages.cudnn_8_5.static
- cudaPackages.cudnn_8_6
- cudaPackages.cudnn_8_6.dev
- cudaPackages.cudnn_8_6.lib
- cudaPackages.cudnn_8_6.static
- cudaPackages.cudnn_8_7
- cudaPackages.cudnn_8_7.dev
- cudaPackages.cudnn_8_7.lib
- cudaPackages.cudnn_8_7.static
- cudaPackages.cudnn_8_8
- cudaPackages.cudnn_8_8.dev
- cudaPackages.cudnn_8_8.lib
- cudaPackages.cudnn_8_8.static
- cudaPackages.nvidia_driver
- cudaPackages.nvidia_driver.bin
- cudaPackages.nvidia_driver.lib
- cudaPackages.tensorrt
- cudaPackages.tensorrt.bin
- cudaPackages.tensorrt.dev
- cudaPackages.tensorrt.lib
- cudaPackages.tensorrt.python
- cudaPackages.tensorrt.sample
- cudaPackages.tensorrt.static
- cudaPackages.tensorrt_8_0
- cudaPackages.tensorrt_8_0.bin
- cudaPackages.tensorrt_8_0.dev
- cudaPackages.tensorrt_8_0.lib
- cudaPackages.tensorrt_8_0.python
- cudaPackages.tensorrt_8_0.sample
- cudaPackages.tensorrt_8_0.static
- cudaPackages.tensorrt_8_2
- cudaPackages.tensorrt_8_2.bin
- cudaPackages.tensorrt_8_2.dev
- cudaPackages.tensorrt_8_2.lib
- cudaPackages.tensorrt_8_2.python
- cudaPackages.tensorrt_8_2.sample
- cudaPackages.tensorrt_8_2.static
- cudaPackages.tensorrt_8_4
- cudaPackages.tensorrt_8_4.bin
- cudaPackages.tensorrt_8_4.dev
- cudaPackages.tensorrt_8_4.lib
- cudaPackages.tensorrt_8_4.python
- cudaPackages.tensorrt_8_4.sample
- cudaPackages.tensorrt_8_4.static
- cudaPackages.tensorrt_8_5
- cudaPackages.tensorrt_8_5.bin
- cudaPackages.tensorrt_8_5.dev
- cudaPackages.tensorrt_8_5.lib
- cudaPackages.tensorrt_8_5.python
- cudaPackages.tensorrt_8_5.sample
- cudaPackages.tensorrt_8_5.static
- cudaPackages.tensorrt_8_6
- cudaPackages.tensorrt_8_6.bin
- cudaPackages.tensorrt_8_6.dev
- cudaPackages.tensorrt_8_6.lib
- cudaPackages.tensorrt_8_6.python
- cudaPackages.tensorrt_8_6.sample
- cudaPackages.tensorrt_8_6.static
- cudaPackagesGoogle.cuda-samples
- cudaPackagesGoogle.cudnn_7_4
- cudaPackagesGoogle.cudnn_7_4.dev
- cudaPackagesGoogle.cudnn_7_4.lib
- cudaPackagesGoogle.cudnn_7_4.static
- cudaPackagesGoogle.cudnn_7_6
- cudaPackagesGoogle.cudnn_7_6.dev
- cudaPackagesGoogle.cudnn_7_6.lib
- cudaPackagesGoogle.cudnn_7_6.static
- cudaPackagesGoogle.cudnn_8_0
- cudaPackagesGoogle.cudnn_8_0.dev
- cudaPackagesGoogle.cudnn_8_0.lib
- cudaPackagesGoogle.cudnn_8_0.static
- cudaPackagesGoogle.cudnn_8_1
- cudaPackagesGoogle.cudnn_8_1.dev
- cudaPackagesGoogle.cudnn_8_1.lib
- cudaPackagesGoogle.cudnn_8_1.static
- cudaPackagesGoogle.cudnn_8_2
- cudaPackagesGoogle.cudnn_8_2.dev
- cudaPackagesGoogle.cudnn_8_2.lib
- cudaPackagesGoogle.cudnn_8_2.static
- cudaPackagesGoogle.cudnn_8_3
- cudaPackagesGoogle.cudnn_8_3.dev
- cudaPackagesGoogle.cudnn_8_3.lib
- cudaPackagesGoogle.cudnn_8_3.static
- cudaPackagesGoogle.cudnn_8_4
- cudaPackagesGoogle.cudnn_8_4.dev
- cudaPackagesGoogle.cudnn_8_4.lib
- cudaPackagesGoogle.cudnn_8_4.static
- cudaPackagesGoogle.cudnn_8_5
- cudaPackagesGoogle.cudnn_8_5.dev
- cudaPackagesGoogle.cudnn_8_5.lib
- cudaPackagesGoogle.cudnn_8_5.static
- cudaPackagesGoogle.nvidia_driver
- cudaPackagesGoogle.nvidia_driver.bin
- cudaPackagesGoogle.nvidia_driver.lib
- cudaPackagesGoogle.tensorrt_8_0
- cudaPackagesGoogle.tensorrt_8_0.bin
- cudaPackagesGoogle.tensorrt_8_0.dev
- cudaPackagesGoogle.tensorrt_8_0.lib
- cudaPackagesGoogle.tensorrt_8_0.python
- cudaPackagesGoogle.tensorrt_8_0.sample
- cudaPackagesGoogle.tensorrt_8_0.static
- cudaPackagesGoogle.tensorrt_8_2
- cudaPackagesGoogle.tensorrt_8_2.bin
- cudaPackagesGoogle.tensorrt_8_2.dev
- cudaPackagesGoogle.tensorrt_8_2.lib
- cudaPackagesGoogle.tensorrt_8_2.python
- cudaPackagesGoogle.tensorrt_8_2.sample
- cudaPackagesGoogle.tensorrt_8_2.static
- cudaPackagesGoogle.tensorrt_8_4
- cudaPackagesGoogle.tensorrt_8_4.bin
- cudaPackagesGoogle.tensorrt_8_4.dev
- cudaPackagesGoogle.tensorrt_8_4.lib
- cudaPackagesGoogle.tensorrt_8_4.python
- cudaPackagesGoogle.tensorrt_8_4.sample
- cudaPackagesGoogle.tensorrt_8_4.static
- cudaPackagesGoogle.tensorrt_8_5
- cudaPackagesGoogle.tensorrt_8_5.bin
- cudaPackagesGoogle.tensorrt_8_5.dev
- cudaPackagesGoogle.tensorrt_8_5.lib
- cudaPackagesGoogle.tensorrt_8_5.python
- cudaPackagesGoogle.tensorrt_8_5.sample
- cudaPackagesGoogle.tensorrt_8_5.static
- cudaPackages_10.cuda-samples
- cudaPackages_10.cudnn_7_4
- cudaPackages_10.cudnn_7_4.dev
- cudaPackages_10.cudnn_7_4.lib
- cudaPackages_10.cudnn_7_4.static
- cudaPackages_10.cudnn_8_8
- cudaPackages_10.cudnn_8_8.dev
- cudaPackages_10.cudnn_8_8.lib
- cudaPackages_10.cudnn_8_8.static
- cudaPackages_10.cudnn_8_9
- cudaPackages_10.cudnn_8_9.dev
- cudaPackages_10.cudnn_8_9.lib
- cudaPackages_10.cudnn_8_9.static
- cudaPackages_10.tensorrt
- cudaPackages_10.tensorrt.bin
- cudaPackages_10.tensorrt.dev
- cudaPackages_10.tensorrt.lib
- cudaPackages_10.tensorrt.python
- cudaPackages_10.tensorrt.sample
- cudaPackages_10.tensorrt.static
- cudaPackages_10.tensorrt_8_0
- cudaPackages_10.tensorrt_8_0.bin
- cudaPackages_10.tensorrt_8_0.dev
- cudaPackages_10.tensorrt_8_0.lib
- cudaPackages_10.tensorrt_8_0.python
- cudaPackages_10.tensorrt_8_0.sample
- cudaPackages_10.tensorrt_8_0.static
- cudaPackages_10.tensorrt_8_2
- cudaPackages_10.tensorrt_8_2.bin
- cudaPackages_10.tensorrt_8_2.dev
- cudaPackages_10.tensorrt_8_2.lib
- cudaPackages_10.tensorrt_8_2.python
- cudaPackages_10.tensorrt_8_2.sample
- cudaPackages_10.tensorrt_8_2.static
- cudaPackages_10.tensorrt_8_4
- cudaPackages_10.tensorrt_8_4.bin
- cudaPackages_10.tensorrt_8_4.dev
- cudaPackages_10.tensorrt_8_4.lib
- cudaPackages_10.tensorrt_8_4.python
- cudaPackages_10.tensorrt_8_4.sample
- cudaPackages_10.tensorrt_8_4.static
- cudaPackages_10.tensorrt_8_5
- cudaPackages_10.tensorrt_8_5.bin
- cudaPackages_10.tensorrt_8_5.dev
- cudaPackages_10.tensorrt_8_5.lib
- cudaPackages_10.tensorrt_8_5.python
- cudaPackages_10.tensorrt_8_5.sample
- cudaPackages_10.tensorrt_8_5.static
- cudaPackages_10.tensorrt_8_6
- cudaPackages_10.tensorrt_8_6.bin
- cudaPackages_10.tensorrt_8_6.dev
- cudaPackages_10.tensorrt_8_6.lib
- cudaPackages_10.tensorrt_8_6.python
- cudaPackages_10.tensorrt_8_6.sample
- cudaPackages_10.tensorrt_8_6.static
- cudaPackages_11.cuda-samples
- cudaPackages_11.cudnn_7_4
- cudaPackages_11.cudnn_7_4.dev
- cudaPackages_11.cudnn_7_4.lib
- cudaPackages_11.cudnn_7_4.static
- cudaPackages_11.cudnn_7_6
- cudaPackages_11.cudnn_7_6.dev
- cudaPackages_11.cudnn_7_6.lib
- cudaPackages_11.cudnn_7_6.static
- cudaPackages_11.cudnn_8_0
- cudaPackages_11.cudnn_8_0.dev
- cudaPackages_11.cudnn_8_0.lib
- cudaPackages_11.cudnn_8_0.static
- cudaPackages_11.cudnn_8_1
- cudaPackages_11.cudnn_8_1.dev
- cudaPackages_11.cudnn_8_1.lib
- cudaPackages_11.cudnn_8_1.static
- cudaPackages_11.cudnn_8_2
- cudaPackages_11.cudnn_8_2.dev
- cudaPackages_11.cudnn_8_2.lib
- cudaPackages_11.cudnn_8_2.static
- cudaPackages_11.cudnn_8_3
- cudaPackages_11.cudnn_8_3.dev
- cudaPackages_11.cudnn_8_3.lib
- cudaPackages_11.cudnn_8_3.static
- cudaPackages_11.cudnn_8_4
- cudaPackages_11.cudnn_8_4.dev
- cudaPackages_11.cudnn_8_4.lib
- cudaPackages_11.cudnn_8_4.static
- cudaPackages_11.cudnn_8_5
- cudaPackages_11.cudnn_8_5.dev
- cudaPackages_11.cudnn_8_5.lib
- cudaPackages_11.cudnn_8_5.static
- cudaPackages_11.nvidia_driver
- cudaPackages_11.nvidia_driver.bin
- cudaPackages_11.nvidia_driver.lib
- cudaPackages_11.tensorrt_8_0
- cudaPackages_11.tensorrt_8_0.bin
- cudaPackages_11.tensorrt_8_0.dev
- cudaPackages_11.tensorrt_8_0.lib
- cudaPackages_11.tensorrt_8_0.python
- cudaPackages_11.tensorrt_8_0.sample
- cudaPackages_11.tensorrt_8_0.static
- cudaPackages_11.tensorrt_8_2
- cudaPackages_11.tensorrt_8_2.bin
- cudaPackages_11.tensorrt_8_2.dev
- cudaPackages_11.tensorrt_8_2.lib
- cudaPackages_11.tensorrt_8_2.python
- cudaPackages_11.tensorrt_8_2.sample
- cudaPackages_11.tensorrt_8_2.static
- cudaPackages_11.tensorrt_8_4
- cudaPackages_11.tensorrt_8_4.bin
- cudaPackages_11.tensorrt_8_4.dev
- cudaPackages_11.tensorrt_8_4.lib
- cudaPackages_11.tensorrt_8_4.python
- cudaPackages_11.tensorrt_8_4.sample
- cudaPackages_11.tensorrt_8_4.static
- cudaPackages_11.tensorrt_8_5
- cudaPackages_11.tensorrt_8_5.bin
- cudaPackages_11.tensorrt_8_5.dev
- cudaPackages_11.tensorrt_8_5.lib
- cudaPackages_11.tensorrt_8_5.python
- cudaPackages_11.tensorrt_8_5.sample
- cudaPackages_11.tensorrt_8_5.static
- katagoTensorRT
- python311Packages.caffe
- python311Packages.caffe.bin
- python311Packages.caffeWithCuda
- python311Packages.caffeWithCuda.bin
- python311Packages.openllm
- python311Packages.openllm.dist
- python311Packages.theanoWithCuda
- python311Packages.theanoWithCuda.dist
- tests.cuda.cudaPackages.cuda-samples
- tests.cuda.cudaPackagesGoogle.cuda-samples
- tests.cuda.cudaPackages_10.cuda-samples
- tests.cuda.cudaPackages_10_0.cuda-samples
- tests.cuda.cudaPackages_10_1.cuda-samples
- tests.cuda.cudaPackages_10_2.cuda-samples
- tests.cuda.cudaPackages_11.cuda-samples
- tests.cuda.cudaPackages_11_0.cuda-samples
- tests.cuda.cudaPackages_11_1.cuda-samples
- tests.cuda.cudaPackages_11_2.cuda-samples
- tests.cuda.cudaPackages_11_3.cuda-samples
- tests.cuda.cudaPackages_11_4.cuda-samples
- tests.cuda.cudaPackages_11_5.cuda-samples
- tests.cuda.cudaPackages_11_6.cuda-samples
- tests.cuda.cudaPackages_11_8.cuda-samples
- tests.cuda.cudaPackages_12.cuda-samples
- tests.cuda.cudaPackages_12_0.cuda-samples
- tests.cuda.cudaPackages_12_1.cuda-samples
- tests.cuda.cudaPackages_12_2.cuda-samples
- tests.cuda.cudaPackages_12_3.cuda-samples
- truecrack-cuda
- tts
- tts.dist

  28 packages failed to build:

- cudaPackages.cutensor_1_3 (cudaPackages.cutensor_1_3.dev ,cudaPackages.cutensor_1_3.lib ,cudaPackages.cutensor_1_3.static)
- cudaPackages.cutensor_1_4 (cudaPackages.cutensor_1_4.dev ,cudaPackages.cutensor_1_4.lib ,cudaPackages.cutensor_1_4.static)
- cudaPackages.cutensor_1_5 (cudaPackages.cutensor_1_5.dev ,cudaPackages.cutensor_1_5.lib ,cudaPackages.cutensor_1_5.static)
- cudaPackages.nsight_compute (cudaPackages.nsight_compute.bin)
- cudaPackages.nsight_systems (cudaPackages.nsight_systems.bin)
- cudaPackages_11.nsight_systems (cudaPackagesGoogle.nsight_systems ,cudaPackages_11.nsight_systems.bin)
- cudaPackages_11.tensorrt (cudaPackagesGoogle.tensorrt ,cudaPackages_11.tensorrt.bin ,cudaPackages_11.tensorrt.dev ,cudaPackages_11.tensorrt.lib ,cudaPackages_11.tensorrt.python ,cudaPackages_11.tensorrt.sample ,cudaPackages_11.tensorrt.static ,cudaPackages_11.tensorrt_8_6 ,cudaPackages_11.tensorrt_8_6.bin ,cudaPackages_11.tensorrt_8_6.dev ,cudaPackages_11.tensorrt_8_6.lib ,cudaPackages_11.tensorrt_8_6.python ,cudaPackages_11.tensorrt_8_6.sample ,cudaPackages_11.tensorrt_8_6.static)
- cudaPackages_10.nccl
- cudaPackages_10.nccl-tests
- cudaPackages_10.nccl.dev
- dcgm
- katagoWithCuda
- mathematica-cuda
- mathematica-webdoc-cuda
- prometheus-dcgm-exporter
- python311Packages.cupy
- python311Packages.cupy.dist
- python311Packages.tensorrt
- python311Packages.tensorrt.dist
- python311Packages.tiny-cuda-nn
- python312Packages.cupy
- python312Packages.cupy.dist
- python312Packages.tensorflowWithCuda
- python312Packages.tensorflowWithCuda.dist
- python312Packages.tensorrt
- python312Packages.tensorrt.dist
- python312Packages.tiny-cuda-nn
- tiny-cuda-nn

  187 packages built:

- cudaPackages.cuda_cccl (cudaPackages.cuda_cccl.dev)
- cudaPackages.cuda_cudart (cudaPackages.cuda_cudart.dev ,cudaPackages.cuda_cudart.lib ,cudaPackages.cuda_cudart.static ,cudaPackages.cuda_cudart.stubs)
- cudaPackages.cuda_cuobjdump (cudaPackages.cuda_cuobjdump.bin)
- cudaPackages.cuda_cupti (cudaPackages.cuda_cupti.dev ,cudaPackages.cuda_cupti.lib ,cudaPackages.cuda_cupti.sample ,cudaPackages.cuda_cupti.static)
- cudaPackages.cuda_cuxxfilt (cudaPackages.cuda_cuxxfilt.bin ,cudaPackages.cuda_cuxxfilt.dev ,cudaPackages.cuda_cuxxfilt.static)
- cudaPackages.cuda_demo_suite
- cudaPackages.cuda_documentation
- cudaPackages.cuda_gdb (cudaPackages.cuda_gdb.bin)
- cudaPackages.cuda_nsight (cudaPackages.cuda_nsight.bin)
- cudaPackages.cuda_nvcc (cudaPackages.cuda_nvcc.bin ,cudaPackages.cuda_nvcc.dev ,cudaPackages.cuda_nvcc.static)
- cudaPackages.cuda_nvdisasm (cudaPackages.cuda_nvdisasm.bin)
- cudaPackages.cuda_nvml_dev (cudaPackages.cuda_nvml_dev.dev ,cudaPackages.cuda_nvml_dev.lib)
- cudaPackages.cuda_nvprof (cudaPackages.cuda_nvprof.bin ,cudaPackages.cuda_nvprof.lib)
- cudaPackages.cuda_nvprune (cudaPackages.cuda_nvprune.bin)
- cudaPackages.cuda_nvrtc (cudaPackages.cuda_nvrtc.dev ,cudaPackages.cuda_nvrtc.lib ,cudaPackages.cuda_nvrtc.static)
- cudaPackages.cuda_nvtx (cudaPackages.cuda_nvtx.dev ,cudaPackages.cuda_nvtx.lib)
- cudaPackages.cuda_nvvp (cudaPackages.cuda_nvvp.bin)
- cudaPackages.cuda_opencl (cudaPackages.cuda_opencl.dev ,cudaPackages.cuda_opencl.lib)
- cudaPackages.cuda_profiler_api (cudaPackages.cuda_profiler_api.dev)
- cudaPackages.cuda_sanitizer_api (cudaPackages.cuda_sanitizer_api.bin)
- cudatoolkit (cudaPackages.cudatoolkit)
- cudatoolkit.doc (cudaPackages.cudatoolkit.doc)
- cudatoolkit.lib (cudaPackages.cudatoolkit.lib)
- cudaPackages.cudnn (cudaPackages.cudnn.dev ,cudaPackages.cudnn.lib ,cudaPackages.cudnn.static ,cudaPackages.cudnn_8_9 ,cudaPackages.cudnn_8_9.dev ,cudaPackages.cudnn_8_9.lib ,cudaPackages.cudnn_8_9.static)
- cudaPackages.cutensor (cudaPackages.cutensor.dev ,cudaPackages.cutensor.lib ,cudaPackages.cutensor.static ,cudaPackages.cutensor_1_7 ,cudaPackages.cutensor_1_7.dev ,cudaPackages.cutensor_1_7.lib ,cudaPackages.cutensor_1_7.static)
- cudaPackages.cutensor_1_6 (cudaPackages.cutensor_1_6.dev ,cudaPackages.cutensor_1_6.lib ,cudaPackages.cutensor_1_6.static)
- cudaPackages.fabricmanager (cudaPackages.fabricmanager.bin ,cudaPackages.fabricmanager.dev ,cudaPackages.fabricmanager.lib)
- cudaPackages.libcublas (cudaPackages.libcublas.dev ,cudaPackages.libcublas.lib ,cudaPackages.libcublas.static)
- cudaPackages.libcufft (cudaPackages.libcufft.dev ,cudaPackages.libcufft.lib ,cudaPackages.libcufft.static)
- cudaPackages.libcufile (cudaPackages.libcufile.dev ,cudaPackages.libcufile.lib ,cudaPackages.libcufile.sample ,cudaPackages.libcufile.static)
- cudaPackages.libcurand (cudaPackages.libcurand.dev ,cudaPackages.libcurand.lib ,cudaPackages.libcurand.static)
- cudaPackages.libcusolver (cudaPackages.libcusolver.dev ,cudaPackages.libcusolver.lib ,cudaPackages.libcusolver.static)
- cudaPackages.libcusparse (cudaPackages.libcusparse.dev ,cudaPackages.libcusparse.lib ,cudaPackages.libcusparse.static)
- cudaPackages.libnpp (cudaPackages.libnpp.dev ,cudaPackages.libnpp.lib ,cudaPackages.libnpp.static)
- cudaPackages.libnvidia_nscq (cudaPackages.libnvidia_nscq.lib)
- cudaPackages.libnvjitlink (cudaPackages.libnvjitlink.dev ,cudaPackages.libnvjitlink.lib ,cudaPackages.libnvjitlink.static)
- cudaPackages.libnvjpeg (cudaPackages.libnvjpeg.dev ,cudaPackages.libnvjpeg.lib ,cudaPackages.libnvjpeg.static)
- cudaPackages.markForCudatoolkitRootHook (cudaPackagesGoogle.markForCudatoolkitRootHook ,cudaPackages_10.markForCudatoolkitRootHook ,cudaPackages_11.markForCudatoolkitRootHook)
- cudaPackages.nccl
- cudaPackages.nccl-tests
- cudaPackages.nccl.dev
- cudaPackages.nvidia_fs
- cudaPackages.saxpy (tests.cuda.cudaPackages.saxpy ,tests.cuda.cudaPackages_12.saxpy ,tests.cuda.cudaPackages_12_2.saxpy)
- cudaPackages.setupCudaHook
- cudaPackages_11.cuda_cccl (cudaPackagesGoogle.cuda_cccl ,cudaPackages_11.cuda_cccl.dev)
- cudaPackages_11.cuda_cudart (cudaPackagesGoogle.cuda_cudart ,cudaPackages_11.cuda_cudart.dev ,cudaPackages_11.cuda_cudart.lib ,cudaPackages_11.cuda_cudart.static ,cudaPackages_11.cuda_cudart.stubs)
- cudaPackages_11.cuda_cuobjdump (cudaPackagesGoogle.cuda_cuobjdump ,cudaPackages_11.cuda_cuobjdump.bin)
- cudaPackages_11.cuda_cupti (cudaPackagesGoogle.cuda_cupti ,cudaPackages_11.cuda_cupti.dev ,cudaPackages_11.cuda_cupti.lib ,cudaPackages_11.cuda_cupti.sample ,cudaPackages_11.cuda_cupti.static)
- cudaPackages_11.cuda_cuxxfilt (cudaPackagesGoogle.cuda_cuxxfilt ,cudaPackages_11.cuda_cuxxfilt.bin ,cudaPackages_11.cuda_cuxxfilt.dev ,cudaPackages_11.cuda_cuxxfilt.static)
- cudaPackages_11.cuda_demo_suite (cudaPackagesGoogle.cuda_demo_suite)
- cudaPackages_11.cuda_documentation (cudaPackagesGoogle.cuda_documentation)
- cudaPackages_11.cuda_gdb (cudaPackagesGoogle.cuda_gdb ,cudaPackages_11.cuda_gdb.bin)
- cudaPackages_11.cuda_memcheck (cudaPackagesGoogle.cuda_memcheck ,cudaPackages_11.cuda_memcheck.bin)
- cudaPackages_11.cuda_nsight (cudaPackagesGoogle.cuda_nsight ,cudaPackages_11.cuda_nsight.bin)
- cudaPackages_11.cuda_nvcc (cudaPackagesGoogle.cuda_nvcc ,cudaPackages_11.cuda_nvcc.bin ,cudaPackages_11.cuda_nvcc.dev ,cudaPackages_11.cuda_nvcc.static)
- cudaPackages_11.cuda_nvdisasm (cudaPackagesGoogle.cuda_nvdisasm ,cudaPackages_11.cuda_nvdisasm.bin)
- cudaPackages_11.cuda_nvml_dev (cudaPackagesGoogle.cuda_nvml_dev ,cudaPackages_11.cuda_nvml_dev.dev ,cudaPackages_11.cuda_nvml_dev.lib)
- cudaPackages_11.cuda_nvprof (cudaPackagesGoogle.cuda_nvprof ,cudaPackages_11.cuda_nvprof.bin ,cudaPackages_11.cuda_nvprof.lib)
- cudaPackages_11.cuda_nvprune (cudaPackagesGoogle.cuda_nvprune ,cudaPackages_11.cuda_nvprune.bin)
- cudaPackages_11.cuda_nvrtc (cudaPackagesGoogle.cuda_nvrtc ,cudaPackages_11.cuda_nvrtc.dev ,cudaPackages_11.cuda_nvrtc.lib ,cudaPackages_11.cuda_nvrtc.static)
- cudaPackages_11.cuda_nvtx (cudaPackagesGoogle.cuda_nvtx ,cudaPackages_11.cuda_nvtx.dev ,cudaPackages_11.cuda_nvtx.lib)
- cudaPackages_11.cuda_nvvp (cudaPackagesGoogle.cuda_nvvp ,cudaPackages_11.cuda_nvvp.bin)
- cudaPackages_11.cuda_profiler_api (cudaPackagesGoogle.cuda_profiler_api ,cudaPackages_11.cuda_profiler_api.dev)
- cudaPackages_11.cuda_sanitizer_api (cudaPackagesGoogle.cuda_sanitizer_api ,cudaPackages_11.cuda_sanitizer_api.bin)
- cudatoolkit_11 (cudaPackages_11.cudatoolkit)
- cudatoolkit_11.doc (cudaPackages_11.cudatoolkit.doc)
- cudatoolkit_11.lib (cudaPackages_11.cudatoolkit.lib)
- cudaPackages_11.cudnn (cudaPackagesGoogle.cudnn ,cudaPackages_11.cudnn.dev ,cudaPackages_11.cudnn.lib ,cudaPackages_11.cudnn.static ,cudaPackages_11.cudnn_8_9 ,cudaPackages_11.cudnn_8_9.dev ,cudaPackages_11.cudnn_8_9.lib ,cudaPackages_11.cudnn_8_9.static)
- cudaPackages_11.cudnn_8_6 (cudaPackagesGoogle.cudnn_8_6 ,cudaPackages_11.cudnn_8_6.dev ,cudaPackages_11.cudnn_8_6.lib ,cudaPackages_11.cudnn_8_6.static)
- cudaPackages_11.cudnn_8_7 (cudaPackagesGoogle.cudnn_8_7 ,cudaPackages_11.cudnn_8_7.dev ,cudaPackages_11.cudnn_8_7.lib ,cudaPackages_11.cudnn_8_7.static)
- cudaPackages_11.cudnn_8_8 (cudaPackagesGoogle.cudnn_8_8 ,cudaPackages_11.cudnn_8_8.dev ,cudaPackages_11.cudnn_8_8.lib ,cudaPackages_11.cudnn_8_8.static)
- cudaPackages_11.cutensor (cudaPackagesGoogle.cutensor ,cudaPackages_11.cutensor.dev ,cudaPackages_11.cutensor.lib ,cudaPackages_11.cutensor.static ,cudaPackages_11.cutensor_1_7 ,cudaPackages_11.cutensor_1_7.dev ,cudaPackages_11.cutensor_1_7.lib ,cudaPackages_11.cutensor_1_7.static)
- cudaPackages_11.cutensor_1_3 (cudaPackagesGoogle.cutensor_1_3 ,cudaPackages_11.cutensor_1_3.dev ,cudaPackages_11.cutensor_1_3.lib ,cudaPackages_11.cutensor_1_3.static)
- cudaPackages_11.cutensor_1_4 (cudaPackagesGoogle.cutensor_1_4 ,cudaPackages_11.cutensor_1_4.dev ,cudaPackages_11.cutensor_1_4.lib ,cudaPackages_11.cutensor_1_4.static)
- cudaPackages_11.cutensor_1_5 (cudaPackagesGoogle.cutensor_1_5 ,cudaPackages_11.cutensor_1_5.dev ,cudaPackages_11.cutensor_1_5.lib ,cudaPackages_11.cutensor_1_5.static)
- cudaPackages_11.cutensor_1_6 (cudaPackagesGoogle.cutensor_1_6 ,cudaPackages_11.cutensor_1_6.dev ,cudaPackages_11.cutensor_1_6.lib ,cudaPackages_11.cutensor_1_6.static)
- cudaPackages_11.fabricmanager (cudaPackagesGoogle.fabricmanager ,cudaPackages_11.fabricmanager.bin ,cudaPackages_11.fabricmanager.dev ,cudaPackages_11.fabricmanager.lib)
- cudaPackages_11.libcublas (cudaPackagesGoogle.libcublas ,cudaPackages_11.libcublas.dev ,cudaPackages_11.libcublas.lib ,cudaPackages_11.libcublas.static)
- cudaPackages_11.libcufft (cudaPackagesGoogle.libcufft ,cudaPackages_11.libcufft.dev ,cudaPackages_11.libcufft.lib ,cudaPackages_11.libcufft.static)
- cudaPackages_11.libcufile (cudaPackagesGoogle.libcufile ,cudaPackages_11.libcufile.dev ,cudaPackages_11.libcufile.lib ,cudaPackages_11.libcufile.sample ,cudaPackages_11.libcufile.static)
- cudaPackages_11.libcurand (cudaPackagesGoogle.libcurand ,cudaPackages_11.libcurand.dev ,cudaPackages_11.libcurand.lib ,cudaPackages_11.libcurand.static)
- cudaPackages_11.libcusolver (cudaPackagesGoogle.libcusolver ,cudaPackages_11.libcusolver.dev ,cudaPackages_11.libcusolver.lib ,cudaPackages_11.libcusolver.static)
- cudaPackages_11.libcusparse (cudaPackagesGoogle.libcusparse ,cudaPackages_11.libcusparse.dev ,cudaPackages_11.libcusparse.lib ,cudaPackages_11.libcusparse.static)
- cudaPackages_11.libnpp (cudaPackagesGoogle.libnpp ,cudaPackages_11.libnpp.dev ,cudaPackages_11.libnpp.lib ,cudaPackages_11.libnpp.static)
- cudaPackages_11.libnvidia_nscq (cudaPackagesGoogle.libnvidia_nscq ,cudaPackages_11.libnvidia_nscq.lib)
- cudaPackages_11.libnvjpeg (cudaPackagesGoogle.libnvjpeg ,cudaPackages_11.libnvjpeg.dev ,cudaPackages_11.libnvjpeg.lib ,cudaPackages_11.libnvjpeg.static)
- cudaPackages_11.nccl (cudaPackagesGoogle.nccl)
- cudaPackages_11.nccl-tests (cudaPackagesGoogle.nccl-tests)
- cudaPackages_11.nccl.dev (cudaPackagesGoogle.nccl.dev)
- cudaPackages_11.nsight_compute (cudaPackagesGoogle.nsight_compute ,cudaPackages_11.nsight_compute.bin)
- cudaPackages_11.nvidia_fs (cudaPackagesGoogle.nvidia_fs)
- cudaPackages_11.saxpy (cudaPackagesGoogle.saxpy ,tests.cuda.cudaPackagesGoogle.saxpy ,tests.cuda.cudaPackages_11.saxpy ,tests.cuda.cudaPackages_11_8.saxpy)
- cudaPackages_11.setupCudaHook (cudaPackagesGoogle.setupCudaHook)
- cudaPackages_10.cudatoolkit
- cudaPackages_10.cudatoolkit.doc
- cudaPackages_10.cudatoolkit.lib
- cudaPackages_10.cudnn (cudaPackages_10.cudnn.dev ,cudaPackages_10.cudnn.lib ,cudaPackages_10.cudnn.static ,cudaPackages_10.cudnn_8_7 ,cudaPackages_10.cudnn_8_7.dev ,cudaPackages_10.cudnn_8_7.lib ,cudaPackages_10.cudnn_8_7.static)
- cudaPackages_10.cudnn_7_6 (cudaPackages_10.cudnn_7_6.dev ,cudaPackages_10.cudnn_7_6.lib ,cudaPackages_10.cudnn_7_6.static)
- cudaPackages_10.cudnn_8_0 (cudaPackages_10.cudnn_8_0.dev ,cudaPackages_10.cudnn_8_0.lib ,cudaPackages_10.cudnn_8_0.static)
- cudaPackages_10.cudnn_8_1 (cudaPackages_10.cudnn_8_1.dev ,cudaPackages_10.cudnn_8_1.lib ,cudaPackages_10.cudnn_8_1.static)
- cudaPackages_10.cudnn_8_2 (cudaPackages_10.cudnn_8_2.dev ,cudaPackages_10.cudnn_8_2.lib ,cudaPackages_10.cudnn_8_2.static)
- cudaPackages_10.cudnn_8_3 (cudaPackages_10.cudnn_8_3.dev ,cudaPackages_10.cudnn_8_3.lib ,cudaPackages_10.cudnn_8_3.static)
- cudaPackages_10.cudnn_8_4 (cudaPackages_10.cudnn_8_4.dev ,cudaPackages_10.cudnn_8_4.lib ,cudaPackages_10.cudnn_8_4.static)
- cudaPackages_10.cudnn_8_5 (cudaPackages_10.cudnn_8_5.dev ,cudaPackages_10.cudnn_8_5.lib ,cudaPackages_10.cudnn_8_5.static)
- cudaPackages_10.cudnn_8_6 (cudaPackages_10.cudnn_8_6.dev ,cudaPackages_10.cudnn_8_6.lib ,cudaPackages_10.cudnn_8_6.static)
- cudaPackages_10.cutensor (cudaPackages_10.cutensor.dev ,cudaPackages_10.cutensor.lib ,cudaPackages_10.cutensor.static ,cudaPackages_10.cutensor_1_7 ,cudaPackages_10.cutensor_1_7.dev ,cudaPackages_10.cutensor_1_7.lib ,cudaPackages_10.cutensor_1_7.static)
- cudaPackages_10.cutensor_1_3 (cudaPackages_10.cutensor_1_3.dev ,cudaPackages_10.cutensor_1_3.lib ,cudaPackages_10.cutensor_1_3.static)
- cudaPackages_10.cutensor_1_4 (cudaPackages_10.cutensor_1_4.dev ,cudaPackages_10.cutensor_1_4.lib ,cudaPackages_10.cutensor_1_4.static)
- cudaPackages_10.cutensor_1_5 (cudaPackages_10.cutensor_1_5.dev ,cudaPackages_10.cutensor_1_5.lib ,cudaPackages_10.cutensor_1_5.static)
- cudaPackages_10.cutensor_1_6 (cudaPackages_10.cutensor_1_6.dev ,cudaPackages_10.cutensor_1_6.lib ,cudaPackages_10.cutensor_1_6.static)
- cudaPackages_10.saxpy (tests.cuda.cudaPackages_10.saxpy ,tests.cuda.cudaPackages_10_2.saxpy)
- cudaPackages_10.setupCudaHook
- faissWithCuda
- faissWithCuda.demos
- gpu-burn
- gromacsCudaMpi
- gromacsCudaMpi.dev
- gromacsCudaMpi.man
- librealsenseWithCuda
- librealsenseWithCuda.dev
- magma-cuda
- magma-cuda-static
- magma-cuda-static.test
- magma-cuda.test
- nvidia-optical-flow-sdk
- nvtopPackages.full
- nvtopPackages.nvidia
- python311Packages.bitsandbytes
- python311Packages.bitsandbytes.dist
- python311Packages.encodec
- python311Packages.encodec.dist
- python311Packages.jaxlibWithCuda
- python311Packages.jaxlibWithCuda.dist
- python311Packages.numbaWithCuda
- python311Packages.numbaWithCuda.dist
- python311Packages.openai-triton-bin
- python311Packages.openai-triton-bin.dist
- python311Packages.openai-triton-cuda
- python311Packages.openai-triton-cuda.dist
- python311Packages.pycuda
- python311Packages.pycuda.dist
- python311Packages.pyrealsense2WithCuda
- python311Packages.pyrealsense2WithCuda.dev
- python311Packages.tensorflowWithCuda
- python311Packages.tensorflowWithCuda.dist
- python311Packages.torchWithCuda
- python311Packages.torchWithCuda.cxxdev
- python311Packages.torchWithCuda.dev
- python311Packages.torchWithCuda.dist
- python311Packages.torchWithCuda.lib
- python311Packages.torchaudio-bin
- python311Packages.torchaudio-bin.dist
- python311Packages.torchvision-bin
- python311Packages.torchvision-bin.dist
- python312Packages.bitsandbytes
- python312Packages.bitsandbytes.dist
- python312Packages.jaxlibWithCuda
- python312Packages.jaxlibWithCuda.dist
- python312Packages.numbaWithCuda
- python312Packages.numbaWithCuda.dist
- python312Packages.openai-triton-cuda
- python312Packages.openai-triton-cuda.dist
- python312Packages.pycuda
- python312Packages.pycuda.dist
- python312Packages.pyrealsense2WithCuda
- python312Packages.pyrealsense2WithCuda.dev
- python312Packages.torchWithCuda
- python312Packages.torchWithCuda.cxxdev
- python312Packages.torchWithCuda.dev
- python312Packages.torchWithCuda.dist
- python312Packages.torchWithCuda.lib
- tests.cuda.cudaPackages_10_0.saxpy
- tests.cuda.cudaPackages_10_1.saxpy
- tests.cuda.cudaPackages_11_0.saxpy
- tests.cuda.cudaPackages_11_1.saxpy
- tests.cuda.cudaPackages_11_2.saxpy
- tests.cuda.cudaPackages_11_3.saxpy
- tests.cuda.cudaPackages_11_4.saxpy
- tests.cuda.cudaPackages_11_5.saxpy
- tests.cuda.cudaPackages_11_6.saxpy
- tests.cuda.cudaPackages_11_7.saxpy
- tests.cuda.cudaPackages_12_0.saxpy
- tests.cuda.cudaPackages_12_1.saxpy
- tests.cuda.cudaPackages_12_3.saxpy
- xgboostWithCuda
- xpraWithNvenc
- xpraWithNvenc.dist

### :white_check_mark: Non-CUDA

Result of `nixpkgs-review pr 301416 --extra-nixpkgs-config '{
    allowUnfree = true;
    allowBroken = false;
    checkMeta = true;
    cudaSupport = false;
    cudaCapabilities = [ ];
  }'` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  310 packages marked as broken and skipped:

- caffeWithCuda
- caffeWithCuda.bin
- colmapWithCuda
- cudaPackages.cuda-samples
- cudaPackages.cudnn_7_4
- cudaPackages.cudnn_7_4.dev
- cudaPackages.cudnn_7_4.lib
- cudaPackages.cudnn_7_4.static
- cudaPackages.cudnn_7_6
- cudaPackages.cudnn_7_6.dev
- cudaPackages.cudnn_7_6.lib
- cudaPackages.cudnn_7_6.static
- cudaPackages.cudnn_8_0
- cudaPackages.cudnn_8_0.dev
- cudaPackages.cudnn_8_0.lib
- cudaPackages.cudnn_8_0.static
- cudaPackages.cudnn_8_1
- cudaPackages.cudnn_8_1.dev
- cudaPackages.cudnn_8_1.lib
- cudaPackages.cudnn_8_1.static
- cudaPackages.cudnn_8_2
- cudaPackages.cudnn_8_2.dev
- cudaPackages.cudnn_8_2.lib
- cudaPackages.cudnn_8_2.static
- cudaPackages.cudnn_8_3
- cudaPackages.cudnn_8_3.dev
- cudaPackages.cudnn_8_3.lib
- cudaPackages.cudnn_8_3.static
- cudaPackages.cudnn_8_4
- cudaPackages.cudnn_8_4.dev
- cudaPackages.cudnn_8_4.lib
- cudaPackages.cudnn_8_4.static
- cudaPackages.cudnn_8_5
- cudaPackages.cudnn_8_5.dev
- cudaPackages.cudnn_8_5.lib
- cudaPackages.cudnn_8_5.static
- cudaPackages.cudnn_8_6
- cudaPackages.cudnn_8_6.dev
- cudaPackages.cudnn_8_6.lib
- cudaPackages.cudnn_8_6.static
- cudaPackages.cudnn_8_7
- cudaPackages.cudnn_8_7.dev
- cudaPackages.cudnn_8_7.lib
- cudaPackages.cudnn_8_7.static
- cudaPackages.cudnn_8_8
- cudaPackages.cudnn_8_8.dev
- cudaPackages.cudnn_8_8.lib
- cudaPackages.cudnn_8_8.static
- cudaPackages.nccl-tests
- cudaPackages.nvidia_driver
- cudaPackages.nvidia_driver.bin
- cudaPackages.nvidia_driver.lib
- cudaPackages.tensorrt
- cudaPackages.tensorrt.bin
- cudaPackages.tensorrt.dev
- cudaPackages.tensorrt.lib
- cudaPackages.tensorrt.python
- cudaPackages.tensorrt.sample
- cudaPackages.tensorrt.static
- cudaPackages.tensorrt_8_0
- cudaPackages.tensorrt_8_0.bin
- cudaPackages.tensorrt_8_0.dev
- cudaPackages.tensorrt_8_0.lib
- cudaPackages.tensorrt_8_0.python
- cudaPackages.tensorrt_8_0.sample
- cudaPackages.tensorrt_8_0.static
- cudaPackages.tensorrt_8_2
- cudaPackages.tensorrt_8_2.bin
- cudaPackages.tensorrt_8_2.dev
- cudaPackages.tensorrt_8_2.lib
- cudaPackages.tensorrt_8_2.python
- cudaPackages.tensorrt_8_2.sample
- cudaPackages.tensorrt_8_2.static
- cudaPackages.tensorrt_8_4
- cudaPackages.tensorrt_8_4.bin
- cudaPackages.tensorrt_8_4.dev
- cudaPackages.tensorrt_8_4.lib
- cudaPackages.tensorrt_8_4.python
- cudaPackages.tensorrt_8_4.sample
- cudaPackages.tensorrt_8_4.static
- cudaPackages.tensorrt_8_5
- cudaPackages.tensorrt_8_5.bin
- cudaPackages.tensorrt_8_5.dev
- cudaPackages.tensorrt_8_5.lib
- cudaPackages.tensorrt_8_5.python
- cudaPackages.tensorrt_8_5.sample
- cudaPackages.tensorrt_8_5.static
- cudaPackages.tensorrt_8_6
- cudaPackages.tensorrt_8_6.bin
- cudaPackages.tensorrt_8_6.dev
- cudaPackages.tensorrt_8_6.lib
- cudaPackages.tensorrt_8_6.python
- cudaPackages.tensorrt_8_6.sample
- cudaPackages.tensorrt_8_6.static
- cudaPackagesGoogle.cuda-samples
- cudaPackagesGoogle.cudnn_7_4
- cudaPackagesGoogle.cudnn_7_4.dev
- cudaPackagesGoogle.cudnn_7_4.lib
- cudaPackagesGoogle.cudnn_7_4.static
- cudaPackagesGoogle.cudnn_7_6
- cudaPackagesGoogle.cudnn_7_6.dev
- cudaPackagesGoogle.cudnn_7_6.lib
- cudaPackagesGoogle.cudnn_7_6.static
- cudaPackagesGoogle.cudnn_8_0
- cudaPackagesGoogle.cudnn_8_0.dev
- cudaPackagesGoogle.cudnn_8_0.lib
- cudaPackagesGoogle.cudnn_8_0.static
- cudaPackagesGoogle.cudnn_8_1
- cudaPackagesGoogle.cudnn_8_1.dev
- cudaPackagesGoogle.cudnn_8_1.lib
- cudaPackagesGoogle.cudnn_8_1.static
- cudaPackagesGoogle.cudnn_8_2
- cudaPackagesGoogle.cudnn_8_2.dev
- cudaPackagesGoogle.cudnn_8_2.lib
- cudaPackagesGoogle.cudnn_8_2.static
- cudaPackagesGoogle.cudnn_8_3
- cudaPackagesGoogle.cudnn_8_3.dev
- cudaPackagesGoogle.cudnn_8_3.lib
- cudaPackagesGoogle.cudnn_8_3.static
- cudaPackagesGoogle.cudnn_8_4
- cudaPackagesGoogle.cudnn_8_4.dev
- cudaPackagesGoogle.cudnn_8_4.lib
- cudaPackagesGoogle.cudnn_8_4.static
- cudaPackagesGoogle.cudnn_8_5
- cudaPackagesGoogle.cudnn_8_5.dev
- cudaPackagesGoogle.cudnn_8_5.lib
- cudaPackagesGoogle.cudnn_8_5.static
- cudaPackagesGoogle.nccl-tests
- cudaPackagesGoogle.nvidia_driver
- cudaPackagesGoogle.nvidia_driver.bin
- cudaPackagesGoogle.nvidia_driver.lib
- cudaPackagesGoogle.tensorrt_8_0
- cudaPackagesGoogle.tensorrt_8_0.bin
- cudaPackagesGoogle.tensorrt_8_0.dev
- cudaPackagesGoogle.tensorrt_8_0.lib
- cudaPackagesGoogle.tensorrt_8_0.python
- cudaPackagesGoogle.tensorrt_8_0.sample
- cudaPackagesGoogle.tensorrt_8_0.static
- cudaPackagesGoogle.tensorrt_8_2
- cudaPackagesGoogle.tensorrt_8_2.bin
- cudaPackagesGoogle.tensorrt_8_2.dev
- cudaPackagesGoogle.tensorrt_8_2.lib
- cudaPackagesGoogle.tensorrt_8_2.python
- cudaPackagesGoogle.tensorrt_8_2.sample
- cudaPackagesGoogle.tensorrt_8_2.static
- cudaPackagesGoogle.tensorrt_8_4
- cudaPackagesGoogle.tensorrt_8_4.bin
- cudaPackagesGoogle.tensorrt_8_4.dev
- cudaPackagesGoogle.tensorrt_8_4.lib
- cudaPackagesGoogle.tensorrt_8_4.python
- cudaPackagesGoogle.tensorrt_8_4.sample
- cudaPackagesGoogle.tensorrt_8_4.static
- cudaPackagesGoogle.tensorrt_8_5
- cudaPackagesGoogle.tensorrt_8_5.bin
- cudaPackagesGoogle.tensorrt_8_5.dev
- cudaPackagesGoogle.tensorrt_8_5.lib
- cudaPackagesGoogle.tensorrt_8_5.python
- cudaPackagesGoogle.tensorrt_8_5.sample
- cudaPackagesGoogle.tensorrt_8_5.static
- cudaPackages_10.cuda-samples
- cudaPackages_10.cudnn_7_4
- cudaPackages_10.cudnn_7_4.dev
- cudaPackages_10.cudnn_7_4.lib
- cudaPackages_10.cudnn_7_4.static
- cudaPackages_10.cudnn_8_8
- cudaPackages_10.cudnn_8_8.dev
- cudaPackages_10.cudnn_8_8.lib
- cudaPackages_10.cudnn_8_8.static
- cudaPackages_10.cudnn_8_9
- cudaPackages_10.cudnn_8_9.dev
- cudaPackages_10.cudnn_8_9.lib
- cudaPackages_10.cudnn_8_9.static
- cudaPackages_10.nccl-tests
- cudaPackages_10.tensorrt
- cudaPackages_10.tensorrt.bin
- cudaPackages_10.tensorrt.dev
- cudaPackages_10.tensorrt.lib
- cudaPackages_10.tensorrt.python
- cudaPackages_10.tensorrt.sample
- cudaPackages_10.tensorrt.static
- cudaPackages_10.tensorrt_8_0
- cudaPackages_10.tensorrt_8_0.bin
- cudaPackages_10.tensorrt_8_0.dev
- cudaPackages_10.tensorrt_8_0.lib
- cudaPackages_10.tensorrt_8_0.python
- cudaPackages_10.tensorrt_8_0.sample
- cudaPackages_10.tensorrt_8_0.static
- cudaPackages_10.tensorrt_8_2
- cudaPackages_10.tensorrt_8_2.bin
- cudaPackages_10.tensorrt_8_2.dev
- cudaPackages_10.tensorrt_8_2.lib
- cudaPackages_10.tensorrt_8_2.python
- cudaPackages_10.tensorrt_8_2.sample
- cudaPackages_10.tensorrt_8_2.static
- cudaPackages_10.tensorrt_8_4
- cudaPackages_10.tensorrt_8_4.bin
- cudaPackages_10.tensorrt_8_4.dev
- cudaPackages_10.tensorrt_8_4.lib
- cudaPackages_10.tensorrt_8_4.python
- cudaPackages_10.tensorrt_8_4.sample
- cudaPackages_10.tensorrt_8_4.static
- cudaPackages_10.tensorrt_8_5
- cudaPackages_10.tensorrt_8_5.bin
- cudaPackages_10.tensorrt_8_5.dev
- cudaPackages_10.tensorrt_8_5.lib
- cudaPackages_10.tensorrt_8_5.python
- cudaPackages_10.tensorrt_8_5.sample
- cudaPackages_10.tensorrt_8_5.static
- cudaPackages_10.tensorrt_8_6
- cudaPackages_10.tensorrt_8_6.bin
- cudaPackages_10.tensorrt_8_6.dev
- cudaPackages_10.tensorrt_8_6.lib
- cudaPackages_10.tensorrt_8_6.python
- cudaPackages_10.tensorrt_8_6.sample
- cudaPackages_10.tensorrt_8_6.static
- cudaPackages_11.cuda-samples
- cudaPackages_11.cudnn_7_4
- cudaPackages_11.cudnn_7_4.dev
- cudaPackages_11.cudnn_7_4.lib
- cudaPackages_11.cudnn_7_4.static
- cudaPackages_11.cudnn_7_6
- cudaPackages_11.cudnn_7_6.dev
- cudaPackages_11.cudnn_7_6.lib
- cudaPackages_11.cudnn_7_6.static
- cudaPackages_11.cudnn_8_0
- cudaPackages_11.cudnn_8_0.dev
- cudaPackages_11.cudnn_8_0.lib
- cudaPackages_11.cudnn_8_0.static
- cudaPackages_11.cudnn_8_1
- cudaPackages_11.cudnn_8_1.dev
- cudaPackages_11.cudnn_8_1.lib
- cudaPackages_11.cudnn_8_1.static
- cudaPackages_11.cudnn_8_2
- cudaPackages_11.cudnn_8_2.dev
- cudaPackages_11.cudnn_8_2.lib
- cudaPackages_11.cudnn_8_2.static
- cudaPackages_11.cudnn_8_3
- cudaPackages_11.cudnn_8_3.dev
- cudaPackages_11.cudnn_8_3.lib
- cudaPackages_11.cudnn_8_3.static
- cudaPackages_11.cudnn_8_4
- cudaPackages_11.cudnn_8_4.dev
- cudaPackages_11.cudnn_8_4.lib
- cudaPackages_11.cudnn_8_4.static
- cudaPackages_11.cudnn_8_5
- cudaPackages_11.cudnn_8_5.dev
- cudaPackages_11.cudnn_8_5.lib
- cudaPackages_11.cudnn_8_5.static
- cudaPackages_11.nccl-tests
- cudaPackages_11.nvidia_driver
- cudaPackages_11.nvidia_driver.bin
- cudaPackages_11.nvidia_driver.lib
- cudaPackages_11.tensorrt_8_0
- cudaPackages_11.tensorrt_8_0.bin
- cudaPackages_11.tensorrt_8_0.dev
- cudaPackages_11.tensorrt_8_0.lib
- cudaPackages_11.tensorrt_8_0.python
- cudaPackages_11.tensorrt_8_0.sample
- cudaPackages_11.tensorrt_8_0.static
- cudaPackages_11.tensorrt_8_2
- cudaPackages_11.tensorrt_8_2.bin
- cudaPackages_11.tensorrt_8_2.dev
- cudaPackages_11.tensorrt_8_2.lib
- cudaPackages_11.tensorrt_8_2.python
- cudaPackages_11.tensorrt_8_2.sample
- cudaPackages_11.tensorrt_8_2.static
- cudaPackages_11.tensorrt_8_4
- cudaPackages_11.tensorrt_8_4.bin
- cudaPackages_11.tensorrt_8_4.dev
- cudaPackages_11.tensorrt_8_4.lib
- cudaPackages_11.tensorrt_8_4.python
- cudaPackages_11.tensorrt_8_4.sample
- cudaPackages_11.tensorrt_8_4.static
- cudaPackages_11.tensorrt_8_5
- cudaPackages_11.tensorrt_8_5.bin
- cudaPackages_11.tensorrt_8_5.dev
- cudaPackages_11.tensorrt_8_5.lib
- cudaPackages_11.tensorrt_8_5.python
- cudaPackages_11.tensorrt_8_5.sample
- cudaPackages_11.tensorrt_8_5.static
- katagoTensorRT
- python311Packages.caffeWithCuda
- python311Packages.caffeWithCuda.bin
- python311Packages.openllm
- python311Packages.openllm.dist
- python311Packages.theanoWithCuda
- python311Packages.theanoWithCuda.dist
- tests.cuda.cudaPackages.cuda-samples
- tests.cuda.cudaPackagesGoogle.cuda-samples
- tests.cuda.cudaPackages_10.cuda-samples
- tests.cuda.cudaPackages_10_0.cuda-samples
- tests.cuda.cudaPackages_10_1.cuda-samples
- tests.cuda.cudaPackages_10_2.cuda-samples
- tests.cuda.cudaPackages_11.cuda-samples
- tests.cuda.cudaPackages_11_0.cuda-samples
- tests.cuda.cudaPackages_11_1.cuda-samples
- tests.cuda.cudaPackages_11_2.cuda-samples
- tests.cuda.cudaPackages_11_3.cuda-samples
- tests.cuda.cudaPackages_11_4.cuda-samples
- tests.cuda.cudaPackages_11_5.cuda-samples
- tests.cuda.cudaPackages_11_6.cuda-samples
- tests.cuda.cudaPackages_11_8.cuda-samples
- tests.cuda.cudaPackages_12.cuda-samples
- tests.cuda.cudaPackages_12_0.cuda-samples
- tests.cuda.cudaPackages_12_1.cuda-samples
- tests.cuda.cudaPackages_12_2.cuda-samples
- tests.cuda.cudaPackages_12_3.cuda-samples
- truecrack-cuda
- tts
- tts.dist

  27 packages failed to build:

- cudaPackages.cutensor_1_3 (cudaPackages.cutensor_1_3.dev ,cudaPackages.cutensor_1_3.lib ,cudaPackages.cutensor_1_3.static)
- cudaPackages.cutensor_1_4 (cudaPackages.cutensor_1_4.dev ,cudaPackages.cutensor_1_4.lib ,cudaPackages.cutensor_1_4.static)
- cudaPackages.cutensor_1_5 (cudaPackages.cutensor_1_5.dev ,cudaPackages.cutensor_1_5.lib ,cudaPackages.cutensor_1_5.static)
- cudaPackages.nsight_compute (cudaPackages.nsight_compute.bin)
- cudaPackages.nsight_systems (cudaPackages.nsight_systems.bin)
- cudaPackages_11.nsight_systems (cudaPackagesGoogle.nsight_systems ,cudaPackages_11.nsight_systems.bin)
- cudaPackages_11.tensorrt (cudaPackagesGoogle.tensorrt ,cudaPackages_11.tensorrt.bin ,cudaPackages_11.tensorrt.dev ,cudaPackages_11.tensorrt.lib ,cudaPackages_11.tensorrt.python ,cudaPackages_11.tensorrt.sample ,cudaPackages_11.tensorrt.static ,cudaPackages_11.tensorrt_8_6 ,cudaPackages_11.tensorrt_8_6.bin ,cudaPackages_11.tensorrt_8_6.dev ,cudaPackages_11.tensorrt_8_6.lib ,cudaPackages_11.tensorrt_8_6.python ,cudaPackages_11.tensorrt_8_6.sample ,cudaPackages_11.tensorrt_8_6.static)
- cudaPackages_10.nccl
- cudaPackages_10.nccl.dev
- dcgm
- katagoWithCuda
- mathematica-cuda
- mathematica-webdoc-cuda
- prometheus-dcgm-exporter
- python311Packages.cupy
- python311Packages.cupy.dist
- python311Packages.tensorrt
- python311Packages.tensorrt.dist
- python311Packages.tiny-cuda-nn
- python312Packages.cupy
- python312Packages.cupy.dist
- python312Packages.tensorflowWithCuda
- python312Packages.tensorflowWithCuda.dist
- python312Packages.tensorrt
- python312Packages.tensorrt.dist
- python312Packages.tiny-cuda-nn
- tiny-cuda-nn

  189 packages built:

- caffe
- caffe.bin
- cudaPackages.cuda_cccl (cudaPackages.cuda_cccl.dev)
- cudaPackages.cuda_cudart (cudaPackages.cuda_cudart.dev ,cudaPackages.cuda_cudart.lib ,cudaPackages.cuda_cudart.static ,cudaPackages.cuda_cudart.stubs)
- cudaPackages.cuda_cuobjdump (cudaPackages.cuda_cuobjdump.bin)
- cudaPackages.cuda_cupti (cudaPackages.cuda_cupti.dev ,cudaPackages.cuda_cupti.lib ,cudaPackages.cuda_cupti.sample ,cudaPackages.cuda_cupti.static)
- cudaPackages.cuda_cuxxfilt (cudaPackages.cuda_cuxxfilt.bin ,cudaPackages.cuda_cuxxfilt.dev ,cudaPackages.cuda_cuxxfilt.static)
- cudaPackages.cuda_demo_suite
- cudaPackages.cuda_documentation
- cudaPackages.cuda_gdb (cudaPackages.cuda_gdb.bin)
- cudaPackages.cuda_nsight (cudaPackages.cuda_nsight.bin)
- cudaPackages.cuda_nvcc (cudaPackages.cuda_nvcc.bin ,cudaPackages.cuda_nvcc.dev ,cudaPackages.cuda_nvcc.static)
- cudaPackages.cuda_nvdisasm (cudaPackages.cuda_nvdisasm.bin)
- cudaPackages.cuda_nvml_dev (cudaPackages.cuda_nvml_dev.dev ,cudaPackages.cuda_nvml_dev.lib)
- cudaPackages.cuda_nvprof (cudaPackages.cuda_nvprof.bin ,cudaPackages.cuda_nvprof.lib)
- cudaPackages.cuda_nvprune (cudaPackages.cuda_nvprune.bin)
- cudaPackages.cuda_nvrtc (cudaPackages.cuda_nvrtc.dev ,cudaPackages.cuda_nvrtc.lib ,cudaPackages.cuda_nvrtc.static)
- cudaPackages.cuda_nvtx (cudaPackages.cuda_nvtx.dev ,cudaPackages.cuda_nvtx.lib)
- cudaPackages.cuda_nvvp (cudaPackages.cuda_nvvp.bin)
- cudaPackages.cuda_opencl (cudaPackages.cuda_opencl.dev ,cudaPackages.cuda_opencl.lib)
- cudaPackages.cuda_profiler_api (cudaPackages.cuda_profiler_api.dev)
- cudaPackages.cuda_sanitizer_api (cudaPackages.cuda_sanitizer_api.bin)
- cudatoolkit (cudaPackages.cudatoolkit)
- cudatoolkit.doc (cudaPackages.cudatoolkit.doc)
- cudatoolkit.lib (cudaPackages.cudatoolkit.lib)
- cudaPackages.cudnn (cudaPackages.cudnn.dev ,cudaPackages.cudnn.lib ,cudaPackages.cudnn.static ,cudaPackages.cudnn_8_9 ,cudaPackages.cudnn_8_9.dev ,cudaPackages.cudnn_8_9.lib ,cudaPackages.cudnn_8_9.static)
- cudaPackages.cutensor (cudaPackages.cutensor.dev ,cudaPackages.cutensor.lib ,cudaPackages.cutensor.static ,cudaPackages.cutensor_1_7 ,cudaPackages.cutensor_1_7.dev ,cudaPackages.cutensor_1_7.lib ,cudaPackages.cutensor_1_7.static)
- cudaPackages.cutensor_1_6 (cudaPackages.cutensor_1_6.dev ,cudaPackages.cutensor_1_6.lib ,cudaPackages.cutensor_1_6.static)
- cudaPackages.fabricmanager (cudaPackages.fabricmanager.bin ,cudaPackages.fabricmanager.dev ,cudaPackages.fabricmanager.lib)
- cudaPackages.libcublas (cudaPackages.libcublas.dev ,cudaPackages.libcublas.lib ,cudaPackages.libcublas.static)
- cudaPackages.libcufft (cudaPackages.libcufft.dev ,cudaPackages.libcufft.lib ,cudaPackages.libcufft.static)
- cudaPackages.libcufile (cudaPackages.libcufile.dev ,cudaPackages.libcufile.lib ,cudaPackages.libcufile.sample ,cudaPackages.libcufile.static)
- cudaPackages.libcurand (cudaPackages.libcurand.dev ,cudaPackages.libcurand.lib ,cudaPackages.libcurand.static)
- cudaPackages.libcusolver (cudaPackages.libcusolver.dev ,cudaPackages.libcusolver.lib ,cudaPackages.libcusolver.static)
- cudaPackages.libcusparse (cudaPackages.libcusparse.dev ,cudaPackages.libcusparse.lib ,cudaPackages.libcusparse.static)
- cudaPackages.libnpp (cudaPackages.libnpp.dev ,cudaPackages.libnpp.lib ,cudaPackages.libnpp.static)
- cudaPackages.libnvidia_nscq (cudaPackages.libnvidia_nscq.lib)
- cudaPackages.libnvjitlink (cudaPackages.libnvjitlink.dev ,cudaPackages.libnvjitlink.lib ,cudaPackages.libnvjitlink.static)
- cudaPackages.libnvjpeg (cudaPackages.libnvjpeg.dev ,cudaPackages.libnvjpeg.lib ,cudaPackages.libnvjpeg.static)
- cudaPackages.markForCudatoolkitRootHook (cudaPackagesGoogle.markForCudatoolkitRootHook ,cudaPackages_10.markForCudatoolkitRootHook ,cudaPackages_11.markForCudatoolkitRootHook)
- cudaPackages.nccl
- cudaPackages.nccl.dev
- cudaPackages.nvidia_fs
- cudaPackages.saxpy (tests.cuda.cudaPackages.saxpy ,tests.cuda.cudaPackages_12.saxpy ,tests.cuda.cudaPackages_12_2.saxpy)
- cudaPackages.setupCudaHook
- cudaPackages_11.cuda_cccl (cudaPackagesGoogle.cuda_cccl ,cudaPackages_11.cuda_cccl.dev)
- cudaPackages_11.cuda_cudart (cudaPackagesGoogle.cuda_cudart ,cudaPackages_11.cuda_cudart.dev ,cudaPackages_11.cuda_cudart.lib ,cudaPackages_11.cuda_cudart.static ,cudaPackages_11.cuda_cudart.stubs)
- cudaPackages_11.cuda_cuobjdump (cudaPackagesGoogle.cuda_cuobjdump ,cudaPackages_11.cuda_cuobjdump.bin)
- cudaPackages_11.cuda_cupti (cudaPackagesGoogle.cuda_cupti ,cudaPackages_11.cuda_cupti.dev ,cudaPackages_11.cuda_cupti.lib ,cudaPackages_11.cuda_cupti.sample ,cudaPackages_11.cuda_cupti.static)
- cudaPackages_11.cuda_cuxxfilt (cudaPackagesGoogle.cuda_cuxxfilt ,cudaPackages_11.cuda_cuxxfilt.bin ,cudaPackages_11.cuda_cuxxfilt.dev ,cudaPackages_11.cuda_cuxxfilt.static)
- cudaPackages_11.cuda_demo_suite (cudaPackagesGoogle.cuda_demo_suite)
- cudaPackages_11.cuda_documentation (cudaPackagesGoogle.cuda_documentation)
- cudaPackages_11.cuda_gdb (cudaPackagesGoogle.cuda_gdb ,cudaPackages_11.cuda_gdb.bin)
- cudaPackages_11.cuda_memcheck (cudaPackagesGoogle.cuda_memcheck ,cudaPackages_11.cuda_memcheck.bin)
- cudaPackages_11.cuda_nsight (cudaPackagesGoogle.cuda_nsight ,cudaPackages_11.cuda_nsight.bin)
- cudaPackages_11.cuda_nvcc (cudaPackagesGoogle.cuda_nvcc ,cudaPackages_11.cuda_nvcc.bin ,cudaPackages_11.cuda_nvcc.dev ,cudaPackages_11.cuda_nvcc.static)
- cudaPackages_11.cuda_nvdisasm (cudaPackagesGoogle.cuda_nvdisasm ,cudaPackages_11.cuda_nvdisasm.bin)
- cudaPackages_11.cuda_nvml_dev (cudaPackagesGoogle.cuda_nvml_dev ,cudaPackages_11.cuda_nvml_dev.dev ,cudaPackages_11.cuda_nvml_dev.lib)
- cudaPackages_11.cuda_nvprof (cudaPackagesGoogle.cuda_nvprof ,cudaPackages_11.cuda_nvprof.bin ,cudaPackages_11.cuda_nvprof.lib)
- cudaPackages_11.cuda_nvprune (cudaPackagesGoogle.cuda_nvprune ,cudaPackages_11.cuda_nvprune.bin)
- cudaPackages_11.cuda_nvrtc (cudaPackagesGoogle.cuda_nvrtc ,cudaPackages_11.cuda_nvrtc.dev ,cudaPackages_11.cuda_nvrtc.lib ,cudaPackages_11.cuda_nvrtc.static)
- cudaPackages_11.cuda_nvtx (cudaPackagesGoogle.cuda_nvtx ,cudaPackages_11.cuda_nvtx.dev ,cudaPackages_11.cuda_nvtx.lib)
- cudaPackages_11.cuda_nvvp (cudaPackagesGoogle.cuda_nvvp ,cudaPackages_11.cuda_nvvp.bin)
- cudaPackages_11.cuda_profiler_api (cudaPackagesGoogle.cuda_profiler_api ,cudaPackages_11.cuda_profiler_api.dev)
- cudaPackages_11.cuda_sanitizer_api (cudaPackagesGoogle.cuda_sanitizer_api ,cudaPackages_11.cuda_sanitizer_api.bin)
- cudatoolkit_11 (cudaPackages_11.cudatoolkit)
- cudatoolkit_11.doc (cudaPackages_11.cudatoolkit.doc)
- cudatoolkit_11.lib (cudaPackages_11.cudatoolkit.lib)
- cudaPackages_11.cudnn (cudaPackagesGoogle.cudnn ,cudaPackages_11.cudnn.dev ,cudaPackages_11.cudnn.lib ,cudaPackages_11.cudnn.static ,cudaPackages_11.cudnn_8_9 ,cudaPackages_11.cudnn_8_9.dev ,cudaPackages_11.cudnn_8_9.lib ,cudaPackages_11.cudnn_8_9.static)
- cudaPackages_11.cudnn_8_6 (cudaPackagesGoogle.cudnn_8_6 ,cudaPackages_11.cudnn_8_6.dev ,cudaPackages_11.cudnn_8_6.lib ,cudaPackages_11.cudnn_8_6.static)
- cudaPackages_11.cudnn_8_7 (cudaPackagesGoogle.cudnn_8_7 ,cudaPackages_11.cudnn_8_7.dev ,cudaPackages_11.cudnn_8_7.lib ,cudaPackages_11.cudnn_8_7.static)
- cudaPackages_11.cudnn_8_8 (cudaPackagesGoogle.cudnn_8_8 ,cudaPackages_11.cudnn_8_8.dev ,cudaPackages_11.cudnn_8_8.lib ,cudaPackages_11.cudnn_8_8.static)
- cudaPackages_11.cutensor (cudaPackagesGoogle.cutensor ,cudaPackages_11.cutensor.dev ,cudaPackages_11.cutensor.lib ,cudaPackages_11.cutensor.static ,cudaPackages_11.cutensor_1_7 ,cudaPackages_11.cutensor_1_7.dev ,cudaPackages_11.cutensor_1_7.lib ,cudaPackages_11.cutensor_1_7.static)
- cudaPackages_11.cutensor_1_3 (cudaPackagesGoogle.cutensor_1_3 ,cudaPackages_11.cutensor_1_3.dev ,cudaPackages_11.cutensor_1_3.lib ,cudaPackages_11.cutensor_1_3.static)
- cudaPackages_11.cutensor_1_4 (cudaPackagesGoogle.cutensor_1_4 ,cudaPackages_11.cutensor_1_4.dev ,cudaPackages_11.cutensor_1_4.lib ,cudaPackages_11.cutensor_1_4.static)
- cudaPackages_11.cutensor_1_5 (cudaPackagesGoogle.cutensor_1_5 ,cudaPackages_11.cutensor_1_5.dev ,cudaPackages_11.cutensor_1_5.lib ,cudaPackages_11.cutensor_1_5.static)
- cudaPackages_11.cutensor_1_6 (cudaPackagesGoogle.cutensor_1_6 ,cudaPackages_11.cutensor_1_6.dev ,cudaPackages_11.cutensor_1_6.lib ,cudaPackages_11.cutensor_1_6.static)
- cudaPackages_11.fabricmanager (cudaPackagesGoogle.fabricmanager ,cudaPackages_11.fabricmanager.bin ,cudaPackages_11.fabricmanager.dev ,cudaPackages_11.fabricmanager.lib)
- cudaPackages_11.libcublas (cudaPackagesGoogle.libcublas ,cudaPackages_11.libcublas.dev ,cudaPackages_11.libcublas.lib ,cudaPackages_11.libcublas.static)
- cudaPackages_11.libcufft (cudaPackagesGoogle.libcufft ,cudaPackages_11.libcufft.dev ,cudaPackages_11.libcufft.lib ,cudaPackages_11.libcufft.static)
- cudaPackages_11.libcufile (cudaPackagesGoogle.libcufile ,cudaPackages_11.libcufile.dev ,cudaPackages_11.libcufile.lib ,cudaPackages_11.libcufile.sample ,cudaPackages_11.libcufile.static)
- cudaPackages_11.libcurand (cudaPackagesGoogle.libcurand ,cudaPackages_11.libcurand.dev ,cudaPackages_11.libcurand.lib ,cudaPackages_11.libcurand.static)
- cudaPackages_11.libcusolver (cudaPackagesGoogle.libcusolver ,cudaPackages_11.libcusolver.dev ,cudaPackages_11.libcusolver.lib ,cudaPackages_11.libcusolver.static)
- cudaPackages_11.libcusparse (cudaPackagesGoogle.libcusparse ,cudaPackages_11.libcusparse.dev ,cudaPackages_11.libcusparse.lib ,cudaPackages_11.libcusparse.static)
- cudaPackages_11.libnpp (cudaPackagesGoogle.libnpp ,cudaPackages_11.libnpp.dev ,cudaPackages_11.libnpp.lib ,cudaPackages_11.libnpp.static)
- cudaPackages_11.libnvidia_nscq (cudaPackagesGoogle.libnvidia_nscq ,cudaPackages_11.libnvidia_nscq.lib)
- cudaPackages_11.libnvjpeg (cudaPackagesGoogle.libnvjpeg ,cudaPackages_11.libnvjpeg.dev ,cudaPackages_11.libnvjpeg.lib ,cudaPackages_11.libnvjpeg.static)
- cudaPackages_11.nccl (cudaPackagesGoogle.nccl)
- cudaPackages_11.nccl.dev (cudaPackagesGoogle.nccl.dev)
- cudaPackages_11.nsight_compute (cudaPackagesGoogle.nsight_compute ,cudaPackages_11.nsight_compute.bin)
- cudaPackages_11.nvidia_fs (cudaPackagesGoogle.nvidia_fs)
- cudaPackages_11.saxpy (cudaPackagesGoogle.saxpy ,tests.cuda.cudaPackagesGoogle.saxpy ,tests.cuda.cudaPackages_11.saxpy ,tests.cuda.cudaPackages_11_8.saxpy)
- cudaPackages_11.setupCudaHook (cudaPackagesGoogle.setupCudaHook)
- cudaPackages_10.cudatoolkit
- cudaPackages_10.cudatoolkit.doc
- cudaPackages_10.cudatoolkit.lib
- cudaPackages_10.cudnn (cudaPackages_10.cudnn.dev ,cudaPackages_10.cudnn.lib ,cudaPackages_10.cudnn.static ,cudaPackages_10.cudnn_8_7 ,cudaPackages_10.cudnn_8_7.dev ,cudaPackages_10.cudnn_8_7.lib ,cudaPackages_10.cudnn_8_7.static)
- cudaPackages_10.cudnn_7_6 (cudaPackages_10.cudnn_7_6.dev ,cudaPackages_10.cudnn_7_6.lib ,cudaPackages_10.cudnn_7_6.static)
- cudaPackages_10.cudnn_8_0 (cudaPackages_10.cudnn_8_0.dev ,cudaPackages_10.cudnn_8_0.lib ,cudaPackages_10.cudnn_8_0.static)
- cudaPackages_10.cudnn_8_1 (cudaPackages_10.cudnn_8_1.dev ,cudaPackages_10.cudnn_8_1.lib ,cudaPackages_10.cudnn_8_1.static)
- cudaPackages_10.cudnn_8_2 (cudaPackages_10.cudnn_8_2.dev ,cudaPackages_10.cudnn_8_2.lib ,cudaPackages_10.cudnn_8_2.static)
- cudaPackages_10.cudnn_8_3 (cudaPackages_10.cudnn_8_3.dev ,cudaPackages_10.cudnn_8_3.lib ,cudaPackages_10.cudnn_8_3.static)
- cudaPackages_10.cudnn_8_4 (cudaPackages_10.cudnn_8_4.dev ,cudaPackages_10.cudnn_8_4.lib ,cudaPackages_10.cudnn_8_4.static)
- cudaPackages_10.cudnn_8_5 (cudaPackages_10.cudnn_8_5.dev ,cudaPackages_10.cudnn_8_5.lib ,cudaPackages_10.cudnn_8_5.static)
- cudaPackages_10.cudnn_8_6 (cudaPackages_10.cudnn_8_6.dev ,cudaPackages_10.cudnn_8_6.lib ,cudaPackages_10.cudnn_8_6.static)
- cudaPackages_10.cutensor (cudaPackages_10.cutensor.dev ,cudaPackages_10.cutensor.lib ,cudaPackages_10.cutensor.static ,cudaPackages_10.cutensor_1_7 ,cudaPackages_10.cutensor_1_7.dev ,cudaPackages_10.cutensor_1_7.lib ,cudaPackages_10.cutensor_1_7.static)
- cudaPackages_10.cutensor_1_3 (cudaPackages_10.cutensor_1_3.dev ,cudaPackages_10.cutensor_1_3.lib ,cudaPackages_10.cutensor_1_3.static)
- cudaPackages_10.cutensor_1_4 (cudaPackages_10.cutensor_1_4.dev ,cudaPackages_10.cutensor_1_4.lib ,cudaPackages_10.cutensor_1_4.static)
- cudaPackages_10.cutensor_1_5 (cudaPackages_10.cutensor_1_5.dev ,cudaPackages_10.cutensor_1_5.lib ,cudaPackages_10.cutensor_1_5.static)
- cudaPackages_10.cutensor_1_6 (cudaPackages_10.cutensor_1_6.dev ,cudaPackages_10.cutensor_1_6.lib ,cudaPackages_10.cutensor_1_6.static)
- cudaPackages_10.saxpy (tests.cuda.cudaPackages_10.saxpy ,tests.cuda.cudaPackages_10_2.saxpy)
- cudaPackages_10.setupCudaHook
- faissWithCuda
- faissWithCuda.demos
- gpu-burn
- gromacsCudaMpi
- gromacsCudaMpi.dev
- gromacsCudaMpi.man
- librealsenseWithCuda
- librealsenseWithCuda.dev
- magma-cuda
- magma-cuda-static
- magma-cuda-static.test
- magma-cuda.test
- nvidia-optical-flow-sdk
- nvtopPackages.full
- nvtopPackages.nvidia
- python311Packages.bitsandbytes
- python311Packages.bitsandbytes.dist
- python311Packages.caffe
- python311Packages.caffe.bin
- python311Packages.encodec
- python311Packages.encodec.dist
- python311Packages.jaxlibWithCuda
- python311Packages.jaxlibWithCuda.dist
- python311Packages.numbaWithCuda
- python311Packages.numbaWithCuda.dist
- python311Packages.openai-triton-bin
- python311Packages.openai-triton-bin.dist
- python311Packages.openai-triton-cuda
- python311Packages.openai-triton-cuda.dist
- python311Packages.pycuda
- python311Packages.pycuda.dist
- python311Packages.pyrealsense2WithCuda
- python311Packages.pyrealsense2WithCuda.dev
- python311Packages.tensorflowWithCuda
- python311Packages.tensorflowWithCuda.dist
- python311Packages.torchWithCuda
- python311Packages.torchWithCuda.cxxdev
- python311Packages.torchWithCuda.dev
- python311Packages.torchWithCuda.dist
- python311Packages.torchWithCuda.lib
- python311Packages.torchaudio-bin
- python311Packages.torchaudio-bin.dist
- python311Packages.torchvision-bin
- python311Packages.torchvision-bin.dist
- python312Packages.bitsandbytes
- python312Packages.bitsandbytes.dist
- python312Packages.jaxlibWithCuda
- python312Packages.jaxlibWithCuda.dist
- python312Packages.numbaWithCuda
- python312Packages.numbaWithCuda.dist
- python312Packages.openai-triton-cuda
- python312Packages.openai-triton-cuda.dist
- python312Packages.pycuda
- python312Packages.pycuda.dist
- python312Packages.pyrealsense2WithCuda
- python312Packages.pyrealsense2WithCuda.dev
- python312Packages.torchWithCuda
- python312Packages.torchWithCuda.cxxdev
- python312Packages.torchWithCuda.dev
- python312Packages.torchWithCuda.dist
- python312Packages.torchWithCuda.lib
- tests.cuda.cudaPackages_10_0.saxpy
- tests.cuda.cudaPackages_10_1.saxpy
- tests.cuda.cudaPackages_11_0.saxpy
- tests.cuda.cudaPackages_11_1.saxpy
- tests.cuda.cudaPackages_11_2.saxpy
- tests.cuda.cudaPackages_11_3.saxpy
- tests.cuda.cudaPackages_11_4.saxpy
- tests.cuda.cudaPackages_11_5.saxpy
- tests.cuda.cudaPackages_11_6.saxpy
- tests.cuda.cudaPackages_11_7.saxpy
- tests.cuda.cudaPackages_12_0.saxpy
- tests.cuda.cudaPackages_12_1.saxpy
- tests.cuda.cudaPackages_12_3.saxpy
- xgboostWithCuda
- xpraWithNvenc
- xpraWithNvenc.dist
