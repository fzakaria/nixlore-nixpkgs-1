From: "tfmoraes" <tfmoraes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.openai-triton: 2.0.0 -> 2.1.0
Date: Fri, 08 Dec 2023 14:08:49 +0000
Message-ID: <272364.c1847226331@nixpkgs.nixlore.dev>
In-Reply-To: <272364@nixpkgs.nixlore.dev>
References: <272364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272364#issuecomment-1847226331
X-GitHub-Login: tfmoraes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The previous run was with a rebase on master. Current branch:
> 
> ```
> ❯ nix build --impure --expr 'with import (builtins.getFlake github:tfmoraes/nixpkgs/triton_2.1.0) { config = { cudaSupport = true; cudaCapabilities = [ "8.6" ]; allowUnfree = true; }; }; python3Packages.torch'
> ...
> error: builder for '/nix/store/hvz0vfqk9j9agr2hj8bjk5ijvfx5a24f-python3.11-triton-2.1.0.drv' failed with exit code 1;
>        last 10 log lines:
>        > patching file lib/Conversion/TritonGPUToLLVM/TritonGPUToLLVMPass.cpp
>        > patching file lib/Dialect/TritonGPU/Transforms/AccelerateMatmul.cpp
>        > patching file lib/Dialect/TritonGPU/Transforms/OptimizeDotOperands.cpp
>        > patching file lib/Dialect/TritonGPU/Transforms/Pipeline.cpp
>        > patching file python/test/unit/operators/test_matmul.py
>        > patching file test/TritonGPU/dot-operands.mlir
>        > patching file unittest/Dialect/TritonGPU/SwizzleTest.cpp
>        > substituteStream(): WARNING: pattern 'add_subdirectory(FileCheck)' doesn't match anything in file 'bin/CMakeLists.txt'
>        > substitute(): ERROR: file 'python/triton/compiler.py' does not exist
>        > /nix/store/wr08yanv2bjrphhi5aai12hf2qz5kvic-stdenv-linux/setup: line 131: pop_var_context: head of shell_variables not a function context
>        For full logs, run 'nix log /nix/store/hvz0vfqk9j9agr2hj8bjk5ijvfx5a24f-python3.11-triton-2.1.0.drv'
> ```

That's strange. Because it's not doing `substituteInPlace` in `python/triton/compiler.py` but in `python/triton/compiler.py`. It's not even touching `python/triton/compiler.py`.
