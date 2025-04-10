From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xivlauncher: init module, add gamemode support
Date: Thu, 10 Apr 2025 17:57:46 +0000
Message-ID: <396815.rc2037973465@nixpkgs.nixlore.dev>
In-Reply-To: <396815.rc2037885965@nixpkgs.nixlore.dev>
References: <396815@nixpkgs.nixlore.dev> <396815.rc2037885965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396815#discussion_r2037973465
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xi/xivlauncher/package.nix b/pkgs/by-name/xi/xivlauncher/package.nix
> @@ -72,7 +73,7 @@ buildDotnetModule rec {
>        let
>          steam-run =
>            (steam.override {
> -            extraPkgs = pkgs: [ pkgs.libunwind ];
> +            extraPkgs = pkgs: [ pkgs.libunwind ] ++ lib.optional useGameMode pkgs.gamemode;

ugh, that's frustrating. (I wonder if something like https://github.com/goatcorp/XIVLauncher.Core/pull/76 would improve the situation, but I guess it would presumably still prompt once, which is less than ideal.)
