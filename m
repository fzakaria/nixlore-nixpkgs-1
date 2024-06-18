From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vkd3d-proton: update and adopt
Date: Tue, 18 Jun 2024 09:03:06 +0000
Message-ID: <319877.rc1644108487@nixpkgs.nixlore.dev>
In-Reply-To: <319877.patch.29e4c7edfa79@nixpkgs.nixlore.dev>
References: <319877@nixpkgs.nixlore.dev> <319877.patch.29e4c7edfa79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319877#discussion_r1644108487
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vk/vkd3d-proton/package.nix b/pkgs/by-name/vk/vkd3d-proton/package.nix
> @@ -31,21 +25,18 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    # these are both embedded in the output files; they are obtained via
> -    # vkd3dBuild = $(git describe --always --exclude='*' --abbrev=15 --dirty=0)
> -    # vkd3dVersion = $(git describe --always --tags --dirty=+)
> -    inherit (finalAttrs.src) rev; # Change this to raw rev when needed
> -    vkd3dBuild = lib.substring 0 15 rev;
> -    vkd3dVersion = "v2.11.1-135-g${lib.substring 0 8 rev}";
> -  in ''
> +  prePatch = ''

This should be postPatch
