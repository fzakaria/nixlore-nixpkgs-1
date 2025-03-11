From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] fix `release-cuda` eval errors
Date: Tue, 11 Mar 2025 22:06:11 +0000
Message-ID: <379768.rc1990187615@nixpkgs.nixlore.dev>
In-Reply-To: <379768.rc1988226601@nixpkgs.nixlore.dev>
References: <379768@nixpkgs.nixlore.dev> <379768.rc1988226601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379768#discussion_r1990187615
X-GitHub-Login: SomeoneSerge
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

Ah right this acts on attribute paths. Well the reason I'm hesitant to use regex is that there's recently been a conversation on matrix about libc++ and libstdc++ (and so builtins.match) regexps having different behaviour in some edge cases, and I thought maybe it's a good idea to just start avoiding them generally
