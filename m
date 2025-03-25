From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] immich: 1.129.0 -> 1.130.3
Date: Tue, 25 Mar 2025 18:32:50 +0000
Message-ID: <393108.rc2012726329@nixpkgs.nixlore.dev>
In-Reply-To: <393108.patch.3576f9736782@nixpkgs.nixlore.dev>
References: <393108@nixpkgs.nixlore.dev> <393108.patch.3576f9736782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393108#discussion_r2012726329
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/immich/package.nix b/pkgs/by-name/im/immich/package.nix
> @@ -166,13 +166,6 @@ buildNpmPackage' {
> [...]
>        --replace-fail '`/usr/lib/postgresql/''${databaseMajorVersion}/bin/pg_dumpall`' '`pg_dump`'
> -
> -    # some part of the build wants to use un-prefixed binaries. let them.
> -    mkdir -p $TMP/bin
> -    ln -s "$(type -p ${stdenv.cc.targetPrefix}pkg-config)" $TMP/bin/pkg-config
> -    ln -s "$(type -p ${stdenv.cc.targetPrefix}c++filt)" $TMP/bin/c++filt
> -    ln -s "$(type -p ${stdenv.cc.targetPrefix}readelf)" $TMP/bin/readelf
> -    export PATH="$TMP/bin:$PATH"

These lines were for cross. I'll have to test if they're still required.
