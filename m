From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gcc: fix build Darwin builds on staging-next
Date: Tue, 07 Nov 2023 17:20:57 +0000
Message-ID: <265935.rc1385283347@nixpkgs.nixlore.dev>
In-Reply-To: <265935.rc1385071196@nixpkgs.nixlore.dev>
References: <265935@nixpkgs.nixlore.dev> <265935.rc1385071196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265935#discussion_r1385283347
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/default.nix b/pkgs/development/compilers/gcc/default.nix
> @@ -408,10 +409,24 @@ lib.pipe ((callFile ./common/builder.nix {}) ({
> [...]
>    } // lib.optionalAttrs (!atLeast11) {
> -    badPlatforms = if !is49 then [ "aarch64-darwin" ] else lib.platforms.darwin;
> +    badPlatforms = if !(is48 || is49) then [ "aarch64-darwin" ] else lib.platforms.darwin;
>    };
> -} // optionalAttrs is7 {
> -  env.NIX_CFLAGS_COMPILE = lib.optionalString (stdenv.cc.isClang && langFortran) "-Wno-unused-command-line-argument";
> +} // optionalAttrs (!atLeast11 && stdenv.cc.isClang) {
> +  NIX_CFLAGS_COMPILE = toString (

If it matters, I’m using Nix 2.17.1. nixpkgs is staging-next.

```console
$ nix-info -m
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.1.0, macOS 14.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.17.1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/etc/nix/inputs/nixpkgs`
```
