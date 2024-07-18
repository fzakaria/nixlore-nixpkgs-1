From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ffmpeg_7: fix darwin build
Date: Thu, 18 Jul 2024 18:49:18 +0000
Message-ID: <322724.rc1683332583@nixpkgs.nixlore.dev>
In-Reply-To: <322724.rc1655574783@nixpkgs.nixlore.dev>
References: <322724@nixpkgs.nixlore.dev> <322724.rc1655574783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322724#discussion_r1683332583
X-GitHub-Login: jopejoe1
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

https://github.com/mpeg5/xeve/issues/117

and from reading the cmake file
