From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildPython*: allow providing a finalAttrs function
Date: Tue, 14 Jan 2025 12:46:08 +0000
Message-ID: <370232.rc1914756420@nixpkgs.nixlore.dev>
In-Reply-To: <370232.patch.d09b941d0d9c@nixpkgs.nixlore.dev>
References: <370232@nixpkgs.nixlore.dev> <370232.patch.d09b941d0d9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370232#discussion_r1914756420
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
> @@ -115,343 +120,343 @@ let
> [...]
> +  unfixed = (lib.toFunction origAttrs) { };
> +  stdenv = unfixed.stdenv or python.stdenv;
> +  drv = stdenv.mkDerivation (transforms genExtraAttrs (lib.toFunction origAttrs));
> +in
>  extendDerivation (
> -  disabled -> throw "${name} not supported for interpreter ${python.executable}"
> -) { } self
> +  unfixed.disabled or false -> throw "${drv.name} not supported for interpreter ${python.executable}"

Using "`unfixed`" is not too pretty.

If you look at the implementation of `extendDerivation`, the given condition is forced to evaluate to true before the derivation can be realized.

I *think* we may be able to add an interal `__assertionForDisabled = final.disabled -> throw ...` into the genExtraArgs. Since all attributes except meta and passthru are needed to eval before realizing a derivation, this should be able to replace the usage of `extendDerivation`.
