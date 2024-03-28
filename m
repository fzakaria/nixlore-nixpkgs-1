From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] libfprint*: update to 1.94.7
Date: Thu, 28 Mar 2024 08:34:30 +0000
Message-ID: <299624.rc1542512340@nixpkgs.nixlore.dev>
In-Reply-To: <299624.patch.ec61717cbd4f@nixpkgs.nixlore.dev>
References: <299624@nixpkgs.nixlore.dev> <299624.patch.ec61717cbd4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299624#discussion_r1542512340
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libfprint-tod/default.nix b/pkgs/development/libraries/libfprint-tod/default.nix
> @@ -5,33 +5,22 @@
> [...]
>  # external .so's.
> -libfprint.overrideAttrs ({ postPatch ? "", mesonFlags ? [], ... }: let
> -  version = "1.90.7+git20210222+tod1";
> -in  {
> +libfprint.overrideAttrs (old: rec {
>    pname = "libfprint-tod";
> -  inherit version;
> +  version = "1.94.7+tod1";

Newer versions of libfprint+tod have problems with enrolling fingerprints and upstream refuses to fix this issue, so we can never update beyond `1.90.7+git20210222+tod1`.

https://github.com/NixOS/nixpkgs/issues/175212#issuecomment-1175119104
https://gitlab.freedesktop.org/libfprint/libfprint/-/issues/484
