From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clightning: add postgresql support
Date: Fri, 04 Jul 2025 15:03:15 +0000
Message-ID: <422151.rc2185586755@nixpkgs.nixlore.dev>
In-Reply-To: <422151.rc2183306595@nixpkgs.nixlore.dev>
References: <422151@nixpkgs.nixlore.dev> <422151.rc2183306595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422151#discussion_r2185586755
X-GitHub-Login: prusnak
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

Will you update the PR to contain this improvement?
