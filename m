From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torch: switch to apple-sdk_13
Date: Sat, 09 Nov 2024 03:21:59 +0000
Message-ID: <351778.rc1835234594@nixpkgs.nixlore.dev>
In-Reply-To: <351778.patch.61220d768de8@nixpkgs.nixlore.dev>
References: <351778@nixpkgs.nixlore.dev> <351778.patch.61220d768de8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351778#discussion_r1835234594
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/default.nix b/pkgs/development/python-modules/torch/default.nix
> @@ -364,6 +364,9 @@ buildPythonPackage rec {
>    # NB technical debt: building without NNPACK as workaround for missing `six`
>    USE_NNPACK = 0;
>  
> +  # Explicitly enable MPS for Darwin
> +  USE_MPS = setBool stdenv.hostPlatform.isDarwin;

Maybe at some point we should move these to env, and use `optionalAttrs` for platform-specific stuff, because the way we do it now we trigger a useless rebuild on linux. But that's OK.
