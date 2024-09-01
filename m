From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python312Packages.numpy_2: 2.0.1 -> 2.1.0
Date: Sun, 01 Sep 2024 19:41:11 +0000
Message-ID: <336284.rc1740183495@nixpkgs.nixlore.dev>
In-Reply-To: <336284.patch.4865fc4870b2@nixpkgs.nixlore.dev>
References: <336284@nixpkgs.nixlore.dev> <336284.patch.4865fc4870b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336284#discussion_r1740183495
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/numba/default.nix b/pkgs/development/python-modules/numba/default.nix
> @@ -68,18 +80,19 @@ buildPythonPackage rec {
> [...]
>      autoAddDriverRunpath
>      cudaPackages.cuda_nvcc
>    ];
>  
> -  buildInputs = lib.optionals cudaSupport [ cudaPackages.cuda_cudart ];
> +  buildInputs = [
> +    # Not propagating it, because it numba can work with either numpy_2 or numpy_1
> +    numpy_2

:-1:

fixed in https://github.com/NixOS/nixpkgs/pull/338884
