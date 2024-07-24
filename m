From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] {ghc,haskellPackages}: first pass at working on FreeBSD
Date: Wed, 24 Jul 2024 18:01:03 +0000
Message-ID: <328785.rc1690223067@nixpkgs.nixlore.dev>
In-Reply-To: <328785.patch.c812bce50c39@nixpkgs.nixlore.dev>
References: <328785@nixpkgs.nixlore.dev> <328785.patch.c812bce50c39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328785#discussion_r1690223067
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/9.2.4-binary.nix b/pkgs/development/compilers/ghc/9.2.4-binary.nix
> @@ -314,9 +330,9 @@ stdenv.mkDerivation rec {
>    # This is extremely bogus and should be investigated.
>    dontStrip = if stdenv.hostPlatform.isMusl then true else false; # `if` for explicitness
>  
> -  # On Linux, use patchelf to modify the executables so that they can
> +  # On Linux/FreeBSD, use patchelf to modify the executables so that they can
>    # find editline/gmp.
> -  postFixup = lib.optionalString (stdenv.isLinux && !(binDistUsed.isStatic or false))
> +  postFixup = lib.optionalString ((stdenv.isLinux || stdenv.isFreeBSD) && !(binDistUsed.isStatic or false))

```suggestion
  postFixup = lib.optionalString (stdenv.hostPlatform.isElf && !(binDistUsed.isStatic or false))
```
