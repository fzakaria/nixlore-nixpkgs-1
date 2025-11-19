From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jabref: 5.13 -> 6.0-alpha.3
Date: Wed, 19 Nov 2025 23:42:26 +0000
Message-ID: <370839.rc2543889891@nixpkgs.nixlore.dev>
In-Reply-To: <370839.patch.30c482a0a2c6@nixpkgs.nixlore.dev>
References: <370839@nixpkgs.nixlore.dev> <370839.patch.30c482a0a2c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370839#discussion_r2543889891
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ja/jabref/package.nix b/pkgs/by-name/ja/jabref/package.nix
> @@ -92,62 +118,96 @@ stdenv.mkDerivation rec {
> [...]
> +    ln -s ${postgresql}/bin/{postgres,initdb} ./bin
> +    # Wrap pg_ctl to workaround https://github.com/NixOS/nixpkgs/issues/83770
> +    # Use custom wrap to workaround https://github.com/NixOS/nixpkgs/issues/330471
> +    echo -e '#!/usr/bin/env bash\n${postgresql}/bin/pg_ctl "-o \"-k /tmp\"" "$@"' > ./bin/pg_ctl
> +    chmod +x ./bin/pg_ctl
> +
> +    jar=$(ls $out/lib/embedded-postgres-binaries-linux-$ARCH1-*.jar)
> +    # rm $out/lib/embedded-postgres-binaries-*.jar

```suggestion
```
