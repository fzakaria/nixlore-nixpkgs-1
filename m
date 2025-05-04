From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.omnigres: init at 0-unstable-2025-05-16
Date: Sun, 04 May 2025 10:35:35 +0000
Message-ID: <404027.rc2072580918@nixpkgs.nixlore.dev>
In-Reply-To: <404027.patch.c4381dafbc17@nixpkgs.nixlore.dev>
References: <404027@nixpkgs.nixlore.dev> <404027.patch.c4381dafbc17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404027#discussion_r2072580918
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/omnigres.nix b/pkgs/servers/sql/postgresql/ext/omnigres.nix
> @@ -0,0 +1,87 @@
> [...]
> +  # TODO: enable this later
> +  # postgresqlTestExtension,
> +  python3,
> +  readline,
> +  stdenv,
> +  zlib,
> +  # Package options
> +  pg_version ? "17"

This seems to be unused. Also, if you need the pg version, you should get it from `postgresql.version`, because everything `postgresql/ext/` will be available for all PG versions. `postgresql` will be the "right" one.

Also note that, depending on what you'll need it for there is also a passthru on postgresql called `psqlSchema`, which defaults to `lib.versions.major version;`. This is not really to be used as a version, though, but more like a way to put data for different PG major versions in different folders. It's used by the NixOS module.
