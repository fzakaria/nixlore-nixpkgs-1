From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] {ghc,haskellPackages}: first pass at working on FreeBSD
Date: Wed, 24 Jul 2024 17:58:21 +0000
Message-ID: <328785.rc1690220327@nixpkgs.nixlore.dev>
In-Reply-To: <328785.patch.c812bce50c39@nixpkgs.nixlore.dev>
References: <328785@nixpkgs.nixlore.dev> <328785.patch.c812bce50c39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328785#discussion_r1690220327
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/8.10.7-binary.nix b/pkgs/development/compilers/ghc/8.10.7-binary.nix
> @@ -271,7 +288,7 @@ stdenv.mkDerivation rec {
>            -exec sed -i "s@FFI_LIB_DIR@FFI_LIB_DIR ${numactl.out}/lib@g" {} \;
>      '' +
>      # Rename needed libraries and binaries, fix interpreter
> -    lib.optionalString stdenv.isLinux ''
> +    lib.optionalString (stdenv.isLinux || stdenv.isFreeBSD) ''

```suggestion
    lib.optionalString stdenv.hostPlatform.isElf ''
```
More precise! :)
