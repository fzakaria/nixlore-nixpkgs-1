From: "drakon64" <drakon64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xivlauncher: init module, add gamemode support
Date: Thu, 10 Apr 2025 17:40:07 +0000
Message-ID: <396815.rc2037945671@nixpkgs.nixlore.dev>
In-Reply-To: <396815.rc2037885965@nixpkgs.nixlore.dev>
References: <396815@nixpkgs.nixlore.dev> <396815.rc2037885965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396815#discussion_r2037945671
X-GitHub-Login: drakon64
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

You get stuck in a loop of GameMode trying to perform actions that require root and asking for credentials, which you can't cancel because the credentials prompt re-appears
