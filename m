From: "deviant" <deviant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] libfprint*: update to 1.94.7
Date: Thu, 28 Mar 2024 16:12:27 +0000
Message-ID: <299624.rc1543242899@nixpkgs.nixlore.dev>
In-Reply-To: <299624.rc1542512340@nixpkgs.nixlore.dev>
References: <299624@nixpkgs.nixlore.dev> <299624.rc1542512340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299624#discussion_r1543242899
X-GitHub-Login: deviant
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

That's unfortunate! I think what I'll do is create a second, version-pinned `libfprint-tod`, so we can continue updating it (`1.90.7+git20210222+tod1` is 3 years old at this point, and has at least one serious issue for me that's been fixed since— it breaks after a single fingerprint attempt rather than allowing me to try authenticating again), whilst still allowing users of buggy proprietary drivers (which the `libfrpint-tod` author understandably cannot fix) to use their hardware.
