From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/{libeufin,roundcube,immich}: fix postgresql.package regression
Date: Sun, 22 Jun 2025 09:32:21 +0000
Message-ID: <418514.rc2160278925@nixpkgs.nixlore.dev>
In-Reply-To: <418514.patch.62d2b6d593fe@nixpkgs.nixlore.dev>
References: <418514@nixpkgs.nixlore.dev> <418514.patch.62d2b6d593fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418514#discussion_r2160278925
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/immich.nix b/nixos/modules/services/web-apps/immich.nix
> @@ -46,6 +46,9 @@ let
>      mkOption
>      mkEnableOption
>      ;
> +
> +  postgresqlPackage =
> +    if cfg.database.enable then config.services.postgresql.package else pkgs.postgresql;

```shellSession
$ nix-build -A nixosTests.immich

       … while evaluating the option `nodes.machine.system.build.toplevel':

       … while evaluating definitions from `/home/kuroko/nixpkgs/nixos/modules/system/activation/top-level.nix':

       … while evaluating the option `nodes.machine.warnings':

       … while evaluating definitions from `/home/kuroko/nixpkgs/nixos/modules/system/boot/systemd.nix':

       … while evaluating the option `nodes.machine.systemd.services.postgresql.serviceConfig':

       … while evaluating definitions from `/home/kuroko/nixpkgs/nixos/modules/services/databases/postgresql.nix':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: Package ‘pgvecto-rs-0.3.0’ in /home/kuroko/nixpkgs/pkgs/servers/sql/postgresql/ext/pgvecto-rs/package.nix:126 is marked as broken, refusing to evaluate.
```

From [pgvecto-rs](https://github.com/NixOS/nixpkgs/blob/129d9338e572e7ddbf171d609c6d553b48d84f12/pkgs/servers/sql/postgresql/ext/pgvecto-rs/package.nix#L118-L125):

```nix
      # Upstream removed support for PostgreSQL 13 on 0.3.0: https://github.com/tensorchord/pgvecto.rs/issues/343
      broken =
        (lib.versionOlder postgresql.version "14")
        ||
          # PostgreSQL 17 support issue upstream: https://github.com/tensorchord/pgvecto.rs/issues/607
          # Check after next package update.
          lib.versionAtLeast postgresql.version "17" && finalAttrs.version == "0.3.0";
```

This was apparently broken even before this change as pg17 is the default, now. This shouldn't be a blocker for this PR, though.
