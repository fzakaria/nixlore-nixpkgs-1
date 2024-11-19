From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] postgresqlPackages.timescaledb: 2.14.2 -> 2.17.2; adopt, nixfmt; postgresqlPackages.timescaledb_toolkit: 1.18.0 -> 1.19.0
Date: Tue, 19 Nov 2024 20:21:55 +0000
Message-ID: <348223.rc1849009570@nixpkgs.nixlore.dev>
In-Reply-To: <348223.patch.993b24e1a106@nixpkgs.nixlore.dev>
References: <348223@nixpkgs.nixlore.dev> <348223.patch.993b24e1a106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348223#discussion_r1849009570
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/timescaledb.nix b/pkgs/servers/sql/postgresql/ext/timescaledb.nix
> @@ -38,14 +57,11 @@ buildPostgresqlExtension rec {
> [...]
> -      # timescaledb supports PostgreSQL 17 from 2.17.0 on:
> -      # https://github.com/timescale/timescaledb/releases/tag/2.17.0
> -      # We can't upgrade to it, yet, because this would imply dropping support for
> -      # PostgreSQL 13, which is a breaking change.
> -      (versionAtLeast postgresql.version "17" && version == "2.14.2");
> +    broken =
> +      versionOlder postgresql.version "14"
> +      || (versionAtLeast postgresql.version "17" && version == "2.14.2");

Ah, sorry. The last line wasn't in the diff on my last comment, but the idea is to remove the whole "it's broken with v17". It's not anymore, right?

```suggestion
    broken = versionOlder postgresql.version "14";
```
