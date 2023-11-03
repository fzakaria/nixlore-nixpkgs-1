From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] qt5: fix cross
Date: Fri, 03 Nov 2023 03:57:48 +0000
Message-ID: <264965.rc1381139112@nixpkgs.nixlore.dev>
In-Reply-To: <264965.patch.08b8c3eaf414@nixpkgs.nixlore.dev>
References: <264965@nixpkgs.nixlore.dev> <264965.patch.08b8c3eaf414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264965#discussion_r1381139112
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/modules/qtbase.nix b/pkgs/development/libraries/qt-5/modules/qtbase.nix
> @@ -381,4 +410,12 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +.overrideAttrs(previousAttrs: lib.optionalAttrs (stdenv.buildPlatform != stdenv.hostPlatform) {
> +  configurePlatforms = [ ];
> +
> +  # `qtbase` expects to find `cc` (with no prefix) in the
> +  # `$PATH`, so the following is needed even if
> +  # `stdenv.buildPlatform.canExecute stdenv.hostPlatform`
> +  depsBuildBuild = (previousAttrs.depsBuildBuild or []) ++ [ buildPackages.stdenv.cc ];
>  })

Shouldn't need to be an overrideAttrs, a few `optionals` should work
