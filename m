From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] qt5: fix cross
Date: Sun, 05 Nov 2023 03:01:00 +0000
Message-ID: <264965.rc1382497157@nixpkgs.nixlore.dev>
In-Reply-To: <264965.patch.c8c7a452bb35@nixpkgs.nixlore.dev>
References: <264965@nixpkgs.nixlore.dev> <264965.patch.c8c7a452bb35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264965#discussion_r1382497157
X-GitHub-Login: Artturin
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

this will not work when cross-compiling a non-default python version

needs to use `python.pythonForBuild.pkgs.sip`
