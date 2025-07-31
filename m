From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] {_cuda.extensions,pkgsCuda,pkgsForCudaArch}: init
Date: Thu, 31 Jul 2025 06:27:32 +0000
Message-ID: <406568.c3138710579@nixpkgs.nixlore.dev>
In-Reply-To: <406568@nixpkgs.nixlore.dev>
References: <406568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406568#issuecomment-3138710579
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says fc2c3507992c3e5c6d9e260f9a727576e553dd0c `cudaPackages: fix package set leakage` introduced a minor eval failure as missing attribute dereference:
```
$ nix eval --impure --expr 'with import ./. {}; cudaPackages_11_0.tests.test-opencv-then-torch.buildCommand'
evaluation warning: CUDA versions older than 12.0 will be removed in Nixpkgs 25.05; see the 24.11 release notes for more information
evaluation warning: CUDA versions older than 12.0 will be removed in Nixpkgs 25.05; see the 24.11 release notes for more information
error:
       … while evaluating the attribute 'tests.test-opencv-then-torch.buildCommand'
         at /tmp/nb/nixpkgs/pkgs/build-support/trivial-builders/default.nix:80:17:
           79|         enableParallelBuilding = true;
           80|         inherit buildCommand name;
             |                 ^
           81|         passAsFile = [ "buildCommand" ] ++ (derivationArgs.passAsFile or [ ]);

       … while calling the 'getAttr' builtin
         at <nix/derivation-internal.nix>:50:17:
           49|     value = commonAttrs // {
           50|       outPath = builtins.getAttr outputName strict;
             |                 ^
           51|       drvPath = strict.drvPath;

       … while calculating requiredPythonModules for python3.13-torch-2.7.1:

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: attribute 'cuda_nvcc' missing
       at /tmp/nb/nixpkgs/pkgs/development/python-modules/triton/default.nix:144:44:
          143|       TRITON_NVDISASM_PATH = lib.getExe' cudaPackages.cuda_nvdisasm "nvdisasm";
          144|       TRITON_CUDACRT_PATH = lib.getInclude cudaPackages.cuda_nvcc;
             |                                            ^
          145|       TRITON_CUDART_PATH = lib.getInclude cudaPackages.cuda_cudart;
```
