From: "eryngion" <eryngion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] qt5: cross compile with a clean separation of build and host binaries
Date: Sun, 03 Dec 2023 13:14:51 +0000
Message-ID: <267311.rc1413077433@nixpkgs.nixlore.dev>
In-Reply-To: <267311.patch.3bff7357fa03@nixpkgs.nixlore.dev>
References: <267311@nixpkgs.nixlore.dev> <267311.patch.3bff7357fa03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267311#discussion_r1413077433
X-GitHub-Login: eryngion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyqtwebengine/default.nix b/pkgs/development/python-modules/pyqtwebengine/default.nix
> @@ -51,9 +47,6 @@ in buildPythonPackage (rec {
>      qtbase
>      qtsvg
>      qtwebengine
> -  ] ++ lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [
> -    qtwebchannel
> -    qtdeclarative

I expect here that `qtwebengine` will propagate `qtwebchannel` and `qtdeclarative` and that `qtdeclarative` will propagate itself as a `nativeBuildInput`. But maybe we shouldn't rely on those propagations?
