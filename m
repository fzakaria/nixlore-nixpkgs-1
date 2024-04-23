From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/roundcube: eliminate extra postgres package for local databases
Date: Tue, 23 Apr 2024 19:45:11 +0000
Message-ID: <278152.rc1576808066@nixpkgs.nixlore.dev>
In-Reply-To: <278152.patch.bdde25986287@nixpkgs.nixlore.dev>
References: <278152@nixpkgs.nixlore.dev> <278152.patch.bdde25986287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278152#discussion_r1576808066
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/roundcube.nix b/nixos/modules/services/mail/roundcube.nix
> @@ -228,13 +228,15 @@ in
> [...]
>        {
>          after = [ "network-online.target" ];
>          wantedBy = [ "multi-user.target" ];
> +
> +        path = [ config.services.postgresql.package ];
>          script = let
> -          psql = "${lib.optionalString (!localDB) "PGPASSFILE=${cfg.database.passwordFile}"} ${pkgs.postgresql}/bin/psql ${lib.optionalString (!localDB) "-h ${cfg.database.host} -U ${cfg.database.username} "} ${cfg.database.dbname}";
> +          postgresBinary = if cfg.database.host == "localhost" then "psql" else "${pkgs.postgresql}/bin/psql";

On unstable `services.postgresql.package` has a default (`pkgs.postgresql`), so we should be able to use this option even if postgresql is unused. One distinction less to be made here.

Also, this would now add pkgs.postgresql & services.postgresql.package to the closure and that's not necessarily the same.

So I'd suggest to just use `psql` and add it to the path (as you've already done it).
