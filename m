From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/roundcube: eliminate extra postgres package for local databases
Date: Wed, 24 Apr 2024 07:04:17 +0000
Message-ID: <278152.rc1577383809@nixpkgs.nixlore.dev>
In-Reply-To: <278152.rc1576808066@nixpkgs.nixlore.dev>
References: <278152@nixpkgs.nixlore.dev> <278152.rc1576808066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278152#discussion_r1577383809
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

> my case is services.postgresql.package is customized to postgresql_14_jit which isn't the default, but before this patch pkgs.postgresql would duplicate 14_jit and make my system closure bigger,

I think there's a misunderstanding: I fully agree with what you're saying. However, the `if`/`else` for `postgresBinary` doesn't seem needed. Just set it to `psql` and you're good since `config.services.postgres.package` is already in path (and the option has a default, so it also exists if you're using a remote database and no local postgresql).
