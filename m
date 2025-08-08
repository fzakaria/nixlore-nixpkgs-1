From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] postgresqlPackages: fix update scripts with PG versioning scheme
Date: Fri, 08 Aug 2025 10:18:29 +0000
Message-ID: <422133.rc2262554836@nixpkgs.nixlore.dev>
In-Reply-To: <422133.patch.67a79abc4552@nixpkgs.nixlore.dev>
References: <422133@nixpkgs.nixlore.dev> <422133.patch.67a79abc4552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422133#discussion_r2262554836
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/wal2json.nix b/pkgs/servers/sql/postgresql/ext/wal2json.nix
> @@ -1,26 +1,28 @@
> [...]
>  }:
>  
>  postgresqlBuildExtension (finalAttrs: {
>    pname = "wal2json";
> -  version = "${builtins.replaceStrings [ "_" ] [ "." ] (
> -    lib.strings.removePrefix "wal2json_" finalAttrs.src.rev
> -  )}";
> +  version = "2.6";

Note, because I was confused myself: This causes a rebuild for wal2json, because `finalAttrs.src.rev` was not correct anymore after the change to `src.tag`. Thus the version was not set correctly, but now it is, again.
