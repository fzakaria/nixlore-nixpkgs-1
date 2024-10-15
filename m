From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] heimdal: fix darwin build
Date: Tue, 15 Oct 2024 13:42:35 +0000
Message-ID: <348370.rc1801197125@nixpkgs.nixlore.dev>
In-Reply-To: <348370.rc1800456991@nixpkgs.nixlore.dev>
References: <348370@nixpkgs.nixlore.dev> <348370.rc1800456991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348370#discussion_r1801197125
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

When `conftest` is linked, it fails to find the `dbopen` symbol on Linux:

```
| /* end confdefs.h.  */
| char dbopen (void);
| int
| main ()
| {
| dbopen()
|   ;
|   return 0;
| }
configure:17841: gcc  -o conftest -g -O2   -D_LARGE_FILES=  conftest.c  -ldb  -pthread -lpthread  >&5
conftest.c:46:9: warning: ISO C99 requires whitespace after the macro name
   46 | #define HAVE_LIBDB-5 1
      |         ^~~~~~~~~~
/nix/store/vcvhwiilizhijk7ywyn58p9l005n9sbn-binutils-2.43.1/bin/ld: /build/ccsUmbsT.o: in function `main':
/build/source/conftest.c:53:(.text.startup+0x5): undefined reference to `dbopen'
collect2: error: ld returned 1 exit status
configure:17841: $? = 1
```

I think it may be some difference in what is implicitly included in apple SDK vs the build environment for Linux that e.g. does not include v1 interface in `-ldb`? I am not sure, I wonder if someone with better knowledge about apple build environment could have an explanation.
