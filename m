From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] adios2: doCheck with ctestCheckHook
Date: Sun, 08 Jun 2025 21:54:54 +0000
Message-ID: <414597.rc2134836248@nixpkgs.nixlore.dev>
In-Reply-To: <414597.rc2134831647@nixpkgs.nixlore.dev>
References: <414597@nixpkgs.nixlore.dev> <414597.rc2134831647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414597#discussion_r2134836248
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ad/adios2/package.nix b/pkgs/by-name/ad/adios2/package.nix
> @@ -88,47 +101,106 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    (lib.cmakeBool "ADIOS2_USE_Catalyst" false)
> +    (lib.cmakeBool "ADIOS2_USE_Campaign" true)
> +    (lib.cmakeBool "ADIOS2_USE_AWSSDK" false)
> +
>      (lib.cmakeBool "BUILD_TESTING" false)
> +    # use vendored gtest as nixpkgs#gtest does not include <iomanip> in <gtest/gtest.h>
> +    (lib.cmakeBool "ADIOS2_USE_EXTERNAL_GTEST" false)
> +    (lib.cmakeBool "BUILD_TESTING" finalAttrs.finalPackage.doCheck)

Thanks for fixing me, i just forgot to delete that line.
