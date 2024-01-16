From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: __structuredAttrs works with autoPatchelf since #272752
Date: Tue, 16 Jan 2024 20:22:21 +0000
Message-ID: <281376.c1894455709@nixpkgs.nixlore.dev>
In-Reply-To: <281376@nixpkgs.nixlore.dev>
References: <281376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281376#issuecomment-1894455709
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [!Note]
>
> Template `nixpkgs-review` command:
>
> ```console
> PR=281376; \
> SYSTEM="aarch64-linux"; \
> CUDA_SUPPORT="true"; \
> CUDA_CAPABILITIES='[ "7.5" ]'; \
> nixpkgs-review pr "$PR" \
>   --system "$SYSTEM" \
>   --no-shell \
>   --checkout commit \
>   --allow aliases \
>   --build-args "--max-jobs 1" \
>   --skip-package-regex 'python3(\d){1,2}Packages\.(pytorch-pfn-extras|ffcv)' \
>   --skip-package-regex 'python3(\d){1,2}Packages\.(shap|mlflow|optuna)' \
>   --extra-nixpkgs-config "{
>     allowUnfree = true;
>     allowBroken = false;
>     cudaSupport = ${CUDA_SUPPORT:-false};
>     cudaCapabilities = ${CUDA_CAPABILITIES:-[]};
>   }"
> ```
>
> The packages `python3Packages.{pytorch-pfn-extras,shap}` are excluded because their checkPhase runs for multiple hours -- other excluded packages are dependent on these, and `nixpkgs-review` does not handle transitive dependencies, so we must find them ourselves.
>
> Template log archival command:
>
> ```bash
> PR=281376; \
> RUN_NUMBER=13; \
> SYSTEM="aarch64-linux"; \
> CUDA_CAPABILITIES="7_5"; \
> tar -cvf "$SYSTEM-cap-$CUDA_CAPABILITIES-pr-$PR-$RUN_NUMBER.tar.zst" \
>   -I "zstd -T0 --ultra -22" \
>   -C "$HOME/.cache/nixpkgs-review/pr-$PR-$RUN_NUMBER" \
>   .
> ```
>
> Logs are made available at <https://drive.google.com/drive/folders/1GgABhwa2ooKeZXMqf5He6PcyClNrE6cQ?usp=share_link>

## ✅ `aarch64-darwin`

Result of `nixpkgs-review pr 281376 --extra-nixpkgs-config '{
    allowUnfree = true;
    allowBroken = false;
    cudaSupport = false;
    cudaCapabilities = [ ];
  }'` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

## ✅ `x86_64-darwin`

Result of `nixpkgs-review pr 281376 --extra-nixpkgs-config '{
    allowUnfree = true;
    allowBroken = false;
    cudaSupport = false;
    cudaCapabilities = [ ];
  }'` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

## ✅ `aarch64-linux`

### ✅ CUDA (Jetson)

> [!Note]
> Odd that tensorflowWithCuda and torchWithCuda aren't compiling when targeting Jetson on `aarch64-linux`, but it's highly unlikely that this PR is the thing that broke them.

Result of `nixpkgs-review pr 281376 --extra-nixpkgs-config '{
    allowUnfree = true;
    allowBroken = false;
    cudaSupport = true;
    cudaCapabilities = [ "7.5" ];
  }'` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  32 packages marked as broken and skipped:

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
- dcgm
- prometheus-dcgm-exporter
- python311Packages.openllm
- python311Packages.openllm.dist
- python311Packages.tensorflowWithCuda
- python311Packages.tensorflowWithCuda.dist
- python311Packages.theanoWithCuda
- python311Packages.theanoWithCuda.dist

  27 packages failed to build:

- cudaPackages.cuda_gdb (cudaPackages.cuda_gdb.bin ,cudaPackagesGoogle.cuda_gdb ,cudaPackagesGoogle.cuda_gdb.bin ,cudaPackages_11.cuda_gdb ,cudaPackages_11.cuda_gdb.bin)
- cudaPackages.libcudla (cudaPackagesGoogle.libcudla ,cudaPackages_11.libcudla)
- cudaPackages.libcufile (cudaPackagesGoogle.libcufile ,cudaPackages_11.libcufile)
- cudaPackages.nsight_systems (cudaPackages.nsight_systems.bin ,cudaPackagesGoogle.nsight_systems ,cudaPackagesGoogle.nsight_systems.bin ,cudaPackages_11.nsight_systems ,cudaPackages_11.nsight_systems.bin)
- cudaPackages.nvidia_fs (cudaPackagesGoogle.nvidia_fs ,cudaPackages_11.nvidia_fs)
- cudaPackages_12.cuda_gdb (cudaPackages_12.cuda_gdb.bin)
- cudaPackages_12.cutensor_1_3 (cudaPackages_12.cutensor_1_3.dev ,cudaPackages_12.cutensor_1_3.lib ,cudaPackages_12.cutensor_1_3.static)
- cudaPackages_12.cutensor_1_4 (cudaPackages_12.cutensor_1_4.dev ,cudaPackages_12.cutensor_1_4.lib ,cudaPackages_12.cutensor_1_4.static)
- cudaPackages_12.cutensor_1_5 (cudaPackages_12.cutensor_1_5.dev ,cudaPackages_12.cutensor_1_5.lib ,cudaPackages_12.cutensor_1_5.static)
- cudaPackages_12.libcudla
- cudaPackages_12.libcufile
- cudaPackages_12.nsight_compute (cudaPackages_12.nsight_compute.bin)
- cudaPackages_12.nsight_systems (cudaPackages_12.nsight_systems.bin)
- cudaPackages_12.nvidia_fs
- python311Packages.bitsandbytes
- python311Packages.bitsandbytes.dist
- python311Packages.encodec
- python311Packages.encodec.dist
- python311Packages.tiny-cuda-nn
- python311Packages.torchWithCuda
- python311Packages.torchWithCuda.cxxdev
- python311Packages.torchWithCuda.dev
- python311Packages.torchWithCuda.dist
- python311Packages.torchWithCuda.lib
- python311Packages.torchaudio-bin
- python311Packages.torchaudio-bin.dist
- tiny-cuda-nn

  82 packages built:

- cudaPackages.cuda_cccl (cudaPackages.cuda_cccl.dev ,cudaPackagesGoogle.cuda_cccl ,cudaPackagesGoogle.cuda_cccl.dev ,cudaPackages_11.cuda_cccl ,cudaPackages_11.cuda_cccl.dev)
- cudaPackages.cuda_cudart (cudaPackages.cuda_cudart.dev ,cudaPackages.cuda_cudart.lib ,cudaPackages.cuda_cudart.static ,cudaPackagesGoogle.cuda_cudart ,cudaPackagesGoogle.cuda_cudart.dev ,cudaPackagesGoogle.cuda_cudart.lib ,cudaPackagesGoogle.cuda_cudart.static ,cudaPackages_11.cuda_cudart ,cudaPackages_11.cuda_cudart.dev ,cudaPackages_11.cuda_cudart.lib ,cudaPackages_11.cuda_cudart.static)
- cudaPackages.cuda_cuobjdump (cudaPackages.cuda_cuobjdump.bin ,cudaPackagesGoogle.cuda_cuobjdump ,cudaPackagesGoogle.cuda_cuobjdump.bin ,cudaPackages_11.cuda_cuobjdump ,cudaPackages_11.cuda_cuobjdump.bin)
- cudaPackages.cuda_cupti (cudaPackages.cuda_cupti.dev ,cudaPackages.cuda_cupti.lib ,cudaPackages.cuda_cupti.sample ,cudaPackagesGoogle.cuda_cupti ,cudaPackagesGoogle.cuda_cupti.dev ,cudaPackagesGoogle.cuda_cupti.lib ,cudaPackagesGoogle.cuda_cupti.sample ,cudaPackages_11.cuda_cupti ,cudaPackages_11.cuda_cupti.dev ,cudaPackages_11.cuda_cupti.lib ,cudaPackages_11.cuda_cupti.sample)
- cudaPackages.cuda_cuxxfilt (cudaPackages.cuda_cuxxfilt.bin ,cudaPackages.cuda_cuxxfilt.dev ,cudaPackages.cuda_cuxxfilt.static ,cudaPackagesGoogle.cuda_cuxxfilt ,cudaPackagesGoogle.cuda_cuxxfilt.bin ,cudaPackagesGoogle.cuda_cuxxfilt.dev ,cudaPackagesGoogle.cuda_cuxxfilt.static ,cudaPackages_11.cuda_cuxxfilt ,cudaPackages_11.cuda_cuxxfilt.bin ,cudaPackages_11.cuda_cuxxfilt.dev ,cudaPackages_11.cuda_cuxxfilt.static)
- cudaPackages.cuda_documentation (cudaPackagesGoogle.cuda_documentation ,cudaPackages_11.cuda_documentation)
- cudaPackages.cuda_nvcc (cudaPackages.cuda_nvcc.bin ,cudaPackages.cuda_nvcc.dev ,cudaPackages.cuda_nvcc.lib ,cudaPackages.cuda_nvcc.static ,cudaPackagesGoogle.cuda_nvcc ,cudaPackagesGoogle.cuda_nvcc.bin ,cudaPackagesGoogle.cuda_nvcc.dev ,cudaPackagesGoogle.cuda_nvcc.lib ,cudaPackagesGoogle.cuda_nvcc.static ,cudaPackages_11.cuda_nvcc ,cudaPackages_11.cuda_nvcc.bin ,cudaPackages_11.cuda_nvcc.dev ,cudaPackages_11.cuda_nvcc.lib ,cudaPackages_11.cuda_nvcc.static)
- cudaPackages.cuda_nvdisasm (cudaPackages.cuda_nvdisasm.bin ,cudaPackagesGoogle.cuda_nvdisasm ,cudaPackagesGoogle.cuda_nvdisasm.bin ,cudaPackages_11.cuda_nvdisasm ,cudaPackages_11.cuda_nvdisasm.bin)
- cudaPackages.cuda_nvml_dev (cudaPackages.cuda_nvml_dev.dev ,cudaPackages.cuda_nvml_dev.lib ,cudaPackagesGoogle.cuda_nvml_dev ,cudaPackagesGoogle.cuda_nvml_dev.dev ,cudaPackagesGoogle.cuda_nvml_dev.lib ,cudaPackages_11.cuda_nvml_dev ,cudaPackages_11.cuda_nvml_dev.dev ,cudaPackages_11.cuda_nvml_dev.lib)
- cudaPackages.cuda_nvprune (cudaPackages.cuda_nvprune.bin ,cudaPackagesGoogle.cuda_nvprune ,cudaPackagesGoogle.cuda_nvprune.bin ,cudaPackages_11.cuda_nvprune ,cudaPackages_11.cuda_nvprune.bin)
- cudaPackages.cuda_nvrtc (cudaPackages.cuda_nvrtc.dev ,cudaPackages.cuda_nvrtc.lib ,cudaPackages.cuda_nvrtc.static ,cudaPackagesGoogle.cuda_nvrtc ,cudaPackagesGoogle.cuda_nvrtc.dev ,cudaPackagesGoogle.cuda_nvrtc.lib ,cudaPackagesGoogle.cuda_nvrtc.static ,cudaPackages_11.cuda_nvrtc ,cudaPackages_11.cuda_nvrtc.dev ,cudaPackages_11.cuda_nvrtc.lib ,cudaPackages_11.cuda_nvrtc.static)
- cudaPackages.cuda_nvtx (cudaPackages.cuda_nvtx.dev ,cudaPackages.cuda_nvtx.lib ,cudaPackagesGoogle.cuda_nvtx ,cudaPackagesGoogle.cuda_nvtx.dev ,cudaPackagesGoogle.cuda_nvtx.lib ,cudaPackages_11.cuda_nvtx ,cudaPackages_11.cuda_nvtx.dev ,cudaPackages_11.cuda_nvtx.lib)
- cudaPackages.cuda_profiler_api (cudaPackages.cuda_profiler_api.dev ,cudaPackagesGoogle.cuda_profiler_api ,cudaPackagesGoogle.cuda_profiler_api.dev ,cudaPackages_11.cuda_profiler_api ,cudaPackages_11.cuda_profiler_api.dev)
- cudaPackages.cuda_sanitizer_api (cudaPackages.cuda_sanitizer_api.bin ,cudaPackagesGoogle.cuda_sanitizer_api ,cudaPackagesGoogle.cuda_sanitizer_api.bin ,cudaPackages_11.cuda_sanitizer_api ,cudaPackages_11.cuda_sanitizer_api.bin)
- cudaPackages.cutensor (cudaPackages.cutensor.dev ,cudaPackages.cutensor.lib ,cudaPackages.cutensor.static ,cudaPackages.cutensor_1_7 ,cudaPackages.cutensor_1_7.dev ,cudaPackages.cutensor_1_7.lib ,cudaPackages.cutensor_1_7.static ,cudaPackagesGoogle.cutensor ,cudaPackagesGoogle.cutensor.dev ,cudaPackagesGoogle.cutensor.lib ,cudaPackagesGoogle.cutensor.static ,cudaPackagesGoogle.cutensor_1_7 ,cudaPackagesGoogle.cutensor_1_7.dev ,cudaPackagesGoogle.cutensor_1_7.lib ,cudaPackagesGoogle.cutensor_1_7.static ,cudaPackages_11.cutensor ,cudaPackages_11.cutensor.dev ,cudaPackages_11.cutensor.lib ,cudaPackages_11.cutensor.static ,cudaPackages_11.cutensor_1_7 ,cudaPackages_11.cutensor_1_7.dev ,cudaPackages_11.cutensor_1_7.lib ,cudaPackages_11.cutensor_1_7.static)
- cudaPackages.cutensor_1_3 (cudaPackages.cutensor_1_3.dev ,cudaPackages.cutensor_1_3.lib ,cudaPackages.cutensor_1_3.static ,cudaPackagesGoogle.cutensor_1_3 ,cudaPackagesGoogle.cutensor_1_3.dev ,cudaPackagesGoogle.cutensor_1_3.lib ,cudaPackagesGoogle.cutensor_1_3.static ,cudaPackages_11.cutensor_1_3 ,cudaPackages_11.cutensor_1_3.dev ,cudaPackages_11.cutensor_1_3.lib ,cudaPackages_11.cutensor_1_3.static)
- cudaPackages.cutensor_1_4 (cudaPackages.cutensor_1_4.dev ,cudaPackages.cutensor_1_4.lib ,cudaPackages.cutensor_1_4.static ,cudaPackagesGoogle.cutensor_1_4 ,cudaPackagesGoogle.cutensor_1_4.dev ,cudaPackagesGoogle.cutensor_1_4.lib ,cudaPackagesGoogle.cutensor_1_4.static ,cudaPackages_11.cutensor_1_4 ,cudaPackages_11.cutensor_1_4.dev ,cudaPackages_11.cutensor_1_4.lib ,cudaPackages_11.cutensor_1_4.static)
- cudaPackages.cutensor_1_5 (cudaPackages.cutensor_1_5.dev ,cudaPackages.cutensor_1_5.lib ,cudaPackages.cutensor_1_5.static ,cudaPackagesGoogle.cutensor_1_5 ,cudaPackagesGoogle.cutensor_1_5.dev ,cudaPackagesGoogle.cutensor_1_5.lib ,cudaPackagesGoogle.cutensor_1_5.static ,cudaPackages_11.cutensor_1_5 ,cudaPackages_11.cutensor_1_5.dev ,cudaPackages_11.cutensor_1_5.lib ,cudaPackages_11.cutensor_1_5.static)
- cudaPackages.cutensor_1_6 (cudaPackages.cutensor_1_6.dev ,cudaPackages.cutensor_1_6.lib ,cudaPackages.cutensor_1_6.static ,cudaPackagesGoogle.cutensor_1_6 ,cudaPackagesGoogle.cutensor_1_6.dev ,cudaPackagesGoogle.cutensor_1_6.lib ,cudaPackagesGoogle.cutensor_1_6.static ,cudaPackages_11.cutensor_1_6 ,cudaPackages_11.cutensor_1_6.dev ,cudaPackages_11.cutensor_1_6.lib ,cudaPackages_11.cutensor_1_6.static)
- cudaPackages.fabricmanager (cudaPackages.fabricmanager.bin ,cudaPackages.fabricmanager.dev ,cudaPackages.fabricmanager.lib ,cudaPackagesGoogle.fabricmanager ,cudaPackagesGoogle.fabricmanager.bin ,cudaPackagesGoogle.fabricmanager.dev ,cudaPackagesGoogle.fabricmanager.lib ,cudaPackages_11.fabricmanager ,cudaPackages_11.fabricmanager.bin ,cudaPackages_11.fabricmanager.dev ,cudaPackages_11.fabricmanager.lib)
- cudaPackages.libcublas (cudaPackages.libcublas.dev ,cudaPackages.libcublas.lib ,cudaPackages.libcublas.static ,cudaPackagesGoogle.libcublas ,cudaPackagesGoogle.libcublas.dev ,cudaPackagesGoogle.libcublas.lib ,cudaPackagesGoogle.libcublas.static ,cudaPackages_11.libcublas ,cudaPackages_11.libcublas.dev ,cudaPackages_11.libcublas.lib ,cudaPackages_11.libcublas.static)
- cudaPackages.libcufft (cudaPackages.libcufft.dev ,cudaPackages.libcufft.lib ,cudaPackages.libcufft.static ,cudaPackagesGoogle.libcufft ,cudaPackagesGoogle.libcufft.dev ,cudaPackagesGoogle.libcufft.lib ,cudaPackagesGoogle.libcufft.static ,cudaPackages_11.libcufft ,cudaPackages_11.libcufft.dev ,cudaPackages_11.libcufft.lib ,cudaPackages_11.libcufft.static)
- cudaPackages.libcurand (cudaPackages.libcurand.dev ,cudaPackages.libcurand.lib ,cudaPackages.libcurand.static ,cudaPackagesGoogle.libcurand ,cudaPackagesGoogle.libcurand.dev ,cudaPackagesGoogle.libcurand.lib ,cudaPackagesGoogle.libcurand.static ,cudaPackages_11.libcurand ,cudaPackages_11.libcurand.dev ,cudaPackages_11.libcurand.lib ,cudaPackages_11.libcurand.static)
- cudaPackages.libcusolver (cudaPackages.libcusolver.dev ,cudaPackages.libcusolver.lib ,cudaPackages.libcusolver.static ,cudaPackagesGoogle.libcusolver ,cudaPackagesGoogle.libcusolver.dev ,cudaPackagesGoogle.libcusolver.lib ,cudaPackagesGoogle.libcusolver.static ,cudaPackages_11.libcusolver ,cudaPackages_11.libcusolver.dev ,cudaPackages_11.libcusolver.lib ,cudaPackages_11.libcusolver.static)
- cudaPackages.libcusparse (cudaPackages.libcusparse.dev ,cudaPackages.libcusparse.lib ,cudaPackages.libcusparse.static ,cudaPackagesGoogle.libcusparse ,cudaPackagesGoogle.libcusparse.dev ,cudaPackagesGoogle.libcusparse.lib ,cudaPackagesGoogle.libcusparse.static ,cudaPackages_11.libcusparse ,cudaPackages_11.libcusparse.dev ,cudaPackages_11.libcusparse.lib ,cudaPackages_11.libcusparse.static)
- cudaPackages.libnpp (cudaPackages.libnpp.dev ,cudaPackages.libnpp.lib ,cudaPackages.libnpp.static ,cudaPackagesGoogle.libnpp ,cudaPackagesGoogle.libnpp.dev ,cudaPackagesGoogle.libnpp.lib ,cudaPackagesGoogle.libnpp.static ,cudaPackages_11.libnpp ,cudaPackages_11.libnpp.dev ,cudaPackages_11.libnpp.lib ,cudaPackages_11.libnpp.static)
- cudaPackages.libnvidia_nscq (cudaPackages.libnvidia_nscq.lib ,cudaPackagesGoogle.libnvidia_nscq ,cudaPackagesGoogle.libnvidia_nscq.lib ,cudaPackages_11.libnvidia_nscq ,cudaPackages_11.libnvidia_nscq.lib)
- cudaPackages.libnvjpeg (cudaPackages.libnvjpeg.dev ,cudaPackages.libnvjpeg.lib ,cudaPackages.libnvjpeg.static ,cudaPackagesGoogle.libnvjpeg ,cudaPackagesGoogle.libnvjpeg.dev ,cudaPackagesGoogle.libnvjpeg.lib ,cudaPackagesGoogle.libnvjpeg.static ,cudaPackages_11.libnvjpeg ,cudaPackages_11.libnvjpeg.dev ,cudaPackages_11.libnvjpeg.lib ,cudaPackages_11.libnvjpeg.static)
- cudaPackages.nccl (cudaPackagesGoogle.nccl ,cudaPackages_11.nccl)
- cudaPackages.nccl-tests (cudaPackagesGoogle.nccl-tests ,cudaPackages_11.nccl-tests)
- cudaPackages.nccl.dev (cudaPackagesGoogle.nccl.dev ,cudaPackages_11.nccl.dev)
- cudaPackages.nsight_compute (cudaPackages.nsight_compute.bin ,cudaPackagesGoogle.nsight_compute ,cudaPackagesGoogle.nsight_compute.bin ,cudaPackages_11.nsight_compute ,cudaPackages_11.nsight_compute.bin)
- cudaPackages.saxpy (cudaPackagesGoogle.saxpy ,cudaPackages_11.saxpy ,tests.cuda.cudaPackages.saxpy ,tests.cuda.cudaPackagesGoogle.saxpy ,tests.cuda.cudaPackages_11.saxpy ,tests.cuda.cudaPackages_11_8.saxpy)
- cudaPackages_12.cuda_cccl (cudaPackages_12.cuda_cccl.dev)
- cudaPackages_12.cuda_cudart (cudaPackages_12.cuda_cudart.dev ,cudaPackages_12.cuda_cudart.lib ,cudaPackages_12.cuda_cudart.static)
- cudaPackages_12.cuda_cuobjdump (cudaPackages_12.cuda_cuobjdump.bin)
- cudaPackages_12.cuda_cupti (cudaPackages_12.cuda_cupti.dev ,cudaPackages_12.cuda_cupti.lib ,cudaPackages_12.cuda_cupti.sample)
- cudaPackages_12.cuda_cuxxfilt (cudaPackages_12.cuda_cuxxfilt.bin ,cudaPackages_12.cuda_cuxxfilt.dev ,cudaPackages_12.cuda_cuxxfilt.static)
- cudaPackages_12.cuda_documentation
- cudaPackages_12.cuda_nvcc (cudaPackages_12.cuda_nvcc.bin ,cudaPackages_12.cuda_nvcc.dev ,cudaPackages_12.cuda_nvcc.lib ,cudaPackages_12.cuda_nvcc.static)
- cudaPackages_12.cuda_nvdisasm (cudaPackages_12.cuda_nvdisasm.bin)
- cudaPackages_12.cuda_nvml_dev (cudaPackages_12.cuda_nvml_dev.dev ,cudaPackages_12.cuda_nvml_dev.lib)
- cudaPackages_12.cuda_nvprune (cudaPackages_12.cuda_nvprune.bin)
- cudaPackages_12.cuda_nvrtc (cudaPackages_12.cuda_nvrtc.dev ,cudaPackages_12.cuda_nvrtc.lib ,cudaPackages_12.cuda_nvrtc.static)
- cudaPackages_12.cuda_nvtx (cudaPackages_12.cuda_nvtx.dev ,cudaPackages_12.cuda_nvtx.lib)
- cudaPackages_12.cuda_profiler_api (cudaPackages_12.cuda_profiler_api.dev)
- cudaPackages_12.cuda_sanitizer_api (cudaPackages_12.cuda_sanitizer_api.bin)
- cudaPackages_12.cutensor (cudaPackages_12.cutensor.dev ,cudaPackages_12.cutensor.lib ,cudaPackages_12.cutensor.static ,cudaPackages_12.cutensor_1_7 ,cudaPackages_12.cutensor_1_7.dev ,cudaPackages_12.cutensor_1_7.lib ,cudaPackages_12.cutensor_1_7.static)
- cudaPackages_12.cutensor_1_6 (cudaPackages_12.cutensor_1_6.dev ,cudaPackages_12.cutensor_1_6.lib ,cudaPackages_12.cutensor_1_6.static)
- cudaPackages_12.fabricmanager (cudaPackages_12.fabricmanager.bin ,cudaPackages_12.fabricmanager.dev ,cudaPackages_12.fabricmanager.lib)
- cudaPackages_12.libcublas (cudaPackages_12.libcublas.dev ,cudaPackages_12.libcublas.lib ,cudaPackages_12.libcublas.static)
- cudaPackages_12.libcufft (cudaPackages_12.libcufft.dev ,cudaPackages_12.libcufft.lib ,cudaPackages_12.libcufft.static)
- cudaPackages_12.libcurand (cudaPackages_12.libcurand.dev ,cudaPackages_12.libcurand.lib ,cudaPackages_12.libcurand.static)
- cudaPackages_12.libcusolver (cudaPackages_12.libcusolver.dev ,cudaPackages_12.libcusolver.lib ,cudaPackages_12.libcusolver.static)
- cudaPackages_12.libcusparse (cudaPackages_12.libcusparse.dev ,cudaPackages_12.libcusparse.lib ,cudaPackages_12.libcusparse.static)
- cudaPackages_12.libnpp (cudaPackages_12.libnpp.dev ,cudaPackages_12.libnpp.lib ,cudaPackages_12.libnpp.static)
- cudaPackages_12.libnvidia_nscq (cudaPackages_12.libnvidia_nscq.bin ,cudaPackages_12.libnvidia_nscq.dev ,cudaPackages_12.libnvidia_nscq.lib)
- cudaPackages_12.libnvjitlink (cudaPackages_12.libnvjitlink.dev ,cudaPackages_12.libnvjitlink.lib ,cudaPackages_12.libnvjitlink.static)
- cudaPackages_12.libnvjpeg (cudaPackages_12.libnvjpeg.dev ,cudaPackages_12.libnvjpeg.lib ,cudaPackages_12.libnvjpeg.static)
- cudaPackages_12.libnvvm_samples
- cudaPackages_12.nccl
- cudaPackages_12.nccl-tests
- cudaPackages_12.nccl.dev
- cudaPackages_12.saxpy (tests.cuda.cudaPackages_12.saxpy ,tests.cuda.cudaPackages_12_0.saxpy)
- faissWithCuda
- faissWithCuda.demos
- gromacsCudaMpi
- gromacsCudaMpi.dev
- gromacsCudaMpi.man
- magma-cuda
- magma-cuda-static
- python311Packages.openai-triton-cuda
- python311Packages.openai-triton-cuda.dist
- python312Packages.openai-triton-cuda
- python312Packages.openai-triton-cuda.dist
- tests.cuda.cudaPackages_11_4.saxpy
- tests.cuda.cudaPackages_11_5.saxpy
- tests.cuda.cudaPackages_11_6.saxpy
- tests.cuda.cudaPackages_11_7.saxpy
- tests.cuda.cudaPackages_12_1.saxpy
- tests.cuda.cudaPackages_12_2.saxpy
- tests.cuda.cudaPackages_12_3.saxpy

### ✅ CUDA (Non-Jetson)

Result of `nixpkgs-review pr 281376 --extra-nixpkgs-config '{
    allowUnfree = true;
    allowBroken = false;
    cudaSupport = true;
    cudaCapabilities = [ "7.2" ];
  }'` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- cudaPackages.cuda_compat
- cudaPackages_12.cuda_compat

### ✅ Non-CUDA

Result of `nixpkgs-review pr 281376 --extra-nixpkgs-config '{
    allowUnfree = true;
    allowBroken = false;
    cudaSupport = false;
    cudaCapabilities = [ ];
  }'` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  36 packages marked as broken and skipped:

- cudaPackages.nccl-tests
- cudaPackagesGoogle.nccl-tests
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
- cudaPackages_11.nccl-tests
- cudaPackages_12.nccl-tests
- dcgm
- prometheus-dcgm-exporter
- python311Packages.openllm
- python311Packages.openllm.dist
- python311Packages.tensorflowWithCuda
- python311Packages.tensorflowWithCuda.dist
- python311Packages.theanoWithCuda
- python311Packages.theanoWithCuda.dist

  27 packages failed to build:

- cudaPackages.cuda_gdb (cudaPackages.cuda_gdb.bin ,cudaPackagesGoogle.cuda_gdb ,cudaPackagesGoogle.cuda_gdb.bin ,cudaPackages_11.cuda_gdb ,cudaPackages_11.cuda_gdb.bin)
- cudaPackages.libcudla (cudaPackagesGoogle.libcudla ,cudaPackages_11.libcudla)
- cudaPackages.libcufile (cudaPackagesGoogle.libcufile ,cudaPackages_11.libcufile)
- cudaPackages.nsight_systems (cudaPackages.nsight_systems.bin ,cudaPackagesGoogle.nsight_systems ,cudaPackagesGoogle.nsight_systems.bin ,cudaPackages_11.nsight_systems ,cudaPackages_11.nsight_systems.bin)
- cudaPackages.nvidia_fs (cudaPackagesGoogle.nvidia_fs ,cudaPackages_11.nvidia_fs)
- cudaPackages_12.cuda_gdb (cudaPackages_12.cuda_gdb.bin)
- cudaPackages_12.cutensor_1_3 (cudaPackages_12.cutensor_1_3.dev ,cudaPackages_12.cutensor_1_3.lib ,cudaPackages_12.cutensor_1_3.static)
- cudaPackages_12.cutensor_1_4 (cudaPackages_12.cutensor_1_4.dev ,cudaPackages_12.cutensor_1_4.lib ,cudaPackages_12.cutensor_1_4.static)
- cudaPackages_12.cutensor_1_5 (cudaPackages_12.cutensor_1_5.dev ,cudaPackages_12.cutensor_1_5.lib ,cudaPackages_12.cutensor_1_5.static)
- cudaPackages_12.libcudla
- cudaPackages_12.libcufile
- cudaPackages_12.nsight_compute (cudaPackages_12.nsight_compute.bin)
- cudaPackages_12.nsight_systems (cudaPackages_12.nsight_systems.bin)
- cudaPackages_12.nvidia_fs
- python311Packages.bitsandbytes
- python311Packages.bitsandbytes.dist
- python311Packages.encodec
- python311Packages.encodec.dist
- python311Packages.tiny-cuda-nn
- python311Packages.torchWithCuda
- python311Packages.torchWithCuda.cxxdev
- python311Packages.torchWithCuda.dev
- python311Packages.torchWithCuda.dist
- python311Packages.torchWithCuda.lib
- python311Packages.torchaudio-bin
- python311Packages.torchaudio-bin.dist
- tiny-cuda-nn

  80 packages built:

- cudaPackages.cuda_cccl (cudaPackages.cuda_cccl.dev ,cudaPackagesGoogle.cuda_cccl ,cudaPackagesGoogle.cuda_cccl.dev ,cudaPackages_11.cuda_cccl ,cudaPackages_11.cuda_cccl.dev)
- cudaPackages.cuda_cudart (cudaPackages.cuda_cudart.dev ,cudaPackages.cuda_cudart.lib ,cudaPackages.cuda_cudart.static ,cudaPackagesGoogle.cuda_cudart ,cudaPackagesGoogle.cuda_cudart.dev ,cudaPackagesGoogle.cuda_cudart.lib ,cudaPackagesGoogle.cuda_cudart.static ,cudaPackages_11.cuda_cudart ,cudaPackages_11.cuda_cudart.dev ,cudaPackages_11.cuda_cudart.lib ,cudaPackages_11.cuda_cudart.static)
- cudaPackages.cuda_cuobjdump (cudaPackages.cuda_cuobjdump.bin ,cudaPackagesGoogle.cuda_cuobjdump ,cudaPackagesGoogle.cuda_cuobjdump.bin ,cudaPackages_11.cuda_cuobjdump ,cudaPackages_11.cuda_cuobjdump.bin)
- cudaPackages.cuda_cupti (cudaPackages.cuda_cupti.dev ,cudaPackages.cuda_cupti.lib ,cudaPackages.cuda_cupti.sample ,cudaPackagesGoogle.cuda_cupti ,cudaPackagesGoogle.cuda_cupti.dev ,cudaPackagesGoogle.cuda_cupti.lib ,cudaPackagesGoogle.cuda_cupti.sample ,cudaPackages_11.cuda_cupti ,cudaPackages_11.cuda_cupti.dev ,cudaPackages_11.cuda_cupti.lib ,cudaPackages_11.cuda_cupti.sample)
- cudaPackages.cuda_cuxxfilt (cudaPackages.cuda_cuxxfilt.bin ,cudaPackages.cuda_cuxxfilt.dev ,cudaPackages.cuda_cuxxfilt.static ,cudaPackagesGoogle.cuda_cuxxfilt ,cudaPackagesGoogle.cuda_cuxxfilt.bin ,cudaPackagesGoogle.cuda_cuxxfilt.dev ,cudaPackagesGoogle.cuda_cuxxfilt.static ,cudaPackages_11.cuda_cuxxfilt ,cudaPackages_11.cuda_cuxxfilt.bin ,cudaPackages_11.cuda_cuxxfilt.dev ,cudaPackages_11.cuda_cuxxfilt.static)
- cudaPackages.cuda_documentation (cudaPackagesGoogle.cuda_documentation ,cudaPackages_11.cuda_documentation)
- cudaPackages.cuda_nvcc (cudaPackages.cuda_nvcc.bin ,cudaPackages.cuda_nvcc.dev ,cudaPackages.cuda_nvcc.lib ,cudaPackages.cuda_nvcc.static ,cudaPackagesGoogle.cuda_nvcc ,cudaPackagesGoogle.cuda_nvcc.bin ,cudaPackagesGoogle.cuda_nvcc.dev ,cudaPackagesGoogle.cuda_nvcc.lib ,cudaPackagesGoogle.cuda_nvcc.static ,cudaPackages_11.cuda_nvcc ,cudaPackages_11.cuda_nvcc.bin ,cudaPackages_11.cuda_nvcc.dev ,cudaPackages_11.cuda_nvcc.lib ,cudaPackages_11.cuda_nvcc.static)
- cudaPackages.cuda_nvdisasm (cudaPackages.cuda_nvdisasm.bin ,cudaPackagesGoogle.cuda_nvdisasm ,cudaPackagesGoogle.cuda_nvdisasm.bin ,cudaPackages_11.cuda_nvdisasm ,cudaPackages_11.cuda_nvdisasm.bin)
- cudaPackages.cuda_nvml_dev (cudaPackages.cuda_nvml_dev.dev ,cudaPackages.cuda_nvml_dev.lib ,cudaPackagesGoogle.cuda_nvml_dev ,cudaPackagesGoogle.cuda_nvml_dev.dev ,cudaPackagesGoogle.cuda_nvml_dev.lib ,cudaPackages_11.cuda_nvml_dev ,cudaPackages_11.cuda_nvml_dev.dev ,cudaPackages_11.cuda_nvml_dev.lib)
- cudaPackages.cuda_nvprune (cudaPackages.cuda_nvprune.bin ,cudaPackagesGoogle.cuda_nvprune ,cudaPackagesGoogle.cuda_nvprune.bin ,cudaPackages_11.cuda_nvprune ,cudaPackages_11.cuda_nvprune.bin)
- cudaPackages.cuda_nvrtc (cudaPackages.cuda_nvrtc.dev ,cudaPackages.cuda_nvrtc.lib ,cudaPackages.cuda_nvrtc.static ,cudaPackagesGoogle.cuda_nvrtc ,cudaPackagesGoogle.cuda_nvrtc.dev ,cudaPackagesGoogle.cuda_nvrtc.lib ,cudaPackagesGoogle.cuda_nvrtc.static ,cudaPackages_11.cuda_nvrtc ,cudaPackages_11.cuda_nvrtc.dev ,cudaPackages_11.cuda_nvrtc.lib ,cudaPackages_11.cuda_nvrtc.static)
- cudaPackages.cuda_nvtx (cudaPackages.cuda_nvtx.dev ,cudaPackages.cuda_nvtx.lib ,cudaPackagesGoogle.cuda_nvtx ,cudaPackagesGoogle.cuda_nvtx.dev ,cudaPackagesGoogle.cuda_nvtx.lib ,cudaPackages_11.cuda_nvtx ,cudaPackages_11.cuda_nvtx.dev ,cudaPackages_11.cuda_nvtx.lib)
- cudaPackages.cuda_profiler_api (cudaPackages.cuda_profiler_api.dev ,cudaPackagesGoogle.cuda_profiler_api ,cudaPackagesGoogle.cuda_profiler_api.dev ,cudaPackages_11.cuda_profiler_api ,cudaPackages_11.cuda_profiler_api.dev)
- cudaPackages.cuda_sanitizer_api (cudaPackages.cuda_sanitizer_api.bin ,cudaPackagesGoogle.cuda_sanitizer_api ,cudaPackagesGoogle.cuda_sanitizer_api.bin ,cudaPackages_11.cuda_sanitizer_api ,cudaPackages_11.cuda_sanitizer_api.bin)
- cudaPackages.cutensor (cudaPackages.cutensor.dev ,cudaPackages.cutensor.lib ,cudaPackages.cutensor.static ,cudaPackages.cutensor_1_7 ,cudaPackages.cutensor_1_7.dev ,cudaPackages.cutensor_1_7.lib ,cudaPackages.cutensor_1_7.static ,cudaPackagesGoogle.cutensor ,cudaPackagesGoogle.cutensor.dev ,cudaPackagesGoogle.cutensor.lib ,cudaPackagesGoogle.cutensor.static ,cudaPackagesGoogle.cutensor_1_7 ,cudaPackagesGoogle.cutensor_1_7.dev ,cudaPackagesGoogle.cutensor_1_7.lib ,cudaPackagesGoogle.cutensor_1_7.static ,cudaPackages_11.cutensor ,cudaPackages_11.cutensor.dev ,cudaPackages_11.cutensor.lib ,cudaPackages_11.cutensor.static ,cudaPackages_11.cutensor_1_7 ,cudaPackages_11.cutensor_1_7.dev ,cudaPackages_11.cutensor_1_7.lib ,cudaPackages_11.cutensor_1_7.static)
- cudaPackages.cutensor_1_3 (cudaPackages.cutensor_1_3.dev ,cudaPackages.cutensor_1_3.lib ,cudaPackages.cutensor_1_3.static ,cudaPackagesGoogle.cutensor_1_3 ,cudaPackagesGoogle.cutensor_1_3.dev ,cudaPackagesGoogle.cutensor_1_3.lib ,cudaPackagesGoogle.cutensor_1_3.static ,cudaPackages_11.cutensor_1_3 ,cudaPackages_11.cutensor_1_3.dev ,cudaPackages_11.cutensor_1_3.lib ,cudaPackages_11.cutensor_1_3.static)
- cudaPackages.cutensor_1_4 (cudaPackages.cutensor_1_4.dev ,cudaPackages.cutensor_1_4.lib ,cudaPackages.cutensor_1_4.static ,cudaPackagesGoogle.cutensor_1_4 ,cudaPackagesGoogle.cutensor_1_4.dev ,cudaPackagesGoogle.cutensor_1_4.lib ,cudaPackagesGoogle.cutensor_1_4.static ,cudaPackages_11.cutensor_1_4 ,cudaPackages_11.cutensor_1_4.dev ,cudaPackages_11.cutensor_1_4.lib ,cudaPackages_11.cutensor_1_4.static)
- cudaPackages.cutensor_1_5 (cudaPackages.cutensor_1_5.dev ,cudaPackages.cutensor_1_5.lib ,cudaPackages.cutensor_1_5.static ,cudaPackagesGoogle.cutensor_1_5 ,cudaPackagesGoogle.cutensor_1_5.dev ,cudaPackagesGoogle.cutensor_1_5.lib ,cudaPackagesGoogle.cutensor_1_5.static ,cudaPackages_11.cutensor_1_5 ,cudaPackages_11.cutensor_1_5.dev ,cudaPackages_11.cutensor_1_5.lib ,cudaPackages_11.cutensor_1_5.static)
- cudaPackages.cutensor_1_6 (cudaPackages.cutensor_1_6.dev ,cudaPackages.cutensor_1_6.lib ,cudaPackages.cutensor_1_6.static ,cudaPackagesGoogle.cutensor_1_6 ,cudaPackagesGoogle.cutensor_1_6.dev ,cudaPackagesGoogle.cutensor_1_6.lib ,cudaPackagesGoogle.cutensor_1_6.static ,cudaPackages_11.cutensor_1_6 ,cudaPackages_11.cutensor_1_6.dev ,cudaPackages_11.cutensor_1_6.lib ,cudaPackages_11.cutensor_1_6.static)
- cudaPackages.fabricmanager (cudaPackages.fabricmanager.bin ,cudaPackages.fabricmanager.dev ,cudaPackages.fabricmanager.lib ,cudaPackagesGoogle.fabricmanager ,cudaPackagesGoogle.fabricmanager.bin ,cudaPackagesGoogle.fabricmanager.dev ,cudaPackagesGoogle.fabricmanager.lib ,cudaPackages_11.fabricmanager ,cudaPackages_11.fabricmanager.bin ,cudaPackages_11.fabricmanager.dev ,cudaPackages_11.fabricmanager.lib)
- cudaPackages.libcublas (cudaPackages.libcublas.dev ,cudaPackages.libcublas.lib ,cudaPackages.libcublas.static ,cudaPackagesGoogle.libcublas ,cudaPackagesGoogle.libcublas.dev ,cudaPackagesGoogle.libcublas.lib ,cudaPackagesGoogle.libcublas.static ,cudaPackages_11.libcublas ,cudaPackages_11.libcublas.dev ,cudaPackages_11.libcublas.lib ,cudaPackages_11.libcublas.static)
- cudaPackages.libcufft (cudaPackages.libcufft.dev ,cudaPackages.libcufft.lib ,cudaPackages.libcufft.static ,cudaPackagesGoogle.libcufft ,cudaPackagesGoogle.libcufft.dev ,cudaPackagesGoogle.libcufft.lib ,cudaPackagesGoogle.libcufft.static ,cudaPackages_11.libcufft ,cudaPackages_11.libcufft.dev ,cudaPackages_11.libcufft.lib ,cudaPackages_11.libcufft.static)
- cudaPackages.libcurand (cudaPackages.libcurand.dev ,cudaPackages.libcurand.lib ,cudaPackages.libcurand.static ,cudaPackagesGoogle.libcurand ,cudaPackagesGoogle.libcurand.dev ,cudaPackagesGoogle.libcurand.lib ,cudaPackagesGoogle.libcurand.static ,cudaPackages_11.libcurand ,cudaPackages_11.libcurand.dev ,cudaPackages_11.libcurand.lib ,cudaPackages_11.libcurand.static)
- cudaPackages.libcusolver (cudaPackages.libcusolver.dev ,cudaPackages.libcusolver.lib ,cudaPackages.libcusolver.static ,cudaPackagesGoogle.libcusolver ,cudaPackagesGoogle.libcusolver.dev ,cudaPackagesGoogle.libcusolver.lib ,cudaPackagesGoogle.libcusolver.static ,cudaPackages_11.libcusolver ,cudaPackages_11.libcusolver.dev ,cudaPackages_11.libcusolver.lib ,cudaPackages_11.libcusolver.static)
- cudaPackages.libcusparse (cudaPackages.libcusparse.dev ,cudaPackages.libcusparse.lib ,cudaPackages.libcusparse.static ,cudaPackagesGoogle.libcusparse ,cudaPackagesGoogle.libcusparse.dev ,cudaPackagesGoogle.libcusparse.lib ,cudaPackagesGoogle.libcusparse.static ,cudaPackages_11.libcusparse ,cudaPackages_11.libcusparse.dev ,cudaPackages_11.libcusparse.lib ,cudaPackages_11.libcusparse.static)
- cudaPackages.libnpp (cudaPackages.libnpp.dev ,cudaPackages.libnpp.lib ,cudaPackages.libnpp.static ,cudaPackagesGoogle.libnpp ,cudaPackagesGoogle.libnpp.dev ,cudaPackagesGoogle.libnpp.lib ,cudaPackagesGoogle.libnpp.static ,cudaPackages_11.libnpp ,cudaPackages_11.libnpp.dev ,cudaPackages_11.libnpp.lib ,cudaPackages_11.libnpp.static)
- cudaPackages.libnvidia_nscq (cudaPackages.libnvidia_nscq.lib ,cudaPackagesGoogle.libnvidia_nscq ,cudaPackagesGoogle.libnvidia_nscq.lib ,cudaPackages_11.libnvidia_nscq ,cudaPackages_11.libnvidia_nscq.lib)
- cudaPackages.libnvjpeg (cudaPackages.libnvjpeg.dev ,cudaPackages.libnvjpeg.lib ,cudaPackages.libnvjpeg.static ,cudaPackagesGoogle.libnvjpeg ,cudaPackagesGoogle.libnvjpeg.dev ,cudaPackagesGoogle.libnvjpeg.lib ,cudaPackagesGoogle.libnvjpeg.static ,cudaPackages_11.libnvjpeg ,cudaPackages_11.libnvjpeg.dev ,cudaPackages_11.libnvjpeg.lib ,cudaPackages_11.libnvjpeg.static)
- cudaPackages.nccl (cudaPackagesGoogle.nccl ,cudaPackages_11.nccl)
- cudaPackages.nccl.dev (cudaPackagesGoogle.nccl.dev ,cudaPackages_11.nccl.dev)
- cudaPackages.nsight_compute (cudaPackages.nsight_compute.bin ,cudaPackagesGoogle.nsight_compute ,cudaPackagesGoogle.nsight_compute.bin ,cudaPackages_11.nsight_compute ,cudaPackages_11.nsight_compute.bin)
- cudaPackages.saxpy (cudaPackagesGoogle.saxpy ,cudaPackages_11.saxpy ,tests.cuda.cudaPackages.saxpy ,tests.cuda.cudaPackagesGoogle.saxpy ,tests.cuda.cudaPackages_11.saxpy ,tests.cuda.cudaPackages_11_8.saxpy)
- cudaPackages_12.cuda_cccl (cudaPackages_12.cuda_cccl.dev)
- cudaPackages_12.cuda_cudart (cudaPackages_12.cuda_cudart.dev ,cudaPackages_12.cuda_cudart.lib ,cudaPackages_12.cuda_cudart.static)
- cudaPackages_12.cuda_cuobjdump (cudaPackages_12.cuda_cuobjdump.bin)
- cudaPackages_12.cuda_cupti (cudaPackages_12.cuda_cupti.dev ,cudaPackages_12.cuda_cupti.lib ,cudaPackages_12.cuda_cupti.sample)
- cudaPackages_12.cuda_cuxxfilt (cudaPackages_12.cuda_cuxxfilt.bin ,cudaPackages_12.cuda_cuxxfilt.dev ,cudaPackages_12.cuda_cuxxfilt.static)
- cudaPackages_12.cuda_documentation
- cudaPackages_12.cuda_nvcc (cudaPackages_12.cuda_nvcc.bin ,cudaPackages_12.cuda_nvcc.dev ,cudaPackages_12.cuda_nvcc.lib ,cudaPackages_12.cuda_nvcc.static)
- cudaPackages_12.cuda_nvdisasm (cudaPackages_12.cuda_nvdisasm.bin)
- cudaPackages_12.cuda_nvml_dev (cudaPackages_12.cuda_nvml_dev.dev ,cudaPackages_12.cuda_nvml_dev.lib)
- cudaPackages_12.cuda_nvprune (cudaPackages_12.cuda_nvprune.bin)
- cudaPackages_12.cuda_nvrtc (cudaPackages_12.cuda_nvrtc.dev ,cudaPackages_12.cuda_nvrtc.lib ,cudaPackages_12.cuda_nvrtc.static)
- cudaPackages_12.cuda_nvtx (cudaPackages_12.cuda_nvtx.dev ,cudaPackages_12.cuda_nvtx.lib)
- cudaPackages_12.cuda_profiler_api (cudaPackages_12.cuda_profiler_api.dev)
- cudaPackages_12.cuda_sanitizer_api (cudaPackages_12.cuda_sanitizer_api.bin)
- cudaPackages_12.cutensor (cudaPackages_12.cutensor.dev ,cudaPackages_12.cutensor.lib ,cudaPackages_12.cutensor.static ,cudaPackages_12.cutensor_1_7 ,cudaPackages_12.cutensor_1_7.dev ,cudaPackages_12.cutensor_1_7.lib ,cudaPackages_12.cutensor_1_7.static)
- cudaPackages_12.cutensor_1_6 (cudaPackages_12.cutensor_1_6.dev ,cudaPackages_12.cutensor_1_6.lib ,cudaPackages_12.cutensor_1_6.static)
- cudaPackages_12.fabricmanager (cudaPackages_12.fabricmanager.bin ,cudaPackages_12.fabricmanager.dev ,cudaPackages_12.fabricmanager.lib)
- cudaPackages_12.libcublas (cudaPackages_12.libcublas.dev ,cudaPackages_12.libcublas.lib ,cudaPackages_12.libcublas.static)
- cudaPackages_12.libcufft (cudaPackages_12.libcufft.dev ,cudaPackages_12.libcufft.lib ,cudaPackages_12.libcufft.static)
- cudaPackages_12.libcurand (cudaPackages_12.libcurand.dev ,cudaPackages_12.libcurand.lib ,cudaPackages_12.libcurand.static)
- cudaPackages_12.libcusolver (cudaPackages_12.libcusolver.dev ,cudaPackages_12.libcusolver.lib ,cudaPackages_12.libcusolver.static)
- cudaPackages_12.libcusparse (cudaPackages_12.libcusparse.dev ,cudaPackages_12.libcusparse.lib ,cudaPackages_12.libcusparse.static)
- cudaPackages_12.libnpp (cudaPackages_12.libnpp.dev ,cudaPackages_12.libnpp.lib ,cudaPackages_12.libnpp.static)
- cudaPackages_12.libnvidia_nscq (cudaPackages_12.libnvidia_nscq.bin ,cudaPackages_12.libnvidia_nscq.dev ,cudaPackages_12.libnvidia_nscq.lib)
- cudaPackages_12.libnvjitlink (cudaPackages_12.libnvjitlink.dev ,cudaPackages_12.libnvjitlink.lib ,cudaPackages_12.libnvjitlink.static)
- cudaPackages_12.libnvjpeg (cudaPackages_12.libnvjpeg.dev ,cudaPackages_12.libnvjpeg.lib ,cudaPackages_12.libnvjpeg.static)
- cudaPackages_12.libnvvm_samples
- cudaPackages_12.nccl
- cudaPackages_12.nccl.dev
- cudaPackages_12.saxpy (tests.cuda.cudaPackages_12.saxpy ,tests.cuda.cudaPackages_12_0.saxpy)
- faissWithCuda
- faissWithCuda.demos
- gromacsCudaMpi
- gromacsCudaMpi.dev
- gromacsCudaMpi.man
- magma-cuda
- magma-cuda-static
- python311Packages.openai-triton-cuda
- python311Packages.openai-triton-cuda.dist
- python312Packages.openai-triton-cuda
- python312Packages.openai-triton-cuda.dist
- tests.cuda.cudaPackages_11_4.saxpy
- tests.cuda.cudaPackages_11_5.saxpy
- tests.cuda.cudaPackages_11_6.saxpy
- tests.cuda.cudaPackages_11_7.saxpy
- tests.cuda.cudaPackages_12_1.saxpy
- tests.cuda.cudaPackages_12_2.saxpy
- tests.cuda.cudaPackages_12_3.saxpy

## ✅ `x86_64-linux`

### ✅ CUDA (Non-Jetson)

Result of `nixpkgs-review pr 281376 --extra-nixpkgs-config '{
    allowUnfree = true;
    allowBroken = false;
    cudaSupport = true;
    cudaCapabilities = [ "7.2" ];
  }'` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

### ✅ Non-CUDA

> [!Note]
> Nothing sticking out here as exceptionally wrong.

Result of `nixpkgs-review pr 281376 --extra-nixpkgs-config '{
    allowUnfree = true;
    allowBroken = false;
    cudaSupport = false;
    cudaCapabilities = [ ];
  }'` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  21 packages failed to build:

- cudaPackages.nsight_systems (cudaPackages.nsight_systems.bin)
- cudaPackages_12.cutensor_1_3 (cudaPackages_12.cutensor_1_3.dev ,cudaPackages_12.cutensor_1_3.lib ,cudaPackages_12.cutensor_1_3.static)
- cudaPackages_12.cutensor_1_4 (cudaPackages_12.cutensor_1_4.dev ,cudaPackages_12.cutensor_1_4.lib ,cudaPackages_12.cutensor_1_4.static)
- cudaPackages_12.cutensor_1_5 (cudaPackages_12.cutensor_1_5.dev ,cudaPackages_12.cutensor_1_5.lib ,cudaPackages_12.cutensor_1_5.static)
- cudaPackages_12.nsight_compute (cudaPackages_12.nsight_compute.bin)
- cudaPackages_12.nsight_systems (cudaPackages_12.nsight_systems.bin)
- dcgm
- katagoWithCuda
- mathematica-cuda
- mathematica-webdoc-cuda
- prometheus-dcgm-exporter
- python311Packages.bitsandbytes
- python311Packages.bitsandbytes.dist
- python311Packages.tensorrt
- python311Packages.tensorrt.dist
- python311Packages.tiny-cuda-nn
- python312Packages.tensorrt
- python312Packages.tensorrt.dist
- tiny-cuda-nn
- tts
- tts.dist

  130 packages built:

- cudaPackages.cuda_cccl (cudaPackages.cuda_cccl.dev)
- cudaPackages.cuda_cudart (cudaPackages.cuda_cudart.dev ,cudaPackages.cuda_cudart.lib ,cudaPackages.cuda_cudart.static)
- cudaPackages.cuda_cuobjdump (cudaPackages.cuda_cuobjdump.bin)
- cudaPackages.cuda_cupti (cudaPackages.cuda_cupti.dev ,cudaPackages.cuda_cupti.lib ,cudaPackages.cuda_cupti.sample ,cudaPackages.cuda_cupti.static)
- cudaPackages.cuda_cuxxfilt (cudaPackages.cuda_cuxxfilt.bin ,cudaPackages.cuda_cuxxfilt.dev ,cudaPackages.cuda_cuxxfilt.static)
- cudaPackages.cuda_demo_suite
- cudaPackages.cuda_documentation
- cudaPackages.cuda_gdb (cudaPackages.cuda_gdb.bin)
- cudaPackages.cuda_memcheck (cudaPackages.cuda_memcheck.bin)
- cudaPackages.cuda_nsight (cudaPackages.cuda_nsight.bin)
- cudaPackages.cuda_nvcc (cudaPackages.cuda_nvcc.bin ,cudaPackages.cuda_nvcc.dev ,cudaPackages.cuda_nvcc.lib ,cudaPackages.cuda_nvcc.static)
- cudaPackages.cuda_nvdisasm (cudaPackages.cuda_nvdisasm.bin)
- cudaPackages.cuda_nvml_dev (cudaPackages.cuda_nvml_dev.dev ,cudaPackages.cuda_nvml_dev.lib)
- cudaPackages.cuda_nvprof (cudaPackages.cuda_nvprof.bin ,cudaPackages.cuda_nvprof.lib)
- cudaPackages.cuda_nvprune (cudaPackages.cuda_nvprune.bin)
- cudaPackages.cuda_nvrtc (cudaPackages.cuda_nvrtc.dev ,cudaPackages.cuda_nvrtc.lib ,cudaPackages.cuda_nvrtc.static)
- cudaPackages.cuda_nvtx (cudaPackages.cuda_nvtx.dev ,cudaPackages.cuda_nvtx.lib)
- cudaPackages.cuda_nvvp (cudaPackages.cuda_nvvp.bin)
- cudaPackages.cuda_profiler_api (cudaPackages.cuda_profiler_api.dev)
- cudaPackages.cuda_sanitizer_api (cudaPackages.cuda_sanitizer_api.bin)
- cudaPackages.cudnn (cudaPackages.cudnn.dev ,cudaPackages.cudnn.lib ,cudaPackages.cudnn.static ,cudaPackages.cudnn_8_9 ,cudaPackages.cudnn_8_9.dev ,cudaPackages.cudnn_8_9.lib ,cudaPackages.cudnn_8_9.static)
- cudaPackages.cudnn_8_8 (cudaPackages.cudnn_8_8.dev ,cudaPackages.cudnn_8_8.lib ,cudaPackages.cudnn_8_8.static)
- cudaPackages.cutensor (cudaPackages.cutensor.dev ,cudaPackages.cutensor.lib ,cudaPackages.cutensor.static)
- cudaPackages.cutensor_1_3 (cudaPackages.cutensor_1_3.dev ,cudaPackages.cutensor_1_3.lib ,cudaPackages.cutensor_1_3.static)
- cudaPackages.cutensor_1_4 (cudaPackages.cutensor_1_4.dev ,cudaPackages.cutensor_1_4.lib ,cudaPackages.cutensor_1_4.static)
- cudaPackages.cutensor_1_5 (cudaPackages.cutensor_1_5.dev ,cudaPackages.cutensor_1_5.lib ,cudaPackages.cutensor_1_5.static)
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
- cudaPackages.libnvjpeg (cudaPackages.libnvjpeg.dev ,cudaPackages.libnvjpeg.lib ,cudaPackages.libnvjpeg.static)
- cudaPackages.nccl
- cudaPackages.nccl.dev
- cudaPackages.nsight_compute (cudaPackages.nsight_compute.bin)
- cudaPackages.nvidia_fs
- cudaPackages.saxpy
- cudaPackages.tensorrt (cudaPackages.tensorrt.bin ,cudaPackages.tensorrt.dev ,cudaPackages.tensorrt.lib ,cudaPackages.tensorrt.python ,cudaPackages.tensorrt.sample ,cudaPackages.tensorrt.static ,cudaPackages.tensorrt_8_6 ,cudaPackages.tensorrt_8_6.bin ,cudaPackages.tensorrt_8_6.dev ,cudaPackages.tensorrt_8_6.lib ,cudaPackages.tensorrt_8_6.python ,cudaPackages.tensorrt_8_6.sample ,cudaPackages.tensorrt_8_6.static)
- cudaPackages_10.cudnn_8_1 (cudaPackages_10.cudnn_8_1.dev ,cudaPackages_10.cudnn_8_1.lib ,cudaPackages_10.cudnn_8_1.static)
- cudaPackages_10.cudnn_8_2 (cudaPackages_10.cudnn_8_2.dev ,cudaPackages_10.cudnn_8_2.lib ,cudaPackages_10.cudnn_8_2.static)
- cudaPackages_10.cudnn_8_3 (cudaPackages_10.cudnn_8_3.dev ,cudaPackages_10.cudnn_8_3.lib ,cudaPackages_10.cudnn_8_3.static)
- cudaPackages_10.cudnn_8_4 (cudaPackages_10.cudnn_8_4.dev ,cudaPackages_10.cudnn_8_4.lib ,cudaPackages_10.cudnn_8_4.static)
- cudaPackages_10.cudnn_8_5 (cudaPackages_10.cudnn_8_5.dev ,cudaPackages_10.cudnn_8_5.lib ,cudaPackages_10.cudnn_8_5.static)
- cudaPackages_10.cudnn_8_6 (cudaPackages_10.cudnn_8_6.dev ,cudaPackages_10.cudnn_8_6.lib ,cudaPackages_10.cudnn_8_6.static)
- cudaPackages_10.cudnn_8_7 (cudaPackages_10.cudnn_8_7.dev ,cudaPackages_10.cudnn_8_7.lib ,cudaPackages_10.cudnn_8_7.static)
- cudaPackages_10.cutensor (cudaPackages_10.cutensor.dev ,cudaPackages_10.cutensor.lib ,cudaPackages_10.cutensor.static)
- cudaPackages_10.cutensor_1_3 (cudaPackages_10.cutensor_1_3.dev ,cudaPackages_10.cutensor_1_3.lib ,cudaPackages_10.cutensor_1_3.static)
- cudaPackages_10.cutensor_1_4 (cudaPackages_10.cutensor_1_4.dev ,cudaPackages_10.cutensor_1_4.lib ,cudaPackages_10.cutensor_1_4.static)
- cudaPackages_10.cutensor_1_5 (cudaPackages_10.cutensor_1_5.dev ,cudaPackages_10.cutensor_1_5.lib ,cudaPackages_10.cutensor_1_5.static)
- cudaPackages_10.cutensor_1_6 (cudaPackages_10.cutensor_1_6.dev ,cudaPackages_10.cutensor_1_6.lib ,cudaPackages_10.cutensor_1_6.static)
- cudaPackages_12.cuda_cccl (cudaPackages_12.cuda_cccl.dev)
- cudaPackages_12.cuda_cudart (cudaPackages_12.cuda_cudart.dev ,cudaPackages_12.cuda_cudart.lib ,cudaPackages_12.cuda_cudart.static)
- cudaPackages_12.cuda_cuobjdump (cudaPackages_12.cuda_cuobjdump.bin)
- cudaPackages_12.cuda_cupti (cudaPackages_12.cuda_cupti.dev ,cudaPackages_12.cuda_cupti.lib ,cudaPackages_12.cuda_cupti.sample ,cudaPackages_12.cuda_cupti.static)
- cudaPackages_12.cuda_cuxxfilt (cudaPackages_12.cuda_cuxxfilt.bin ,cudaPackages_12.cuda_cuxxfilt.dev ,cudaPackages_12.cuda_cuxxfilt.static)
- cudaPackages_12.cuda_demo_suite
- cudaPackages_12.cuda_documentation
- cudaPackages_12.cuda_gdb (cudaPackages_12.cuda_gdb.bin)
- cudaPackages_12.cuda_nsight (cudaPackages_12.cuda_nsight.bin)
- cudaPackages_12.cuda_nvcc (cudaPackages_12.cuda_nvcc.bin ,cudaPackages_12.cuda_nvcc.dev ,cudaPackages_12.cuda_nvcc.lib ,cudaPackages_12.cuda_nvcc.static)
- cudaPackages_12.cuda_nvdisasm (cudaPackages_12.cuda_nvdisasm.bin)
- cudaPackages_12.cuda_nvml_dev (cudaPackages_12.cuda_nvml_dev.dev ,cudaPackages_12.cuda_nvml_dev.lib)
- cudaPackages_12.cuda_nvprof (cudaPackages_12.cuda_nvprof.bin ,cudaPackages_12.cuda_nvprof.lib)
- cudaPackages_12.cuda_nvprune (cudaPackages_12.cuda_nvprune.bin)
- cudaPackages_12.cuda_nvrtc (cudaPackages_12.cuda_nvrtc.dev ,cudaPackages_12.cuda_nvrtc.lib ,cudaPackages_12.cuda_nvrtc.static)
- cudaPackages_12.cuda_nvtx (cudaPackages_12.cuda_nvtx.dev ,cudaPackages_12.cuda_nvtx.lib)
- cudaPackages_12.cuda_nvvp (cudaPackages_12.cuda_nvvp.bin)
- cudaPackages_12.cuda_opencl (cudaPackages_12.cuda_opencl.dev ,cudaPackages_12.cuda_opencl.lib)
- cudaPackages_12.cuda_profiler_api (cudaPackages_12.cuda_profiler_api.dev)
- cudaPackages_12.cuda_sanitizer_api (cudaPackages_12.cuda_sanitizer_api.bin)
- cudaPackages_12.cudnn (cudaPackages_12.cudnn.dev ,cudaPackages_12.cudnn.lib ,cudaPackages_12.cudnn.static)
- cudaPackages_12.cutensor (cudaPackages_12.cutensor.dev ,cudaPackages_12.cutensor.lib ,cudaPackages_12.cutensor.static)
- cudaPackages_12.cutensor_1_6 (cudaPackages_12.cutensor_1_6.dev ,cudaPackages_12.cutensor_1_6.lib ,cudaPackages_12.cutensor_1_6.static)
- cudaPackages_12.fabricmanager (cudaPackages_12.fabricmanager.bin ,cudaPackages_12.fabricmanager.dev ,cudaPackages_12.fabricmanager.lib)
- cudaPackages_12.libcublas (cudaPackages_12.libcublas.dev ,cudaPackages_12.libcublas.lib ,cudaPackages_12.libcublas.static)
- cudaPackages_12.libcufft (cudaPackages_12.libcufft.dev ,cudaPackages_12.libcufft.lib ,cudaPackages_12.libcufft.static)
- cudaPackages_12.libcufile (cudaPackages_12.libcufile.dev ,cudaPackages_12.libcufile.lib ,cudaPackages_12.libcufile.sample ,cudaPackages_12.libcufile.static)
- cudaPackages_12.libcurand (cudaPackages_12.libcurand.dev ,cudaPackages_12.libcurand.lib ,cudaPackages_12.libcurand.static)
- cudaPackages_12.libcusolver (cudaPackages_12.libcusolver.dev ,cudaPackages_12.libcusolver.lib ,cudaPackages_12.libcusolver.static)
- cudaPackages_12.libcusparse (cudaPackages_12.libcusparse.dev ,cudaPackages_12.libcusparse.lib ,cudaPackages_12.libcusparse.static)
- cudaPackages_12.libnpp (cudaPackages_12.libnpp.dev ,cudaPackages_12.libnpp.lib ,cudaPackages_12.libnpp.static)
- cudaPackages_12.libnvidia_nscq (cudaPackages_12.libnvidia_nscq.bin ,cudaPackages_12.libnvidia_nscq.dev ,cudaPackages_12.libnvidia_nscq.lib)
- cudaPackages_12.libnvjitlink (cudaPackages_12.libnvjitlink.dev ,cudaPackages_12.libnvjitlink.lib ,cudaPackages_12.libnvjitlink.static)
- cudaPackages_12.libnvjpeg (cudaPackages_12.libnvjpeg.dev ,cudaPackages_12.libnvjpeg.lib ,cudaPackages_12.libnvjpeg.static)
- cudaPackages_12.libnvvm_samples
- cudaPackages_12.nccl
- cudaPackages_12.nccl.dev
- cudaPackages_12.nvidia_fs
- cudaPackages_12.saxpy
- cudaPackages_12.tensorrt (cudaPackages_12.tensorrt.bin ,cudaPackages_12.tensorrt.dev ,cudaPackages_12.tensorrt.lib ,cudaPackages_12.tensorrt.python ,cudaPackages_12.tensorrt.sample ,cudaPackages_12.tensorrt.static)
- faissWithCuda
- faissWithCuda.demos
- gromacsCudaMpi
- gromacsCudaMpi.dev
- gromacsCudaMpi.man
- katagoTensorRT
- magma-cuda
- magma-cuda-static
- python311Packages.cupy
- python311Packages.cupy.dist
- python311Packages.encodec
- python311Packages.encodec.dist
- python311Packages.jaxlibWithCuda
- python311Packages.jaxlibWithCuda.dist
- python311Packages.openai-triton-bin
- python311Packages.openai-triton-bin.dist
- python311Packages.openai-triton-cuda
- python311Packages.openai-triton-cuda.dist
- python311Packages.torch-bin (python311Packages.pytorch-bin)
- python311Packages.torch-bin.dist (python311Packages.pytorch-bin.dist)
- python311Packages.torchWithCuda (python311Packages.pytorchWithCuda)
- python311Packages.torchWithCuda.cxxdev (python311Packages.pytorchWithCuda.cxxdev)
- python311Packages.torchWithCuda.dev (python311Packages.pytorchWithCuda.dev)
- python311Packages.torchWithCuda.dist (python311Packages.pytorchWithCuda.dist)
- python311Packages.torchWithCuda.lib (python311Packages.pytorchWithCuda.lib)
- python311Packages.torchaudio-bin
- python311Packages.torchaudio-bin.dist
- python311Packages.torchvision-bin
- python311Packages.torchvision-bin.dist
- python312Packages.cupy
- python312Packages.cupy.dist
- python312Packages.jaxlibWithCuda
- python312Packages.jaxlibWithCuda.dist
- python312Packages.openai-triton-cuda
- python312Packages.openai-triton-cuda.dist
