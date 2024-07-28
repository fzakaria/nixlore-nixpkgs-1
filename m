From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] mesa: fix building with llvm
Date: Sun, 28 Jul 2024 20:34:57 +0000
Message-ID: <330112.rc1694320041@nixpkgs.nixlore.dev>
In-Reply-To: <330112.rc1694314744@nixpkgs.nixlore.dev>
References: <330112@nixpkgs.nixlore.dev> <330112.rc1694314744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330112#discussion_r1694320041
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
> @@ -392,4 +394,6 @@ in stdenv.mkDerivation {
>        substitutions.drivers = mesa.drivers;
>      } ./llvmpipe-hook.sh;
>    };
> -}
> +} // lib.optionalAttrs (stdenv.cc.bintools.isLLVM && lib.versionAtLeast stdenv.cc.bintools.version "17") {
> +  NIX_LDFLAGS = "--undefined-version";

Oh I thought it wasn't an upstream bug since we've had this issue with multiple packages.
