From: "kiike" <kiike@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib25519: 20240321 -> 20241004, add update script, add version test script
Date: Thu, 19 Dec 2024 14:31:00 +0000
Message-ID: <350211.rc1892307488@nixpkgs.nixlore.dev>
In-Reply-To: <350211.rc1882737884@nixpkgs.nixlore.dev>
References: <350211@nixpkgs.nixlore.dev> <350211.rc1882737884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350211#discussion_r1892307488
X-GitHub-Login: kiike
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/lib25519/package.nix b/pkgs/by-name/li/lib25519/package.nix
> @@ -31,7 +37,10 @@ stdenv.mkDerivation (finalAttrs: {
>      runHook postConfigure
>    '';
>  
> -  nativeBuildInputs = [ python3 ];
> +  nativeBuildInputs = [
> +    python3
> +    valgrind

It's a build dependency for the testing component of the project.
```
       > In file included from lib25519-test.c:19:
       > include-build/crypto_declassify.h:4:10: fatal error: valgrind/memcheck.h: No such file or directory
       >     4 | #include <valgrind/memcheck.h>
       >       |          ^~~~~~~~~~~~~~~~~~~~~
```
