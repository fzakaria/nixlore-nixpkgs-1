From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] qt5: fix cross
Date: Sun, 05 Nov 2023 04:11:06 +0000
Message-ID: <264965.rc1382503045@nixpkgs.nixlore.dev>
In-Reply-To: <264965.rc1382497157@nixpkgs.nixlore.dev>
References: <264965@nixpkgs.nixlore.dev> <264965.rc1382497157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264965#discussion_r1382503045
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyqtwebengine/default.nix b/pkgs/development/python-modules/pyqtwebengine/default.nix
> @@ -29,12 +30,18 @@ in buildPythonPackage rec {
>    nativeBuildInputs = [
>      pkg-config
>      qmake
> +  ] ++ lib.optionals (stdenv.buildPlatform == stdenv.hostPlatform) [
>      sip
> +  ] ++ lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [
> +    buildPackages.python3Packages.sip

> needs to use `python.pythonForBuild.pkgs.sip`

`python.pythonForBuild` is `pkgsBuildBuild.python`, but we want `pkgsBuildHost.python`.  I will try to find a way to get that via `python.*`.
