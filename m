From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/roundcube: eliminate extra postgres package for local databases
Date: Wed, 24 Apr 2024 20:27:36 +0000
Message-ID: <278152.rc1578484699@nixpkgs.nixlore.dev>
In-Reply-To: <278152.rc1576808066@nixpkgs.nixlore.dev>
References: <278152@nixpkgs.nixlore.dev> <278152.rc1576808066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278152#discussion_r1578484699
X-GitHub-Login: ckiee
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

ohhh! that makes sense. sorry for the misunderstanding, sleepy :PP 

pushed a fixed version now. there's like 3 other modules/packages that need the same treatment but that's some other time
