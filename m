From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] `mkDerivation`: support `__functor` functions and clean up
Date: Wed, 28 May 2025 15:22:28 +0000
Message-ID: <411760.rc2112181930@nixpkgs.nixlore.dev>
In-Reply-To: <411760.patch.1af65a4adcae@nixpkgs.nixlore.dev>
References: <411760@nixpkgs.nixlore.dev> <411760.patch.1af65a4adcae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411760#discussion_r2112181930
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -62,14 +62,7 @@ let
> [...]
> -    fnOrAttrs:
> -    makeDerivationExtensible (
> -      if isFunction fnOrAttrs then
> -        fnOrAttrs
> -      else
> -        (_: fnOrAttrs)
> -    );
> +  mkDerivation = fnOrAttrs: makeDerivationExtensible (toFunction fnOrAttrs);

`toFunction`'s definition is `toFunction = v: if isFunction v then v else k: v;`

✅
