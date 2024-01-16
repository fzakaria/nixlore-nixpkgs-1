From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenvAdapters.useLibsFrom: use targetStdenv.cc.override
Date: Tue, 16 Jan 2024 19:00:34 +0000
Message-ID: <281371.c1894341584@nixpkgs.nixlore.dev>
In-Reply-To: <281371@nixpkgs.nixlore.dev>
References: <281371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281371#issuecomment-1894341584
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [!Important]
> This report was run against 01f2ee08fe9490da736a886e40f06fe75c223fa1.

> [!Note]
>
> Template `nixpkgs-review` command:
>
> ```console
> PR=281371; \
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
> PR=281371; \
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

Result of `nixpkgs-review pr 281371 --extra-nixpkgs-config '{
    allowUnfree = true;
    allowBroken = false;
    cudaSupport = false;
    cudaCapabilities = [ ];
  }'` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

## ✅ `x86_64-darwin`

Result of `nixpkgs-review pr 281371 --extra-nixpkgs-config '{
    allowUnfree = true;
    allowBroken = false;
    cudaSupport = false;
    cudaCapabilities = [ ];
  }'` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

## ✅ `aarch64-linux`

### ✅ CUDA (Jetson)

Result of `nixpkgs-review pr 281371 --extra-nixpkgs-config '{
    allowUnfree = true;
    allowBroken = false;
    cudaSupport = true;
    cudaCapabilities = [ "7.5" ];
  }'` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

### ✅ CUDA (Non-Jetson)

Result of `nixpkgs-review pr 281371 --extra-nixpkgs-config '{
    allowUnfree = true;
    allowBroken = false;
    cudaSupport = true;
    cudaCapabilities = [ "7.2" ];
  }'` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

### ✅ Non-CUDA

Result of `nixpkgs-review pr 281371 --extra-nixpkgs-config '{
    allowUnfree = true;
    allowBroken = false;
    cudaSupport = false;
    cudaCapabilities = [ ];
  }'` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

## ✅ `x86_64-linux`

### ✅ CUDA (Non-Jetson)

Result of `nixpkgs-review pr 281371 --extra-nixpkgs-config '{
    allowUnfree = true;
    allowBroken = false;
    cudaSupport = true;
    cudaCapabilities = [ "7.2" ];
  }'` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

### ✅ Non-CUDA

Result of `nixpkgs-review pr 281371 --extra-nixpkgs-config '{
    allowUnfree = true;
    allowBroken = false;
    cudaSupport = false;
    cudaCapabilities = [ ];
  }'` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)
