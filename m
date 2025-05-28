From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] `mkDerivation`: support `__functor` functions and clean up
Date: Wed, 28 May 2025 16:16:06 +0000
Message-ID: <411760.rc2112285436@nixpkgs.nixlore.dev>
In-Reply-To: <411760.rc2112190230@nixpkgs.nixlore.dev>
References: <411760@nixpkgs.nixlore.dev> <411760.rc2112190230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411760#discussion_r2112285436
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -63,7 +64,7 @@ let
>    */
>    mkDerivation =
>      fnOrAttrs:
> -    if builtins.isFunction fnOrAttrs then

Such issues range from unsolvable to slippery-slope. Fix a sufficient number of minor issues and you've accidentally changed the meaning of a significant portion of historical expressions. We're supposed to be reproducible, so we have to treat the expression language and derivation language with huge conservatism.

My recommendation is to _never_ use `builtins`, and improve `lib` as needed. That includes aliasing `builtins.isFunction` to show intent, e.g. `lib.isNonFunctorFunction`.
