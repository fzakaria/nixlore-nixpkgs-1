From: "ymatsiuk" <ymatsiuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Bump fprintd-tod and libfprintd-tod
Date: Wed, 31 Jul 2024 08:34:05 +0000
Message-ID: <328139.rc1698119421@nixpkgs.nixlore.dev>
In-Reply-To: <328139.rc1697158595@nixpkgs.nixlore.dev>
References: <328139@nixpkgs.nixlore.dev> <328139.rc1697158595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328139#discussion_r1698119421
X-GitHub-Login: ymatsiuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libfprint-tod/default.nix b/pkgs/development/libraries/libfprint-tod/default.nix
> @@ -5,9 +5,11 @@
> [...]
>  # for the curious, "tod" means "Touch OEM Drivers" meaning it can load
>  # external .so's.
> -libfprint.overrideAttrs ({ postPatch ? "", mesonFlags ? [], ... }: let
> -  version = "1.90.7+git20210222+tod1";
> -in  {
> +libfprint.overrideAttrs ({ postPatch ? "", mesonFlags ? [ ], ... }:
> +let
> +  version = "1.94.7+tod1";

> > Newer versions of libfprint+tod have problems with enrolling fingerprints and upstream refuses to fix this issue, so we can never update beyond `1.90.7+git20210222+tod1`.
> > [#175212 (comment)](https://github.com/NixOS/nixpkgs/issues/175212#issuecomment-1175119104) https://gitlab.freedesktop.org/libfprint/libfprint/-/issues/484

I took a closer look at these :point_up: 
IIRC we're using a [fork](https://gitlab.freedesktop.org/3v1n0/libfprint/-/blob/tod/README.tod.md) of libfprint for tod devices, so I do understand why [this](https://gitlab.freedesktop.org/libfprint/libfprint/-/issues/484) got closed (it was reported into the wrong repo, since libfprint never supported tod :shrug:). `libfprint-tod` package is the modified `libfprint` that supports external drivers and `fprintd-tod` is the upstream `fprintd` with `libfprint-tod` injected in place of `libfprint`. With all that said, I can't see any problems with bumping versions. Please correct me if I'm wrong :slightly_smiling_face:
