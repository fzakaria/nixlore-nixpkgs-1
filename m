From: "ruro" <ruro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] fix `release-cuda` eval errors
Date: Fri, 14 Feb 2025 18:41:05 +0000
Message-ID: <379768.rc1956578917@nixpkgs.nixlore.dev>
In-Reply-To: <379768.rc1954413646@nixpkgs.nixlore.dev>
References: <379768@nixpkgs.nixlore.dev> <379768.rc1954413646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379768#discussion_r1956578917
X-GitHub-Login: ruro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/release-cuda.nix b/pkgs/top-level/release-cuda.nix
> @@ -69,98 +72,147 @@ let
> [...]
> +      knownBrokenConditions =
> +        conds: drv: builtins.any (cond: drv.brokenConditions.${cond} or false) conds;
> +    in
> +    [
> +      # TensorRT currently can't be built on hydra/nix-community builders due to requiring the user
> +      # to explicitly agree to the NVIDIA TensorRT License (and a developer account on developer.nvidia.com)
> +      # See https://docs.nvidia.com/deeplearning/tensorrt/latest/reference/sla.html
> +      (drv: matchCudaPackageByName "tensorrt[^\.]*")

You mean in case TensorRT changes its license one day?

Also, is `isRequireFile` a thing? I couldn't find anything like that by grepping in nixpkgs.

AFAIK, `requireFile` is just a thin wrapper around a `stdenvNoCC.mkDerivation` FOD that prints an error if you try to build it. I am not sure if there is any way to dynamically detect it.
