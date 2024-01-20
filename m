From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages: fix version solving (again)
Date: Sat, 20 Jan 2024 13:51:05 +0000
Message-ID: <282185.c1902098680@nixpkgs.nixlore.dev>
In-Reply-To: <282185@nixpkgs.nixlore.dev>
References: <282185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282185#issuecomment-1902098680
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [!Important]
>
> This review was run against commit 5cf0f04f95f73888da861e0c1249dd9b581f30ab.

> [!Note]
>
> Template `nixpkgs-review` command:
>
> ```console
> PR="282185"; \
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
> PR="282185"; \
> RUN_NUMBER="13"; \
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

Result of `nixpkgs-review pr 282185 --extra-nixpkgs-config '{
    allowUnfree = true;
    allowBroken = false;
    cudaSupport = false;
    cudaCapabilities = [ ];
  }'` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  45 packages marked as broken and skipped:

- caffe
- caffe.bin
- caffeWithCuda
- caffeWithCuda.bin
- cudaPackages.saxpy
- cudaPackagesGoogle.saxpy
- cudaPackages_11.saxpy
- faissWithCuda
- faissWithCuda.demos
- gromacsCudaMpi
- gromacsCudaMpi.dev
- gromacsCudaMpi.man
- python311Packages.bitsandbytes
- python311Packages.bitsandbytes.dist
- python311Packages.caffe
- python311Packages.caffe.bin
- python311Packages.caffeWithCuda
- python311Packages.caffeWithCuda.bin
- python311Packages.encodec
- python311Packages.encodec.dist
- python311Packages.openai-triton-cuda
- python311Packages.openai-triton-cuda.dist
- python311Packages.openllm
- python311Packages.openllm.dist
- python311Packages.theanoWithCuda
- python311Packages.theanoWithCuda.dist
- python311Packages.torchaudio-bin
- python311Packages.torchaudio-bin.dist
- python312Packages.openai-triton-cuda
- python312Packages.openai-triton-cuda.dist
- tests.cuda.cudaPackages.saxpy
- tests.cuda.cudaPackagesGoogle.saxpy
- tests.cuda.cudaPackages_11.saxpy
- tests.cuda.cudaPackages_11_4.saxpy
- tests.cuda.cudaPackages_11_5.saxpy
- tests.cuda.cudaPackages_11_6.saxpy
- tests.cuda.cudaPackages_11_7.saxpy
- tests.cuda.cudaPackages_11_8.saxpy
- tests.cuda.cudaPackages_12.saxpy
- tests.cuda.cudaPackages_12_0.saxpy
- tests.cuda.cudaPackages_12_1.saxpy
- tests.cuda.cudaPackages_12_2.saxpy
- tests.cuda.cudaPackages_12_3.saxpy
- tts
- tts.dist

## ✅ `x86_64-darwin`

Result of `nixpkgs-review pr 282185 --extra-nixpkgs-config '{
    allowUnfree = true;
    allowBroken = false;
    cudaSupport = false;
    cudaCapabilities = [ ];
  }'` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  45 packages marked as broken and skipped:

- caffe
- caffe.bin
- caffeWithCuda
- caffeWithCuda.bin
- cudaPackages.saxpy
- cudaPackagesGoogle.saxpy
- cudaPackages_11.saxpy
- faissWithCuda
- faissWithCuda.demos
- gromacsCudaMpi
- gromacsCudaMpi.dev
- gromacsCudaMpi.man
- python311Packages.bitsandbytes
- python311Packages.bitsandbytes.dist
- python311Packages.caffe
- python311Packages.caffe.bin
- python311Packages.caffeWithCuda
- python311Packages.caffeWithCuda.bin
- python311Packages.encodec
- python311Packages.encodec.dist
- python311Packages.openai-triton-cuda
- python311Packages.openai-triton-cuda.dist
- python311Packages.openllm
- python311Packages.openllm.dist
- python311Packages.theanoWithCuda
- python311Packages.theanoWithCuda.dist
- python311Packages.torchaudio-bin
- python311Packages.torchaudio-bin.dist
- python312Packages.openai-triton-cuda
- python312Packages.openai-triton-cuda.dist
- tests.cuda.cudaPackages.saxpy
- tests.cuda.cudaPackagesGoogle.saxpy
- tests.cuda.cudaPackages_11.saxpy
- tests.cuda.cudaPackages_11_4.saxpy
- tests.cuda.cudaPackages_11_5.saxpy
- tests.cuda.cudaPackages_11_6.saxpy
- tests.cuda.cudaPackages_11_7.saxpy
- tests.cuda.cudaPackages_11_8.saxpy
- tests.cuda.cudaPackages_12.saxpy
- tests.cuda.cudaPackages_12_0.saxpy
- tests.cuda.cudaPackages_12_1.saxpy
- tests.cuda.cudaPackages_12_2.saxpy
- tests.cuda.cudaPackages_12_3.saxpy
- tts
- tts.dist

## :clock1: `aarch64-linux`

### :clock1: CUDA (Non-Jetson)

In progress.

### :clock1: CUDA (Jetson)

In progress.

### :clock1: Non-CUDA

In progress.

## :clock1: `x86_64-linux`

### :clock1: CUDA (Non-Jetson)

In progress.

### :clock1: Non-CUDA

In progress.
