From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cudaPackages: drop some runfile dependencies and fix a few builds
Date: Mon, 04 Dec 2023 16:47:18 +0000
Message-ID: <272063.c1839048851@nixpkgs.nixlore.dev>
In-Reply-To: <272063@nixpkgs.nixlore.dev>
References: <272063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272063#issuecomment-1839048851
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting the following eval error from `Nixpkgs-review`.

EDIT: I suspect it's because it references `cudatoolkit-10.2.89` it's trying to reference a redistributable within the CUDA 10.x package set?

```console
error:
       … while querying the derivation named 'dcgm-3.2.5'

       … while calling the 'getAttr' builtin

         at /derivation-internal.nix:19:19:

           18|       value = commonAttrs // {
           19|         outPath = builtins.getAttr outputName strict;
             |                   ^
           20|         drvPath = strict.drvPath;

       … while calling the 'derivationStrict' builtin

         at /derivation-internal.nix:9:12:

            8|
            9|   strict = derivationStrict drvAttrs;
             |            ^
           10|

       … while evaluating derivation 'dcgm-3.2.5'
         whose name attribute is located at /home/connorbaker/.cache/nixpkgs-review/pr-272063/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:348:7

       … while evaluating attribute 'EXTRA_CUDA_PATHS' of derivation 'dcgm-3.2.5'

         at /home/connorbaker/.cache/nixpkgs-review/pr-272063/nixpkgs/pkgs/os-specific/linux/dcgm/default.nix:98:3:

           97|   # Add our paths to the CUDA paths so FindCuda.cmake can find them.
           98|   EXTRA_CUDA_PATHS = lib.concatMapStringsSep "\n" mkAppendCudaPaths cudaPackageSetByVersion;
             |   ^
           99|   prePatch = ''

       … from call site

         at /home/connorbaker/.cache/nixpkgs-review/pr-272063/nixpkgs/pkgs/os-specific/linux/dcgm/default.nix:98:22:

           97|   # Add our paths to the CUDA paths so FindCuda.cmake can find them.
           98|   EXTRA_CUDA_PATHS = lib.concatMapStringsSep "\n" mkAppendCudaPaths cudaPackageSetByVersion;
             |                      ^
           99|   prePatch = ''

       … while calling 'concatMapStringsSep'

         at /home/connorbaker/.cache/nixpkgs-review/pr-272063/nixpkgs/lib/strings.nix:117:5:

          116|     # List of input strings
          117|     list: concatStringsSep sep (map f list);
             |     ^
          118|

       … while calling 'mkAppendCudaPaths'

         at /home/connorbaker/.cache/nixpkgs-review/pr-272063/nixpkgs/pkgs/os-specific/linux/dcgm/default.nix:65:23:

           64|   # Builds CMake code to add CUDA paths for include and lib.
           65|   mkAppendCudaPaths = { version, pkgSet }:
             |                       ^
           66|     let

       … while evaluating derivation 'cuda-combined-10'
         whose name attribute is located at /home/connorbaker/.cache/nixpkgs-review/pr-272063/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:348:7

       … while evaluating attribute 'paths' of derivation 'cuda-combined-10'

         at /home/connorbaker/.cache/nixpkgs-review/pr-272063/nixpkgs/pkgs/os-specific/linux/dcgm/default.nix:74:9:

           73|         name = "cuda-combined-${version}";
           74|         paths = pkgSet;
             |         ^
           75|       };

       … while evaluating derivation 'cudatoolkit-10.2.89'
         whose name attribute is located at /home/connorbaker/.cache/nixpkgs-review/pr-272063/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:348:7

       … while evaluating attribute 'depsTargetTargetPropagated' of derivation 'cudatoolkit-10.2.89'

         at /home/connorbaker/.cache/nixpkgs-review/pr-272063/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:403:7:

          402|       propagatedBuildInputs       = elemAt (elemAt propagatedDependencies 1) 1;
          403|       depsTargetTargetPropagated  = elemAt (elemAt propagatedDependencies 2) 0;
             |       ^
          404|

       … while evaluating derivation 'setup-cuda-hook'
         whose name attribute is located at /home/connorbaker/.cache/nixpkgs-review/pr-272063/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:348:7

       … while evaluating attribute 'cudartInclude' of derivation 'setup-cuda-hook'

         at /home/connorbaker/.cache/nixpkgs-review/pr-272063/nixpkgs/pkgs/development/compilers/cudatoolkit/extension.nix:72:11:

           71|           # - the static library, which is in the static output
           72|           substitutions.cudartInclude = "${final.cuda_cudart.dev}";
             |           ^
           73|           substitutions.cudartLib = "${final.cuda_cudart.lib}";

       error: attribute 'cuda_cudart' missing

       at /home/connorbaker/.cache/nixpkgs-review/pr-272063/nixpkgs/pkgs/development/compilers/cudatoolkit/extension.nix:72:44:

           71|           # - the static library, which is in the static output
           72|           substitutions.cudartInclude = "${final.cuda_cudart.dev}";
             |                                            ^
           73|           substitutions.cudartLib = "${final.cuda_cudart.lib}";
https://github.com/NixOS/nixpkgs/pull/272063 failed to build: Failed to list packages: nix-env failed with exit code 1
```
