From: "ruro" <ruro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] fix `release-cuda` eval errors
Date: Tue, 11 Mar 2025 19:04:54 +0000
Message-ID: <379768.rc1989965534@nixpkgs.nixlore.dev>
In-Reply-To: <379768.rc1988226601@nixpkgs.nixlore.dev>
References: <379768@nixpkgs.nixlore.dev> <379768.rc1988226601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379768#discussion_r1989965534
X-GitHub-Login: ruro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/release-cuda.nix b/pkgs/top-level/release-cuda.nix
> @@ -68,12 +71,61 @@ let
> [...]
> +      knownBrokenConditions =
> +        conds: drv: builtins.any (cond: drv.brokenConditions.${cond} or false) conds;
> +    in
> +    [
> +      # TensorRT currently can't be built on hydra/nix-community builders due to requiring the user
> +      # to explicitly agree to the NVIDIA TensorRT License (and a developer account on developer.nvidia.com)
> +      # See https://docs.nvidia.com/deeplearning/tensorrt/latest/reference/sla.html
> +      (drv: matchCudaPackageByName "tensorrt[^\.]*")

I don't think `hasPrefix` works too well here, because we want to match not only `cudaPackages.tensorrt`, but also `cudaPackages_11.tensorrt`, `cudaPackages.tensorrt_10_3`, `cudaPackages_11.tensorrt_10_3`, etc.

`mapAttrsRecursive` provides each attribute path as a list (like `["cudaPackages_11", "tensorrt_10_3"]`), so we could hypothetically match/unpack attribute paths of lenght 2 and then check the first attrname with `hasPrefix "cudaPackages"` and second attrname with `hasPrefix "tensorrt"`, but I am not sure if that is simpler than just a single regex match.
