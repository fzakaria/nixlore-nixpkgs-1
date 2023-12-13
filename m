From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/38] Backport 271078 to staging 23.11
Date: Wed, 13 Dec 2023 15:41:58 +0000
Message-ID: <273040.c1854169735@nixpkgs.nixlore.dev>
In-Reply-To: <273040@nixpkgs.nixlore.dev>
References: <273040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273040#issuecomment-1854169735
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [!Note]
>
> Template `nixpkgs-review` command:
>
> ```console
> PR=273040; \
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
## :clock1: `aarch64-darwin`

In progress.

## :clock1: `x86_64-darwin`

In progress.

## :clock1: `aarch64-linux`

### :white_check_mark: Jetson

Unsupported pending merge of #272784.

### :white_check_mark: Non-Jetson

Unsupported pending merge of #272784.

### :clock1: Non-CUDA

In progress.

## :x: `x86_64-linux`

### :clock1: Non-Jetson

In progress.

### :x: Non-CUDA

Failure is due to my explicitly passing an empty list for `cudaCapabilities`, which should not be done as it overrides the default prior to #272784, causing derivations which assume they will always be built with CUDA support (like `magma-cuda`) to fail with an out of bounds error when indexing into the empty list.
```console
$ PR=273040; SYSTEM="x86_64-linux"; CUDA_SUPPORT="false"; CUDA_CAPABILITIES='[ ]'; nixpkgs-review pr "$PR"   --system "$SYSTEM"   --no-shell   --checkout commit   --allow aliases   --build-args "--max-jobs 1"   --extra-nixpkgs-config "{
    allowUnfree = true;
    allowBroken = false;
    cudaSupport = ${CUDA_SUPPORT:-false};
    cudaCapabilities = ${CUDA_CAPABILITIES:-[]};
  }"
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs staging-23.11:refs/nixpkgs-review/0 pull/273040/head:refs/nixpkgs-review/1
$ git worktree add /home/connorbaker/.cache/nixpkgs-review/pr-273040-2/nixpkgs d8ed2baa7c48a75470e2093e6dfdf497ffa31d4c
Preparing worktree (detached HEAD d8ed2baa7c48)
Updating files: 100% (38204/38204), done.
HEAD is now at d8ed2baa7c48 cudaPackages.cudatoolkit: propagate the hook to nativeBuildInputs correctly
error:
       … while evaluating attribute 'magma-cuda'

         at /home/connorbaker/.cache/nixpkgs-review/pr-273040-2/nixpkgs/lib/attrsets.nix:488:14:

          487|     value:
          488|     { inherit name value; };
             |              ^
          489|

       … while evaluating attribute 'broken'

         at /nix/store/3mzsbqwxz6va3f0fwsbsvkahpp15w62y-nixpkgs-review/lib/python3.11/site-packages/nixpkgs_review/nix/evalAttrs.nix:39:20:

           38|           {
           39|             inherit exists broken;
             |                    ^
           40|             path = if !broken then maybePath.value else null;

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: list index 0 is out of bounds

       at «none»:0: (source not available)
https://github.com/NixOS/nixpkgs/pull/273040 failed to build: nix --extra-experimental-features nix-command no-url-literals --system x86_64-linux eval --nix-path nixpkgs=/home/connorbaker/.cache/nixpkgs-review/pr-273040-2/nixpkgs nixpkgs-overlays=/tmp/tmpbi17390e --json --impure --no-allow-import-from-derivation --expr (import /nix/store/3mzsbqwxz6va3f0fwsbsvkahpp15w62y-nixpkgs-review/lib/python3.11/site-packages/nixpkgs_review/nix/evalAttrs.nix { attr-json = /tmp/tmpbb0h7tim; }) failed to run, /tmp/tmpbb0h7tim was stored inspection
```
