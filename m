From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] fix `release-cuda` eval errors
Date: Fri, 28 Feb 2025 12:12:30 +0000
Message-ID: <379768.rc1975313196@nixpkgs.nixlore.dev>
In-Reply-To: <379768.rc1954416168@nixpkgs.nixlore.dev>
References: <379768@nixpkgs.nixlore.dev> <379768.rc1954416168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379768#discussion_r1975313196
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/release-cuda.nix b/pkgs/top-level/release-cuda.nix
> @@ -69,98 +72,147 @@ let
> [...]
> +      (drv: matchCudaPackageByName "tensorrt[^\.]*")
> +
> +      # It is expected that some combinations of CUDA and cuDNN versions aren't compatible,
> +      # so we don't want to count these "broken" derivations as eval errors
> +      (
> +        drv: path:
> +        matchCudaPackageByName "cudnn[^\.]*" path
> +        && knownBrokenConditions [ "CUDA version is too old" "CUDA version is too new" ] drv

> It seems that marking the packages as broken when the CUDA version doesn't match is a common pattern,

IIRC we started leaning towards the pattern of using `badPlatforms` instead of `broken` for these situations. But regarding the "package shouldn't exist", that's more by design: we (or at least I) wanted the attribute name set to be as static as possible, because evaluation errors are even harder to debug in Nix than "platform unsupported"
