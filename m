From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5.qtsvg: Fix cross
Date: Sun, 26 May 2024 05:45:39 +0000
Message-ID: <314724.rc1615028436@nixpkgs.nixlore.dev>
In-Reply-To: <314724.patch.49522b6f397c@nixpkgs.nixlore.dev>
References: <314724@nixpkgs.nixlore.dev> <314724.patch.49522b6f397c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314724#discussion_r1615028436
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/qtModule.nix b/pkgs/development/libraries/qt-5/qtModule.nix
> @@ -25,8 +25,14 @@ mkDerivation (args // {
> [...]
> -      perl qmake
> +      perl
> +      # `qmake`(`pkgsBuildHost.qt5.qmake`) propagates `qtbase` which causes there to be
> +      # `pkgsBuildHost.qt5.qtbase` and the `pkgsHostTarget.qt5.qtbase.dev` in the build environment
> +      (if (stdenv.buildPlatform != stdenv.hostPlatform) then pkgsHostTarget.qt5.qmake else qmake)
>      ] ++ lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [
> +      # .dev is required for binaries
> +      # qmake propagates `qtbase` but on cross it's in `depsTargetTargetPropagated` so it's treated as a `buildInput`

Why does qmake propagate qtbase in this way?  That doesn't sound right…
