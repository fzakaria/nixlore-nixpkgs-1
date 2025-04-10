From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xivlauncher: init module, add gamemode support
Date: Thu, 10 Apr 2025 17:38:04 +0000
Message-ID: <396815.rc2037942035@nixpkgs.nixlore.dev>
In-Reply-To: <396815.rc2037885965@nixpkgs.nixlore.dev>
References: <396815@nixpkgs.nixlore.dev> <396815.rc2037885965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396815#discussion_r2037942035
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

hm. ok, specific question: are there negative side-effects to including the gamemode libraries with `xivlauncher` if you haven't enabled system-wide gamemode support?
