From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] engelsystem: 3.4.1 -> 3.5.0
Date: Sun, 17 Mar 2024 13:20:41 +0000
Message-ID: <296617.rc1527509116@nixpkgs.nixlore.dev>
In-Reply-To: <296617.patch.c4e1ffb96bc0@nixpkgs.nixlore.dev>
References: <296617@nixpkgs.nixlore.dev> <296617.patch.c4e1ffb96bc0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296617#discussion_r1527509116
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/engelsystem.nix b/nixos/modules/services/web-apps/engelsystem.nix
> @@ -99,7 +101,7 @@ in {
>        '';
>  
>      services.phpfpm.pools.engelsystem = {
> -      phpPackage = pkgs.php81;
> +      phpPackage = phpExt;

`pkgs.php` can be used directly all the extensions are already enabled by default (or if we want to keep it minimal, the `++ enabled` can be dropped and all the needed extensions should be added). Same for `pkgs/servers/web-apps/engelsystem/default.nix`.
