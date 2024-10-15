From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] heimdal: fix darwin build
Date: Tue, 15 Oct 2024 14:24:31 +0000
Message-ID: <348370.rc1801284018@nixpkgs.nixlore.dev>
In-Reply-To: <348370.rc1800456991@nixpkgs.nixlore.dev>
References: <348370@nixpkgs.nixlore.dev> <348370.rc1800456991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348370#discussion_r1801284018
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

Here's what the conftest binary is linked to when built by nixpkgs@clang on darwin:

```
(ins)[nix-shell:~/src/nixpkgs]$ otool -L a.out
a.out:
	/nix/store/d0d4qn48b5wdb2368vgm9j93sq9ssblw-libresolv-64/lib/libresolv.9.dylib (compatibility version 1.0.0, current version 1.0.0)
	/usr/lib/libSystem.B.dylib (compatibility version 1.0.0, current version 1292.60.1)
```
