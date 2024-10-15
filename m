From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] heimdal: fix darwin build
Date: Tue, 15 Oct 2024 13:29:29 +0000
Message-ID: <348370.rc1801172862@nixpkgs.nixlore.dev>
In-Reply-To: <348370.rc1800456991@nixpkgs.nixlore.dev>
References: <348370@nixpkgs.nixlore.dev> <348370.rc1800456991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348370#discussion_r1801172862
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/kerberos/heimdal.nix b/pkgs/development/libraries/kerberos/heimdal.nix
> @@ -134,6 +143,13 @@ stdenv.mkDerivation {
>      export USER=nix-builder
>    '';
>  
> +  postConfigure = ''
> +    # Make build system include db_185.h where db.h v1 is expected
> +    # Note: since ./configure doesn't allow to set the macro via a CLI flag, we
> +    # have to edit config.h directly
> +    echo "#define HAVE_DB_185_H 1" >> include/config.h

On Linux, it looks like the configure check for HAVE_DB1 passes differently. Here is Linux:

```
checking /nix/store/bm8vh1ia3kydn42pkx9g428vhh8c6672-db-5.3.28-dev/include/db.h usability... yes
checking /nix/store/bm8vh1ia3kydn42pkx9g428vhh8c6672-db-5.3.28-dev/include/db.h presence... yes
checking for /nix/store/bm8vh1ia3kydn42pkx9g428vhh8c6672-db-5.3.28-dev/include/db.h... yes
checking for db_create... yes, in -ldb-5
checking for dbopen... no
checking for dbm_firstkey... no
```

Here's MacOS:

```
checking /nix/store/7dxg936k24n5g2iiiw00gnmxb35dvpyr-db-5.3.28-dev/include/db.h usability... yes
checking /nix/store/7dxg936k24n5g2iiiw00gnmxb35dvpyr-db-5.3.28-dev/include/db.h presence... yes
checking for /nix/store/7dxg936k24n5g2iiiw00gnmxb35dvpyr-db-5.3.28-dev/include/db.h... yes
checking for db_create... yes, in -ldb-5
checking for dbopen... yes
checking for dbm_firstkey... yes
checking lmdb.h usability... no
checking lmdb.h presence... no
checking for lmdb.h... no
```

The `dbopen` check sets `HAVE_DB1` which then makes an attempt to compile v1 implementation under `lib/hdb/db.c`.

I will try to understand why Linux is still not passing `dbopen` check and let you know.
