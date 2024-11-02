From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] postgresqlPackages.timescaledb: 2.14.2 -> 2.17.2; adopt, nixfmt; postgresqlPackages.timescaledb_toolkit: 1.18.0 -> 1.19.0
Date: Sat, 02 Nov 2024 21:23:44 +0000
Message-ID: <348223.rc1826843832@nixpkgs.nixlore.dev>
In-Reply-To: <348223.patch.993b24e1a106@nixpkgs.nixlore.dev>
References: <348223@nixpkgs.nixlore.dev> <348223.patch.993b24e1a106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348223#discussion_r1826843832
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/timescaledb.nix b/pkgs/servers/sql/postgresql/ext/timescaledb.nix
> @@ -32,16 +51,18 @@ stdenv.mkDerivation rec {
> [...]
> +    maintainers = [ maintainers.kirillrdy ];
>      platforms = postgresql.meta.platforms;
>      license = with licenses; if enableUnfree then tsl else asl20;
> -    broken = versionOlder postgresql.version "13" ||
> +    broken = versionOlder postgresql.version "14" ||
>        # timescaledb supports PostgreSQL 17 from 2.17.0 on:
>        # https://github.com/timescale/timescaledb/releases/tag/2.17.0
>        # We can't upgrade to it, yet, because this would imply dropping support for

You can remove the whole part about `versionAtLeast ... "17"` and the 4 line comment now, I guess.
