From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] fix `release-cuda` eval errors
Date: Sat, 15 Feb 2025 11:24:49 +0000
Message-ID: <379768.rc1957095625@nixpkgs.nixlore.dev>
In-Reply-To: <379768.rc1954413646@nixpkgs.nixlore.dev>
References: <379768@nixpkgs.nixlore.dev> <379768.rc1954413646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379768#discussion_r1957095625
X-GitHub-Login: SomeoneSerge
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

> Also, is isRequireFile a thing? I couldn't find anything like that by grepping in nixpkgs.

No, sorry, I made that up for brevity
