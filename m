From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildPython*: allow providing a finalAttrs function
Date: Tue, 14 Jan 2025 13:02:06 +0000
Message-ID: <370232.rc1914776305@nixpkgs.nixlore.dev>
In-Reply-To: <370232.rc1914756420@nixpkgs.nixlore.dev>
References: <370232@nixpkgs.nixlore.dev> <370232.rc1914756420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370232#discussion_r1914776305
X-GitHub-Login: PerchunPak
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

Or you meant this?

```nix
extendDerivation drv.__disabledAssertion { } (toPythonModule drv)
```
