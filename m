From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages.cudnn: hash correction and 8.9.6.50 -> 8.9.7.29
Date: Mon, 11 Dec 2023 20:48:40 +0000
Message-ID: <273604.c1850864817@nixpkgs.nixlore.dev>
In-Reply-To: <273604@nixpkgs.nixlore.dev>
References: <273604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273604#issuecomment-1850864817
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [!Note]
>
> Template `nixpkgs-review` command:
>
> ```console
> PR=273604; \
> SYSTEM="aarch64-linux"; \
> CUDA_SUPPORT="true"; \
> CUDA_CAPABILITIES='[ "7.5" ]'; \
> nixpkgs-review pr "$PR" \
>   --system "$SYSTEM" \
>   --no-shell \
>   --checkout commit \
>   --allow aliases \
>   --build-args "--max-jobs 1" \
>   --extra-nixpkgs-config "{
>     allowUnfree = true;
>     allowBroken = false;
>     cudaSupport = ${CUDA_SUPPORT:-false};
>     cudaCapabilities = ${CUDA_CAPABILITIES:-[]};
>   }"
> ```
## `aarch64-darwin`

Result of `nixpkgs-review pr 273604 --extra-nixpkgs-config '{
    allowUnfree = true;
    allowBroken = false;
    cudaSupport = false;
    cudaCapabilities = [];
  }'` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

## `x86_64-darwin`

Result of `nixpkgs-review pr 273604 --extra-nixpkgs-config '{
    allowUnfree = true;
    allowBroken = false;
    cudaSupport = false;
    cudaCapabilities = [];
  }'` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

## `aarch64-linux`

### Jetson

Result of `nixpkgs-review pr 273604 --extra-nixpkgs-config '{
    allowUnfree = true;
    allowBroken = false;
    cudaSupport = true;
    cudaCapabilities = [ "7.2" ];
  }'` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- python310Packages.theanoWithCuda
- python310Packages.theanoWithCuda.dist
- python311Packages.theanoWithCuda
- python311Packages.theanoWithCuda.dist

  10 packages built:

- python310Packages.torchWithCuda
- python310Packages.torchWithCuda.cxxdev
- python310Packages.torchWithCuda.dev
- python310Packages.torchWithCuda.dist
- python310Packages.torchWithCuda.lib
- python311Packages.torchWithCuda
- python311Packages.torchWithCuda.cxxdev
- python311Packages.torchWithCuda.dev
- python311Packages.torchWithCuda.dist
- python311Packages.torchWithCuda.lib

### Non-Jetson

Result of `nixpkgs-review pr 273604 --extra-nixpkgs-config '{
    allowUnfree = true;
    allowBroken = false;
    cudaSupport = true;
    cudaCapabilities = [ "7.5" ];
  }'` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- python310Packages.theanoWithCuda
- python310Packages.theanoWithCuda.dist
- python311Packages.theanoWithCuda
- python311Packages.theanoWithCuda.dist

  10 packages built:

- python310Packages.torchWithCuda
- python310Packages.torchWithCuda.cxxdev
- python310Packages.torchWithCuda.dev
- python310Packages.torchWithCuda.dist
- python310Packages.torchWithCuda.lib
- python311Packages.torchWithCuda
- python311Packages.torchWithCuda.cxxdev
- python311Packages.torchWithCuda.dev
- python311Packages.torchWithCuda.dist
- python311Packages.torchWithCuda.lib

### Non-CUDA

Result of `nixpkgs-review pr 273604 --extra-nixpkgs-config '{
    allowUnfree = true;
    allowBroken = false;
    cudaSupport = false;
    cudaCapabilities = [];
  }'` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- python310Packages.theanoWithCuda
- python310Packages.theanoWithCuda.dist
- python311Packages.theanoWithCuda
- python311Packages.theanoWithCuda.dist

  10 packages built:

- python310Packages.torchWithCuda
- python310Packages.torchWithCuda.cxxdev
- python310Packages.torchWithCuda.dev
- python310Packages.torchWithCuda.dist
- python310Packages.torchWithCuda.lib
- python311Packages.torchWithCuda
- python311Packages.torchWithCuda.cxxdev
- python311Packages.torchWithCuda.dev
- python311Packages.torchWithCuda.dist
- python311Packages.torchWithCuda.lib

## `x86_64-linux`

### Non-Jetson

Result of `nixpkgs-review pr 273604 --extra-nixpkgs-config '{
    allowUnfree = true;
    allowBroken = false;
    cudaSupport = true;
    cudaCapabilities = [ "7.5" ];
  }'` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  25 packages marked as broken and skipped:

- cudaPackages.tensorrt_8_5
- cudaPackages.tensorrt_8_5.bin
- cudaPackages.tensorrt_8_5.dev
- cudaPackages.tensorrt_8_5.lib
- cudaPackages.tensorrt_8_5.python
- cudaPackages.tensorrt_8_5.sample
- cudaPackages.tensorrt_8_5.static
- cudaPackagesGoogle.tensorrt_8_5
- cudaPackagesGoogle.tensorrt_8_5.bin
- cudaPackagesGoogle.tensorrt_8_5.dev
- cudaPackagesGoogle.tensorrt_8_5.lib
- cudaPackagesGoogle.tensorrt_8_5.python
- cudaPackagesGoogle.tensorrt_8_5.sample
- cudaPackagesGoogle.tensorrt_8_5.static
- cudaPackages_11.tensorrt_8_5
- cudaPackages_11.tensorrt_8_5.bin
- cudaPackages_11.tensorrt_8_5.dev
- cudaPackages_11.tensorrt_8_5.lib
- cudaPackages_11.tensorrt_8_5.python
- cudaPackages_11.tensorrt_8_5.sample
- cudaPackages_11.tensorrt_8_5.static
- python310Packages.theanoWithCuda
- python310Packages.theanoWithCuda.dist
- python311Packages.theanoWithCuda
- python311Packages.theanoWithCuda.dist

  13 packages failed to build:

- katagoWithCuda
- python310Packages.cupy
- python310Packages.cupy.dist
- python310Packages.jaxlibWithCuda
- python310Packages.jaxlibWithCuda.dist
- python310Packages.tensorrt
- python310Packages.tensorrt.dist
- python311Packages.cupy
- python311Packages.cupy.dist
- python311Packages.jaxlibWithCuda
- python311Packages.jaxlibWithCuda.dist
- python311Packages.tensorrt
- python311Packages.tensorrt.dist

  16 packages built:

- cudaPackages.cudnn (cudaPackages.cudnn.dev ,cudaPackages.cudnn.lib ,cudaPackages.cudnn.static ,cudaPackages.cudnn_8_9 ,cudaPackages.cudnn_8_9.dev ,cudaPackages.cudnn_8_9.lib ,cudaPackages.cudnn_8_9.static ,cudaPackagesGoogle.cudnn ,cudaPackagesGoogle.cudnn.dev ,cudaPackagesGoogle.cudnn.lib ,cudaPackagesGoogle.cudnn.static ,cudaPackagesGoogle.cudnn_8_9 ,cudaPackagesGoogle.cudnn_8_9.dev ,cudaPackagesGoogle.cudnn_8_9.lib ,cudaPackagesGoogle.cudnn_8_9.static ,cudaPackages_11.cudnn ,cudaPackages_11.cudnn.dev ,cudaPackages_11.cudnn.lib ,cudaPackages_11.cudnn.static ,cudaPackages_11.cudnn_8_9 ,cudaPackages_11.cudnn_8_9.dev ,cudaPackages_11.cudnn_8_9.lib ,cudaPackages_11.cudnn_8_9.static)
- cudaPackages.tensorrt (cudaPackages.tensorrt.bin ,cudaPackages.tensorrt.dev ,cudaPackages.tensorrt.lib ,cudaPackages.tensorrt.python ,cudaPackages.tensorrt.sample ,cudaPackages.tensorrt.static ,cudaPackages.tensorrt_8_6 ,cudaPackages.tensorrt_8_6.bin ,cudaPackages.tensorrt_8_6.dev ,cudaPackages.tensorrt_8_6.lib ,cudaPackages.tensorrt_8_6.python ,cudaPackages.tensorrt_8_6.sample ,cudaPackages.tensorrt_8_6.static ,cudaPackagesGoogle.tensorrt ,cudaPackagesGoogle.tensorrt.bin ,cudaPackagesGoogle.tensorrt.dev ,cudaPackagesGoogle.tensorrt.lib ,cudaPackagesGoogle.tensorrt.python ,cudaPackagesGoogle.tensorrt.sample ,cudaPackagesGoogle.tensorrt.static ,cudaPackagesGoogle.tensorrt_8_6 ,cudaPackagesGoogle.tensorrt_8_6.bin ,cudaPackagesGoogle.tensorrt_8_6.dev ,cudaPackagesGoogle.tensorrt_8_6.lib ,cudaPackagesGoogle.tensorrt_8_6.python ,cudaPackagesGoogle.tensorrt_8_6.sample ,cudaPackagesGoogle.tensorrt_8_6.static ,cudaPackages_11.tensorrt ,cudaPackages_11.tensorrt.bin ,cudaPackages_11.tensorrt.dev ,cudaPackages_11.tensorrt.lib ,cudaPackages_11.tensorrt.python ,cudaPackages_11.tensorrt.sample ,cudaPackages_11.tensorrt.static ,cudaPackages_11.tensorrt_8_6 ,cudaPackages_11.tensorrt_8_6.bin ,cudaPackages_11.tensorrt_8_6.dev ,cudaPackages_11.tensorrt_8_6.lib ,cudaPackages_11.tensorrt_8_6.python ,cudaPackages_11.tensorrt_8_6.sample ,cudaPackages_11.tensorrt_8_6.static)
- cudaPackages_10.cudnn_7_6 (cudaPackages_10.cudnn_7_6.dev ,cudaPackages_10.cudnn_7_6.lib ,cudaPackages_10.cudnn_7_6.static)
- cudaPackages_12.cudnn (cudaPackages_12.cudnn.dev ,cudaPackages_12.cudnn.lib ,cudaPackages_12.cudnn.static ,cudaPackages_12.cudnn_8_9 ,cudaPackages_12.cudnn_8_9.dev ,cudaPackages_12.cudnn_8_9.lib ,cudaPackages_12.cudnn_8_9.static)
- cudaPackages_12.tensorrt (cudaPackages_12.tensorrt.bin ,cudaPackages_12.tensorrt.dev ,cudaPackages_12.tensorrt.lib ,cudaPackages_12.tensorrt.python ,cudaPackages_12.tensorrt.sample ,cudaPackages_12.tensorrt.static ,cudaPackages_12.tensorrt_8_6 ,cudaPackages_12.tensorrt_8_6.bin ,cudaPackages_12.tensorrt_8_6.dev ,cudaPackages_12.tensorrt_8_6.lib ,cudaPackages_12.tensorrt_8_6.python ,cudaPackages_12.tensorrt_8_6.sample ,cudaPackages_12.tensorrt_8_6.static)
- katagoTensorRT
- python310Packages.torchWithCuda
- python310Packages.torchWithCuda.cxxdev
- python310Packages.torchWithCuda.dev
- python310Packages.torchWithCuda.dist
- python310Packages.torchWithCuda.lib
- python311Packages.torchWithCuda
- python311Packages.torchWithCuda.cxxdev
- python311Packages.torchWithCuda.dev
- python311Packages.torchWithCuda.dist
- python311Packages.torchWithCuda.lib

### Non-CUDA

Result of `nixpkgs-review pr 273604 --extra-nixpkgs-config '{
    allowUnfree = true;
    allowBroken = false;
    cudaSupport = false;
    cudaCapabilities = [];
  }'` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  13 packages failed to build:

- katagoWithCuda
- python310Packages.cupy
- python310Packages.cupy.dist
- python310Packages.jaxlibWithCuda
- python310Packages.jaxlibWithCuda.dist
- python310Packages.tensorrt
- python310Packages.tensorrt.dist
- python311Packages.cupy
- python311Packages.cupy.dist
- python311Packages.jaxlibWithCuda
- python311Packages.jaxlibWithCuda.dist
- python311Packages.tensorrt
- python311Packages.tensorrt.dist

  16 packages built:

- cudaPackages.cudnn (cudaPackages.cudnn.dev ,cudaPackages.cudnn.lib ,cudaPackages.cudnn.static)
- cudaPackages.tensorrt (cudaPackages.tensorrt.bin ,cudaPackages.tensorrt.dev ,cudaPackages.tensorrt.lib ,cudaPackages.tensorrt.python ,cudaPackages.tensorrt.sample ,cudaPackages.tensorrt.static)
- cudaPackages_10.cudnn_7_6 (cudaPackages_10.cudnn_7_6.dev ,cudaPackages_10.cudnn_7_6.lib ,cudaPackages_10.cudnn_7_6.static)
- cudaPackages_12.cudnn (cudaPackages_12.cudnn.dev ,cudaPackages_12.cudnn.lib ,cudaPackages_12.cudnn.static)
- cudaPackages_12.tensorrt (cudaPackages_12.tensorrt.bin ,cudaPackages_12.tensorrt.dev ,cudaPackages_12.tensorrt.lib ,cudaPackages_12.tensorrt.python ,cudaPackages_12.tensorrt.sample ,cudaPackages_12.tensorrt.static)
- katagoTensorRT
- python310Packages.torchWithCuda (python310Packages.pytorchWithCuda)
- python310Packages.torchWithCuda.cxxdev (python310Packages.pytorchWithCuda.cxxdev)
- python310Packages.torchWithCuda.dev (python310Packages.pytorchWithCuda.dev)
- python310Packages.torchWithCuda.dist (python310Packages.pytorchWithCuda.dist)
- python310Packages.torchWithCuda.lib (python310Packages.pytorchWithCuda.lib)
- python311Packages.torchWithCuda (python311Packages.pytorchWithCuda)
- python311Packages.torchWithCuda.cxxdev (python311Packages.pytorchWithCuda.cxxdev)
- python311Packages.torchWithCuda.dev (python311Packages.pytorchWithCuda.dev)
- python311Packages.torchWithCuda.dist (python311Packages.pytorchWithCuda.dist)
- python311Packages.torchWithCuda.lib (python311Packages.pytorchWithCuda.lib)
