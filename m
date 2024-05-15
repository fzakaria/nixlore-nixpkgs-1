From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Castxml: update
Date: Wed, 15 May 2024 13:31:17 +0000
Message-ID: <309698.rc1601656477@nixpkgs.nixlore.dev>
In-Reply-To: <309698.patch.ea98d5db44df@nixpkgs.nixlore.dev>
References: <309698@nixpkgs.nixlore.dev> <309698.patch.ea98d5db44df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309698#discussion_r1601656477
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/castxml/package.nix b/pkgs/by-name/ca/castxml/package.nix
> @@ -45,14 +48,17 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    (lib.cmakeBool "SPHINX_MAN" withManual)
>    ];
>  
>    # 97% tests passed, 97 tests failed out of 2881
>    # mostly because it checks command line and nix append -isystem and all
>    doCheck = false;
> +
> +  strictDeps = true;

adding `strictDeps = true;` broke the darwin builds.

[log](https://logs.ofborg.org/?key=nixos/nixpkgs.309698&attempt_id=c7edc306-e4cf-45ef-a894-0d736bd54824)
```
[ 12%] Building CXX object src/CMakeFiles/castxml.dir/castxml.cxx.o
In file included from /tmp/nix-build-castxml-0.6.6.drv-0/source/src/castxml.cxx:18:
/tmp/nix-build-castxml-0.6.6.drv-0/source/src/Options.h:19:10: fatal error: 'string' file not found
#include <string>
         ^~~~~~~~
1 error generated.
make[2]: *** [src/CMakeFiles/castxml.dir/build.make:76: src/CMakeFiles/castxml.dir/castxml.cxx.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:251: src/CMakeFiles/castxml.dir/all] Error 2
make: *** [Makefile:136: all] Error 2
error: boost::bad_format_string: format-string is ill-formed
```
