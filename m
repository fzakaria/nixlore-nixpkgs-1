From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ffmpeg_7: fix darwin build
Date: Wed, 26 Jun 2024 22:05:11 +0000
Message-ID: <322724.rc1655574783@nixpkgs.nixlore.dev>
In-Reply-To: <322724.patch.18fa507569ff@nixpkgs.nixlore.dev>
References: <322724@nixpkgs.nixlore.dev> <322724.patch.18fa507569ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322724#discussion_r1655574783
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xe/xevd/package.nix b/pkgs/by-name/xe/xevd/package.nix
> @@ -47,6 +47,6 @@ stdenv.mkDerivation (finalAttrs: {
>      pkgConfigModules = [ "xevd" ];
>      maintainers = with lib.maintainers; [ jopejoe1 ];
>      platforms = lib.platforms.all;
> -    broken = !stdenv.hostPlatform.isx86 || stdenv.hostPlatform.isDarwin;
> +    broken = !stdenv.hostPlatform.isx86 || !stdenv.cc.isGNU;

A comment with the error and/or an upstream reference would be great.
