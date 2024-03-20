From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] darwin: installBinaryPackage init and refactoring of darwin apps
Date: Wed, 20 Mar 2024 00:55:03 +0000
Message-ID: <293498.rc1531395736@nixpkgs.nixlore.dev>
In-Reply-To: <293498.rc1531279908@nixpkgs.nixlore.dev>
References: <293498@nixpkgs.nixlore.dev> <293498.rc1531279908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293498#discussion_r1531395736
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/bartender/default.nix b/pkgs/os-specific/darwin/bartender/default.nix
> @@ -1,48 +1,31 @@
> [...]
> -, stdenvNoCC
>  , fetchurl
> -, _7zz
> +, darwin
>  }:
>  
> -stdenvNoCC.mkDerivation (finalAttrs: {
> +darwin.installBinaryPackage rec {

> Based on my understanding, [`mkDerivation`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/stdenv/generic/make-derivation.nix#L46) takes either an attrset or a function (the `finalAttrs` pattern) as argument.
> 
> This PR introduces `installBinaryPackage` to simplify the process of packaging macOS apps and reduces the overuse of `mkDerivation` (code duplication in general). It takes an attrset as argument, i.e. the `finalAttrs` pattern is not applicable here.

The reason why most build helpers in Nixpkgs don't support [fixed-point arguments](https://nixos.org/manual/nixpkgs/unstable/#mkderivation-recursive-attributes) (`finalAttrs: { ... }`) yet, is because of the challenge to handle technical debts inside existing build helpers -- arguments that cannot be passed directly to `stdenv.mkDerivation`.

The goal of #234651 is to introduce a way (`lib.extendMkDerivation`) to handle such arguments and bring fixed-point arguments support to existing build helpers. Even then, there are still efforts to bring fixed-point arguments support to build helpers like `buildRustPackage` (#194475) and `buildGoModule` (#225051).

As a new build helper, `installBinaryPackage` could avoid such technical debt as a whole and support fixed-point attributes out of the box without the need of the WIP `lib.extendMkDerivation`. We just need to make sure that everything is passed properly into `stdenv.mkDerivation`.
