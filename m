From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cdemu: updates, fixes and build simplification
Date: Wed, 15 May 2024 10:40:14 +0000
Message-ID: <311780.rc1601395332@nixpkgs.nixlore.dev>
In-Reply-To: <311780.rc1601129003@nixpkgs.nixlore.dev>
References: <311780@nixpkgs.nixlore.dev> <311780.rc1601129003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311780#discussion_r1601395332
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/cdemu/base.nix b/pkgs/applications/emulators/cdemu/base.nix
> @@ -1,12 +1,16 @@
> [...]
> -  inherit pname version buildInputs;
> +{ lib, stdenv, fetchurl, cmake, pkg-config
> +, pname, version, sha256, buildInputs
> +, nativeBuildInputs ? [ ]
> +, postFixup ? ""
> +, extraDrvParams ? { }
> +}:
> +stdenv.mkDerivation ( {

I ended up just renaming `base.nix` to `common-drv-attrs.nix` and inherit into the attribute map from it. That avoids the nested `callPackage`, while still deduplicating source info ...

`buildPythonApplication` can also be used easily with this, but it turns out that this doesn't work right now anyway (or I might be using it wrong, see other comment)
