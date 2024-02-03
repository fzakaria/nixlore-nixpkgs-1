From: "NetaliDev" <NetaliDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/zammad: refactor package, module and nixos-test
Date: Sat, 03 Feb 2024 14:00:49 +0000
Message-ID: <277456.rc1477069293@nixpkgs.nixlore.dev>
In-Reply-To: <277456.rc1463300412@nixpkgs.nixlore.dev>
References: <277456@nixpkgs.nixlore.dev> <277456.rc1463300412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277456#discussion_r1477069293
X-GitHub-Login: NetaliDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/development/zammad.nix b/nixos/modules/services/development/zammad.nix
> @@ -198,12 +229,10 @@ in
> [...]
>    config = mkIf cfg.enable {
> -
>      services.zammad.database.settings = {
>        production = mapAttrs (_: v: mkDefault v) (filterNull {
>          adapter = {
>            PostgreSQL = "postgresql";
> -          MySQL = "mysql2";
>          }.${cfg.database.type};

Also fixed.
