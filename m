From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: replace pg_config with custom script
Date: Mon, 10 Mar 2025 21:00:42 +0000
Message-ID: <388807.rc1988016590@nixpkgs.nixlore.dev>
In-Reply-To: <388807.patch.88dfade94b88@nixpkgs.nixlore.dev>
References: <388807@nixpkgs.nixlore.dev> <388807.patch.88dfade94b88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388807#discussion_r1988016590
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/generic.nix b/pkgs/servers/sql/postgresql/generic.nix
> @@ -466,6 +461,8 @@ let
>              postgresql = this;
>            };
>  
> +          pg_config = buildPackages.callPackage ./pg_config.nix { inherit (finalAttrs) finalPackage; };

This should make it work nicely for cross-compilation, @rhelmot. I tried a very simple extension in `nix-build -A pkgsCross.x86_64-freebsd.postgresql.pkgs.pgtap`, which built fine. It's a SQL-only extension, which essentially only depends on pg_config, so builds fine without your follow ups.

(had to cherry pick the `--with-uuid=bsd` change, ofc)

Currently, this extension fails to build on master, because pg_config can't be executed.
