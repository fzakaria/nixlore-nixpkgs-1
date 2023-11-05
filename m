From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] qt5: fix cross
Date: Sun, 05 Nov 2023 04:07:25 +0000
Message-ID: <264965.rc1382502717@nixpkgs.nixlore.dev>
In-Reply-To: <264965.rc1382497243@nixpkgs.nixlore.dev>
References: <264965@nixpkgs.nixlore.dev> <264965.rc1382497243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264965#discussion_r1382502717
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/qtModule.nix b/pkgs/development/libraries/qt-5/qtModule.nix
> @@ -22,7 +23,12 @@ mkDerivation (args // {
> [...]
>    patches = (args.patches or []) ++ (patches.${pname} or []);
>  
> -  nativeBuildInputs = (args.nativeBuildInputs or []) ++ [ perl qmake ];
> +  nativeBuildInputs =
> +    (args.nativeBuildInputs or []) ++ [
> +      perl qmake
> +    ] ++ lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [
> +      pkgsHostTarget.qt5.qtbase.dev

Normally no, except it's QT, and QT has both `qmake`-which-runs-on-the-buildPlatform as well as `libQtBase`-which-is-built-for-the-hostPlatform mashed into the same package.
