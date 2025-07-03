From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add Postgresql database support to clightning
Date: Thu, 03 Jul 2025 17:10:13 +0000
Message-ID: <422149.rc2183297741@nixpkgs.nixlore.dev>
In-Reply-To: <422149.patch.424c0245c983@nixpkgs.nixlore.dev>
References: <422149@nixpkgs.nixlore.dev> <422149.patch.424c0245c983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422149#discussion_r2183297741
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clightning/package.nix b/pkgs/by-name/cl/clightning/package.nix
> @@ -62,12 +63,21 @@ stdenv.mkDerivation rec {
> [...]
> +  postPatch = ''
> +      # Force PostgreSQL detection in configure script
> +    sed -i configure \
> +      -e '/We need a database, but neither sqlite3 nor postgres found/c\echo "PostgreSQL forced via Nix build"' \
> +      -e 's/^HAVE_POSTGRES=.*/HAVE_POSTGRES=1/' \
> +      -e "s|^POSTGRES_INCLUDE=.*|POSTGRES_INCLUDE=\"-I${postgresql.dev}/include\"|" \
> +      -e "s|^POSTGRES_LDLIBS=.*|POSTGRES_LDLIBS=\"-L${postgresql.lib}/lib -lpq\"|"
> +  '' +

Try adding `libpq.pg_config` to `nativeBuildInputs` instead. You can probably remove `postgresql` from the dependencies as well.
