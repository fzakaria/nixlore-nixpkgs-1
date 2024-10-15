From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] heimdal: fix darwin build
Date: Tue, 15 Oct 2024 15:54:20 +0000
Message-ID: <348370.rc1801487626@nixpkgs.nixlore.dev>
In-Reply-To: <348370.rc1800456991@nixpkgs.nixlore.dev>
References: <348370@nixpkgs.nixlore.dev> <348370.rc1800456991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348370#discussion_r1801487626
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

Here is how `db_185.h` defines `dbopen`:

```
/* Re-define the user's dbopen calls. */
#define dbopen __db185_open
```

Indeed, when we inspect the db library with `ldd`, we don't see `dbopen` symbol exported; only `__db185_open`. Which results in linking failure when the compiled code refers to `dbopen`. If I replace `dbopen` references to `__db185_open`, then the linker succeeds.

On the other hand, libSystem in Darwin SDK seems to provide the symbol, so linking succeeds.

This looks like a bug in heimdal autoconf code, since they apparently fail to detect `dbopen` presence when it's just a macro.
