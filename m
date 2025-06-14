From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] freecad: remove qt5 and explicit wayland builds
Date: Sat, 14 Jun 2025 19:20:37 +0000
Message-ID: <416741.rc2147197818@nixpkgs.nixlore.dev>
In-Reply-To: <416741.rc2147179282@nixpkgs.nixlore.dev>
References: <416741@nixpkgs.nixlore.dev> <416741.rc2147179282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416741#discussion_r2147197818
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freecad/package.nix b/pkgs/by-name/fr/freecad/package.nix
> @@ -158,54 +118,39 @@ freecad-utils.makeCustomizable (
> [...]
> +      "-DBUILD_QT6=ON"
> +      "-DSHIBOKEN_INCLUDE_DIR=${python3Packages.shiboken6}/include"
> +      "-DSHIBOKEN_LIBRARY=Shiboken6::libshiboken"
> +      (
> +        "-DPYSIDE_INCLUDE_DIR=${python3Packages.pyside6}/include"
> +        + ";${python3Packages.pyside6}/include/PySide6/QtCore"
> +        + ";${python3Packages.pyside6}/include/PySide6/QtWidgets"
> +        + ";${python3Packages.pyside6}/include/PySide6/QtGui"

Doesn't actually append `/include`, it only would get the `$include` output. And `pyside6` only has the one default output. So would not do anything.
