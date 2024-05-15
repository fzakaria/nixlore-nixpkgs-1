From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cdemu: updates, fixes and build simplification
Date: Wed, 15 May 2024 07:46:53 +0000
Message-ID: <311780.rc1601129003@nixpkgs.nixlore.dev>
In-Reply-To: <311780.patch.8a01a18b1ceb@nixpkgs.nixlore.dev>
References: <311780@nixpkgs.nixlore.dev> <311780.patch.8a01a18b1ceb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311780#discussion_r1601129003
X-GitHub-Login: jtojnar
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

I would just copy the contents of `base.nix` to each individual  package expression and remove `base.nix`.

It's not like there is much overlap – it really feels like DRY at any cost. But at the end the added piping adds as much duplication as it saves, while being much harder to read and modify (e.g. unable to use `buildPythonApplication` without adding yet another parameter).
