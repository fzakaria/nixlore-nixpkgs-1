From: "ruro" <ruro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] fix `release-cuda` eval errors
Date: Mon, 17 Feb 2025 16:56:26 +0000
Message-ID: <379768.rc1958541925@nixpkgs.nixlore.dev>
In-Reply-To: <379768.rc1954413646@nixpkgs.nixlore.dev>
References: <379768@nixpkgs.nixlore.dev> <379768.rc1954413646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379768#discussion_r1958541925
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

I don't think it's possible to implement something like `isRequireFile` in a robust way, so I am marking this as resolved for now (unless you have any suggestions).
