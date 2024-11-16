From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql.pkgs.pg_embedding: remove
Date: Sat, 16 Nov 2024 18:10:40 +0000
Message-ID: <356526.rc1845167908@nixpkgs.nixlore.dev>
In-Reply-To: <356526.patch.7239af0a727d@nixpkgs.nixlore.dev>
References: <356526@nixpkgs.nixlore.dev> <356526.patch.7239af0a727d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356526#discussion_r1845167908
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/default.nix b/pkgs/servers/sql/postgresql/ext/default.nix
> @@ -110,4 +110,6 @@ self: super: {
>      tsja = super.callPackage ./tsja.nix { };
>  
>      wal2json = super.callPackage ./wal2json.nix { };
> +} // lib.optionalAttrs config.allowAliases {
> +  pg_embedding = throw "PostgreSQL extension `pg_embedding` has been removed since the project has been abandoned.";

Should we add the migration hint here, too?

Maybe something short like "Use pgvector instead.".
