From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Bump fprintd-tod and libfprintd-tod
Date: Wed, 14 Aug 2024 16:27:49 +0000
Message-ID: <328139.rc1717233562@nixpkgs.nixlore.dev>
In-Reply-To: <328139.rc1697158595@nixpkgs.nixlore.dev>
References: <328139@nixpkgs.nixlore.dev> <328139.rc1697158595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328139#discussion_r1717233562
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

As mentioned above, my laptop with Goodix fingerprint reader was stolen, so you may go ahead, but please be aware that others may hit the enrollment issue I quoted, so be prepared to roll it back.
