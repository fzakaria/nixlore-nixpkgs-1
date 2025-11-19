From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jabref: 5.13 -> 6.0-alpha.3
Date: Wed, 19 Nov 2025 23:42:57 +0000
Message-ID: <370839.rc2543890545@nixpkgs.nixlore.dev>
In-Reply-To: <370839.patch.30c482a0a2c6@nixpkgs.nixlore.dev>
References: <370839@nixpkgs.nixlore.dev> <370839.patch.30c482a0a2c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370839#discussion_r2543890545
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ja/jabref/package.nix b/pkgs/by-name/ja/jabref/package.nix
> @@ -92,62 +118,96 @@ stdenv.mkDerivation rec {
> [...]
> +    mkdir postgresql
> +    cd postgresql
> +    ln -s ${postgresql}/{lib,share} ./
> +    mkdir -p bin
> +    ln -s ${postgresql}/bin/{postgres,initdb} ./bin
> +    # Wrap pg_ctl to workaround https://github.com/NixOS/nixpkgs/issues/83770
> +    # Use custom wrap to workaround https://github.com/NixOS/nixpkgs/issues/330471
> +    echo -e '#!/usr/bin/env bash\n${postgresql}/bin/pg_ctl "-o \"-k /tmp\"" "$@"' > ./bin/pg_ctl

Could we not use makeWrapper without the binary here?
