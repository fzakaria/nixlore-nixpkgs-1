From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python311Packages.{torch,torch-bin}: 2.3.1 -> 2.4.0
Date: Tue, 13 Aug 2024 08:49:33 +0000
Message-ID: <329836.rc1714916891@nixpkgs.nixlore.dev>
In-Reply-To: <329836.patch.1b6efd0fca4d@nixpkgs.nixlore.dev>
References: <329836@nixpkgs.nixlore.dev> <329836.patch.1b6efd0fca4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329836#discussion_r1714916891
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/default.nix b/pkgs/development/python-modules/torch/default.nix
> @@ -279,11 +286,11 @@ buildPythonPackage rec {
>            'message(FATAL_ERROR "Found NCCL header version and library version' \
>            'message(WARNING "Found NCCL header version and library version'
>      ''
> -    # Remove PyTorch's FindCUDAToolkit.cmake and to use CMake's default.
> -    # We do not remove the entirety of cmake/Modules_CUDA_fix because we need FindCUDNN.cmake.
> +    # Remove PyTorch's FindCUDAToolkit.cmake and use CMake's default.
> +    # NOTE: We do not remove cmake/Modules_CUDA_fix/upstream because PyTorch has patched CMakes FindCUDA.cmake to
> +    #   allow building with newer architectures (like sm_90a) and we want to keep that.

```suggestion
    # NOTE: Parts of pytorch rely on unmaintained FindCUDA.cmake
    # with custom patches to support e.g. newer architectures (sm_90a). We do want to delete vendored patches, but might have to keep them
    # until https://github.com/pytorch/pytorch/issues/76082 is addressed
```
