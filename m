From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torch: gate NCCL with cudaSupport
Date: Mon, 11 Dec 2023 18:25:35 +0000
Message-ID: <273594.c1850637713@nixpkgs.nixlore.dev>
In-Reply-To: <273594@nixpkgs.nixlore.dev>
References: <273594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273594#issuecomment-1850637713
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [!Note]
>
> Template `nixpkgs-review` command:
>
> ```console
> PR=273594; \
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

In progress.

## `x86_64-darwin`

In progress.

## `aarch64-linux`

### Jetson

Result of `nixpkgs-review pr 273594 --extra-nixpkgs-config '{
    allowUnfree = true;
    allowBroken = false;
    cudaSupport = true;
    cudaCapabilities = [ "7.2" ];
  }'` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

### Non-Jetson

Result of `nixpkgs-review pr 273594 --extra-nixpkgs-config '{
    allowUnfree = true;
    allowBroken = false;
    cudaSupport = true;
    cudaCapabilities = [ "7.5" ];
  }'` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  10 packages built:

- python310Packages.torchWithoutCuda (python310Packages.pytorchWithoutCuda)
- python310Packages.torchWithoutCuda.cxxdev (python310Packages.pytorchWithoutCuda.cxxdev)
- python310Packages.torchWithoutCuda.dev (python310Packages.pytorchWithoutCuda.dev)
- python310Packages.torchWithoutCuda.dist (python310Packages.pytorchWithoutCuda.dist)
- python310Packages.torchWithoutCuda.lib (python310Packages.pytorchWithoutCuda.lib)
- python311Packages.torchWithoutCuda (python311Packages.pytorchWithoutCuda)
- python311Packages.torchWithoutCuda.cxxdev (python311Packages.pytorchWithoutCuda.cxxdev)
- python311Packages.torchWithoutCuda.dev (python311Packages.pytorchWithoutCuda.dev)
- python311Packages.torchWithoutCuda.dist (python311Packages.pytorchWithoutCuda.dist)
- python311Packages.torchWithoutCuda.lib (python311Packages.pytorchWithoutCuda.lib)

### Non-CUDA

In progress.

## `x86_64-linux`

### Non-Jetson

In progress.

### Non-CUDA

In progress.
