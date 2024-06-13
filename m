From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama.tests: fix the eval
Date: Thu, 13 Jun 2024 09:22:03 +0000
Message-ID: <319518.c2165103623@nixpkgs.nixlore.dev>
In-Reply-To: <319518@nixpkgs.nixlore.dev>
References: <319518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319518#issuecomment-2165103623
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[nix-shell:~/.cache/nixpkgs-review/pr-319518/nixpkgs]$ nix-build -A ollama.tests
error:
       … while calling the 'derivationStrict' builtin

         at /builtin/derivation.nix:9:12: (source not available)

       … while evaluating derivation 'ollama-0.1.42'
         whose name attribute is located at /home/kirillvr/.cache/nixpkgs-review/pr-319518/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:331:7

       … while evaluating attribute 'CUDACXX' of derivation 'ollama-0.1.42'

         at /home/kirillvr/.cache/nixpkgs-review/pr-319518/nixpkgs/pkgs/by-name/ol/ollama/package.nix:139:3:

          138|   CUDA_LIB_DIR = "${cudaToolkit}/lib";
          139|   CUDACXX = "${cudaToolkit}/bin/nvcc";
             |   ^
          140|   CUDAToolkit_ROOT = cudaToolkit;

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: Package ‘cuda-merged-12.2’ in /home/kirillvr/.cache/nixpkgs-review/pr-319518/nixpkgs/pkgs/development/cuda-modules/cudatoolkit/redist-wrapper.nix:83 has an unfree license (‘CUDA EULA’), refusing to evaluate.
```
