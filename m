From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tests.cuda: inherit the ready cudaPackages_XX.cuda-samples
Date: Fri, 12 Jan 2024 05:29:29 +0000
Message-ID: <280386.c1888459444@nixpkgs.nixlore.dev>
In-Reply-To: <280386@nixpkgs.nixlore.dev>
References: <280386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280386#issuecomment-1888459444
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `aarch64-darwin`
```console
PR=280386; \
SYSTEM="aarch64-darwin"; \
CUDA_SUPPORT="false"; \
CUDA_CAPABILITIES='[ ]'; \
nixpkgs-review pr "$PR" \
  --system "$SYSTEM" \
  --no-shell \
  --checkout commit \
  --allow aliases \
  --build-args "--max-jobs 1" \
  --skip-package-regex 'python3(\d){1,2}Packages\.(pytorch-pfn-extras|ffcv)' \
  --skip-package-regex 'python3(\d){1,2}Packages\.(shap|mlflow|optuna)' \
  --extra-nixpkgs-config "{
    allowUnfree = true;
    allowBroken = false;
    cudaSupport = ${CUDA_SUPPORT:-false};
    cudaCapabilities = ${CUDA_CAPABILITIES:-[]};
  }"
```
Result of `nixpkgs-review pr 280386 --extra-nixpkgs-config '{
    allowUnfree = true;
    allowBroken = false;
    cudaSupport = false;
    cudaCapabilities = [ ];
  }'` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  21 packages marked as broken and skipped:

- tests.cuda.cudaPackages.saxpy
- tests.cuda.cudaPackagesGoogle.saxpy
- tests.cuda.cudaPackages_10.saxpy
- tests.cuda.cudaPackages_10_0.saxpy
- tests.cuda.cudaPackages_10_1.saxpy
- tests.cuda.cudaPackages_10_2.saxpy
- tests.cuda.cudaPackages_11.saxpy
- tests.cuda.cudaPackages_11_0.saxpy
- tests.cuda.cudaPackages_11_1.saxpy
- tests.cuda.cudaPackages_11_2.saxpy
- tests.cuda.cudaPackages_11_3.saxpy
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

## `x86_64-darwin`
```console
PR=280386; \
SYSTEM="x86_64-darwin"; \
CUDA_SUPPORT="false"; \   
CUDA_CAPABILITIES='[ ]'; \      
nixpkgs-review pr "$PR" \                                             
  --system "$SYSTEM" \       
  --no-shell \                                         
  --checkout commit \
  --allow aliases \
  --build-args "--max-jobs 1" \
  --skip-package-regex 'python3(\d){1,2}Packages\.(pytorch-pfn-extras|ffcv)' \
  --skip-package-regex 'python3(\d){1,2}Packages\.(shap|mlflow|optuna)' \
  --extra-nixpkgs-config "{
    allowUnfree = true;
    allowBroken = false;
    cudaSupport = ${CUDA_SUPPORT:-false};
    cudaCapabilities = ${CUDA_CAPABILITIES:-[]};
  }"
```
Result of `nixpkgs-review pr 280386 --extra-nixpkgs-config '{
    allowUnfree = true;
    allowBroken = false;
    cudaSupport = false;
    cudaCapabilities = [ ];
  }'` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  21 packages marked as broken and skipped:

- tests.cuda.cudaPackages.saxpy
- tests.cuda.cudaPackagesGoogle.saxpy
- tests.cuda.cudaPackages_10.saxpy
- tests.cuda.cudaPackages_10_0.saxpy
- tests.cuda.cudaPackages_10_1.saxpy
- tests.cuda.cudaPackages_10_2.saxpy
- tests.cuda.cudaPackages_11.saxpy
- tests.cuda.cudaPackages_11_0.saxpy
- tests.cuda.cudaPackages_11_1.saxpy
- tests.cuda.cudaPackages_11_2.saxpy
- tests.cuda.cudaPackages_11_3.saxpy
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

## `x86_64-linux`

### CUDA (Non-Jetson)
```console
 PR=280386; \
SYSTEM="x86_64-linux"; \
CUDA_SUPPORT="true"; \
CUDA_CAPABILITIES='[ "7.2" ]'; \
nixpkgs-review pr "$PR" \
  --system "$SYSTEM" \
  --no-shell \
  --checkout commit \
  --allow aliases \
  --build-args "--max-jobs 1" \
  --skip-package-regex 'python3(\d){1,2}Packages\.(pytorch-pfn-extras|ffcv)' \
  --skip-package-regex 'python3(\d){1,2}Packages\.(shap|mlflow|optuna)' \
  --extra-nixpkgs-config "{
    allowUnfree = true;
    allowBroken = false;
    cudaSupport = ${CUDA_SUPPORT:-false};
    cudaCapabilities = ${CUDA_CAPABILITIES:-[]};
  }"
```
Result of `nixpkgs-review pr 280386 --extra-nixpkgs-config '{
    allowUnfree = true;
    allowBroken = false;
    cudaSupport = true;
    cudaCapabilities = [ "7.2" ];
  }'` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  13 packages marked as broken and skipped:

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

  12 packages failed to build:

- tests.cuda.cudaPackages_10.cuda-samples (tests.cuda.cudaPackages_10_2.cuda-samples)
- tests.cuda.cudaPackages_11_0.cuda-samples
- tests.cuda.cudaPackages_11_1.cuda-samples
- tests.cuda.cudaPackages_11_2.cuda-samples
- tests.cuda.cudaPackages_11_3.cuda-samples
- tests.cuda.cudaPackages_11_4.cuda-samples
- tests.cuda.cudaPackages_11_5.cuda-samples
- tests.cuda.cudaPackages_11_6.cuda-samples
- tests.cuda.cudaPackages_12.cuda-samples (tests.cuda.cudaPackages_12_0.cuda-samples)
- tests.cuda.cudaPackages_12_1.cuda-samples
- tests.cuda.cudaPackages_12_2.cuda-samples
- tests.cuda.cudaPackages_12_3.cuda-samples

  10 packages built:

- tests.cuda.cudaPackages.cuda-samples (tests.cuda.cudaPackagesGoogle.cuda-samples ,tests.cuda.cudaPackages_11.cuda-samples ,tests.cuda.cudaPackages_11_8.cuda-samples)
- tests.cuda.cudaPackages_10.saxpy (tests.cuda.cudaPackages_10_2.saxpy)
- tests.cuda.cudaPackages_10_0.cuda-samples
- tests.cuda.cudaPackages_10_0.saxpy
- tests.cuda.cudaPackages_10_1.cuda-samples
- tests.cuda.cudaPackages_10_1.saxpy
- tests.cuda.cudaPackages_11_0.saxpy
- tests.cuda.cudaPackages_11_1.saxpy
- tests.cuda.cudaPackages_11_2.saxpy
- tests.cuda.cudaPackages_11_3.saxpy

### Non-CUDA
```console
PR=280386; \
SYSTEM="x86_64-linux"; \
CUDA_SUPPORT="false"; \
CUDA_CAPABILITIES='[ ]'; \
nixpkgs-review pr "$PR" \
  --system "$SYSTEM" \
  --no-shell \
  --checkout commit \
  --allow aliases \
  --build-args "--max-jobs 1" \
  --skip-package-regex 'python3(\d){1,2}Packages\.(pytorch-pfn-extras|ffcv)' \
  --skip-package-regex 'python3(\d){1,2}Packages\.(shap|mlflow|optuna)' \
  --extra-nixpkgs-config "{
    allowUnfree = true;
    allowBroken = false;
    cudaSupport = ${CUDA_SUPPORT:-false};
    cudaCapabilities = ${CUDA_CAPABILITIES:-[]};
  }"
```
Result of `nixpkgs-review pr 280386 --extra-nixpkgs-config '{
    allowUnfree = true;
    allowBroken = false;
    cudaSupport = false;
    cudaCapabilities = [ ];
  }'` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  12 packages failed to build:

- tests.cuda.cudaPackages_10.cuda-samples (tests.cuda.cudaPackages_10_2.cuda-samples)
- tests.cuda.cudaPackages_11_0.cuda-samples
- tests.cuda.cudaPackages_11_1.cuda-samples
- tests.cuda.cudaPackages_11_2.cuda-samples
- tests.cuda.cudaPackages_11_3.cuda-samples
- tests.cuda.cudaPackages_11_4.cuda-samples
- tests.cuda.cudaPackages_11_5.cuda-samples
- tests.cuda.cudaPackages_11_6.cuda-samples
- tests.cuda.cudaPackages_12.cuda-samples (tests.cuda.cudaPackages_12_0.cuda-samples)
- tests.cuda.cudaPackages_12_1.cuda-samples
- tests.cuda.cudaPackages_12_2.cuda-samples
- tests.cuda.cudaPackages_12_3.cuda-samples

  19 packages built:

- tests.cuda.cudaPackages.cuda-samples (tests.cuda.cudaPackagesGoogle.cuda-samples ,tests.cuda.cudaPackages_11.cuda-samples ,tests.cuda.cudaPackages_11_8.cuda-samples)
- tests.cuda.cudaPackages.saxpy (tests.cuda.cudaPackagesGoogle.saxpy ,tests.cuda.cudaPackages_11.saxpy ,tests.cuda.cudaPackages_11_8.saxpy)
- tests.cuda.cudaPackages_10.saxpy (tests.cuda.cudaPackages_10_2.saxpy)
- tests.cuda.cudaPackages_10_0.cuda-samples
- tests.cuda.cudaPackages_10_0.saxpy
- tests.cuda.cudaPackages_10_1.cuda-samples
- tests.cuda.cudaPackages_10_1.saxpy
- tests.cuda.cudaPackages_11_0.saxpy
- tests.cuda.cudaPackages_11_1.saxpy
- tests.cuda.cudaPackages_11_2.saxpy
- tests.cuda.cudaPackages_11_3.saxpy
- tests.cuda.cudaPackages_11_4.saxpy
- tests.cuda.cudaPackages_11_5.saxpy
- tests.cuda.cudaPackages_11_6.saxpy
- tests.cuda.cudaPackages_11_7.saxpy
- tests.cuda.cudaPackages_12.saxpy (tests.cuda.cudaPackages_12_0.saxpy)
- tests.cuda.cudaPackages_12_1.saxpy
- tests.cuda.cudaPackages_12_2.saxpy
- tests.cuda.cudaPackages_12_3.saxpy

## `aarch64-linux`

### :x: CUDA (Jetson)
```console
PR=280386; \
SYSTEM="aarch64-linux"; \
CUDA_SUPPORT="true"; \
CUDA_CAPABILITIES='[ "7.2" ]'; \
nixpkgs-review pr "$PR" \
  --system "$SYSTEM" \
  --no-shell \
  --checkout commit \
  --allow aliases \
  --build-args "--max-jobs 1" \
  --skip-package-regex 'python3(\d){1,2}Packages\.(pytorch-pfn-extras|ffcv)' \
  --skip-package-regex 'python3(\d){1,2}Packages\.(shap|mlflow|optuna)' \
  --extra-nixpkgs-config "{
    allowUnfree = true;
    allowBroken = false;
    cudaSupport = ${CUDA_SUPPORT:-false};
    cudaCapabilities = ${CUDA_CAPABILITIES:-[]};
  }"
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/280386/head:refs/nixpkgs-review/1
remote: Enumerating objects: 47, done.
remote: Counting objects: 100% (38/38), done.
remote: Compressing objects: 100% (17/17), done.
remote: Total 47 (delta 23), reused 31 (delta 20), pack-reused 9
Unpacking objects: 100% (47/47), 378.31 KiB | 2.98 MiB/s, done.
From https://github.com/NixOS/nixpkgs
   e9fbdb3d4509..3101832cd8dd  master     -> refs/nixpkgs-review/0
$ git worktree add /root/.cache/nixpkgs-review/pr-280386-4/nixpkgs 5dcc8b1be0063462e23e0d79112cf875f6ec2150
Preparing worktree (detached HEAD 5dcc8b1be006)
Updating files: 100% (38863/38863), done.
HEAD is now at 5dcc8b1be006 cudaPackages.cuda{,-library}-samples: move to cuda-modules/
error:
       … in the right operand of the OR (||) operator

         at /nix/store/rkj08j2xl7gy6j2pn3rahfi4s6m6db5z-nixpkgs-review-2.10.3/lib/python3.11/site-packages/nixpkgs_review/nix/evalAttrs.nix:34:28:

           33|           maybePath = tryEval "${lib.getOutput output pkg}";
           34|           broken = !exists || !maybePath.success;
             |                            ^
           35|         in

       … in the argument of the not operator

         at «none»:0: (source not available)

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: attribute 'dev' missing

       at /root/.cache/nixpkgs-review/pr-280386-4/nixpkgs/pkgs/development/cuda-modules/saxpy/default.nix:39:7:

           38|     ++ lib.optionals (lib.versionAtLeast cudaVersion "11.4") [
           39|       libcublas.dev
             |       ^
           40|       libcublas.lib
       Did you mean env?
https://github.com/NixOS/nixpkgs/pull/280386 failed to build: nix --extra-experimental-features nix-command no-url-literals --system aarch64-linux eval --nix-path nixpkgs=/root/.cache/nixpkgs-review/pr-280386-4/nixpkgs nixpkgs-overlays=/tmp/tmp2obqsoje --json --impure --no-allow-import-from-derivation --expr (import /nix/store/rkj08j2xl7gy6j2pn3rahfi4s6m6db5z-nixpkgs-review-2.10.3/lib/python3.11/site-packages/nixpkgs_review/nix/evalAttrs.nix { attr-json = /tmp/tmplfriqicl; }) failed to run, /tmp/tmplfriqicl was stored inspection
```
### CUDA (Non-Jetson)
```console
PR=280386; \
SYSTEM="aarch64-linux"; \
CUDA_SUPPORT="true"; \
CUDA_CAPABILITIES='[ "7.5" ]'; \
nixpkgs-review pr "$PR" \
  --system "$SYSTEM" \
  --no-shell \
  --checkout commit \
  --allow aliases \
  --build-args "--max-jobs 1" \
  --skip-package-regex 'python3(\d){1,2}Packages\.(pytorch-pfn-extras|ffcv)' \
  --skip-package-regex 'python3(\d){1,2}Packages\.(shap|mlflow|optuna)' \
  --extra-nixpkgs-config "{
    allowUnfree = true;
    allowBroken = false;
    cudaSupport = ${CUDA_SUPPORT:-false};
    cudaCapabilities = ${CUDA_CAPABILITIES:-[]};
  }"
```
Result of `nixpkgs-review pr 280386 --extra-nixpkgs-config '{
    allowUnfree = true;
    allowBroken = false;
    cudaSupport = true;
    cudaCapabilities = [ "7.5" ];
  }'` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages marked as broken and skipped:

- tests.cuda.cudaPackages_10.saxpy
- tests.cuda.cudaPackages_10_0.saxpy
- tests.cuda.cudaPackages_10_1.saxpy
- tests.cuda.cudaPackages_10_2.saxpy
- tests.cuda.cudaPackages_11_0.saxpy
- tests.cuda.cudaPackages_11_1.saxpy
- tests.cuda.cudaPackages_11_2.saxpy
- tests.cuda.cudaPackages_11_3.saxpy

  9 packages built:

- tests.cuda.cudaPackages.saxpy (tests.cuda.cudaPackagesGoogle.saxpy ,tests.cuda.cudaPackages_11.saxpy ,tests.cuda.cudaPackages_11_8.saxpy)
- tests.cuda.cudaPackages_11_4.saxpy
- tests.cuda.cudaPackages_11_5.saxpy
- tests.cuda.cudaPackages_11_6.saxpy
- tests.cuda.cudaPackages_11_7.saxpy
- tests.cuda.cudaPackages_12.saxpy (tests.cuda.cudaPackages_12_0.saxpy)
- tests.cuda.cudaPackages_12_1.saxpy
- tests.cuda.cudaPackages_12_2.saxpy
- tests.cuda.cudaPackages_12_3.saxpy

### Non-CUDA
```console
PR=280386; \
SYSTEM="aarch64-linux"; \
CUDA_SUPPORT="false"; \
CUDA_CAPABILITIES='[ ]'; \
nixpkgs-review pr "$PR" \
  --system "$SYSTEM" \
  --no-shell \
  --checkout commit \
  --allow aliases \
  --build-args "--max-jobs 1" \
  --skip-package-regex 'python3(\d){1,2}Packages\.(pytorch-pfn-extras|ffcv)' \
  --skip-package-regex 'python3(\d){1,2}Packages\.(shap|mlflow|optuna)' \
  --extra-nixpkgs-config "{
    allowUnfree = true;
    allowBroken = false;
    cudaSupport = ${CUDA_SUPPORT:-false};
    cudaCapabilities = ${CUDA_CAPABILITIES:-[]};
  }"
```
Result of `nixpkgs-review pr 280386 --extra-nixpkgs-config '{
    allowUnfree = true;
    allowBroken = false;
    cudaSupport = false;
    cudaCapabilities = [ ];
  }'` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages marked as broken and skipped:

- tests.cuda.cudaPackages_10.saxpy
- tests.cuda.cudaPackages_10_0.saxpy
- tests.cuda.cudaPackages_10_1.saxpy
- tests.cuda.cudaPackages_10_2.saxpy
- tests.cuda.cudaPackages_11_0.saxpy
- tests.cuda.cudaPackages_11_1.saxpy
- tests.cuda.cudaPackages_11_2.saxpy
- tests.cuda.cudaPackages_11_3.saxpy

  9 packages built:

- tests.cuda.cudaPackages.saxpy (tests.cuda.cudaPackagesGoogle.saxpy ,tests.cuda.cudaPackages_11.saxpy ,tests.cuda.cudaPackages_11_8.saxpy)
- tests.cuda.cudaPackages_11_4.saxpy
- tests.cuda.cudaPackages_11_5.saxpy
- tests.cuda.cudaPackages_11_6.saxpy
- tests.cuda.cudaPackages_11_7.saxpy
- tests.cuda.cudaPackages_12.saxpy (tests.cuda.cudaPackages_12_0.saxpy)
- tests.cuda.cudaPackages_12_1.saxpy
- tests.cuda.cudaPackages_12_2.saxpy
- tests.cuda.cudaPackages_12_3.saxpy
