From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Bump fprintd-tod and libfprintd-tod
Date: Tue, 30 Jul 2024 15:22:05 +0000
Message-ID: <328139.rc1697158595@nixpkgs.nixlore.dev>
In-Reply-To: <328139.patch.681aaa928007@nixpkgs.nixlore.dev>
References: <328139@nixpkgs.nixlore.dev> <328139.patch.681aaa928007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328139#discussion_r1697158595
X-GitHub-Login: hmenke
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

Quoting [my comment](https://github.com/NixOS/nixpkgs/pull/299624#discussion_r1542512340) from https://github.com/NixOS/nixpkgs/pull/299624 (seemingly duplicate of this PR)

> Newer versions of libfprint+tod have problems with enrolling fingerprints and upstream refuses to fix this issue, so we can never update beyond `1.90.7+git20210222+tod1`.
> 
> [#175212 (comment)](https://github.com/NixOS/nixpkgs/issues/175212#issuecomment-1175119104) https://gitlab.freedesktop.org/libfprint/libfprint/-/issues/484

Anyway, my laptop with Goodix fingerprint reader was recently stolen, so I no longer have any stake in this discussion.
