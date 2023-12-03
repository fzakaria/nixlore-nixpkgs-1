From: "eryngion" <eryngion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] qt5: cross compile with a clean separation of build and host binaries
Date: Sun, 03 Dec 2023 13:19:17 +0000
Message-ID: <267311.rc1413078237@nixpkgs.nixlore.dev>
In-Reply-To: <267311.patch.3bff7357fa03@nixpkgs.nixlore.dev>
References: <267311@nixpkgs.nixlore.dev> <267311.patch.3bff7357fa03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267311#discussion_r1413078237
X-GitHub-Login: eryngion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyqtwebengine/default.nix b/pkgs/development/python-modules/pyqtwebengine/default.nix
> @@ -30,18 +31,13 @@ in buildPythonPackage (rec {
> [...]
>      pkg-config
>      qmake
> -  ] ++ lib.optionals (stdenv.buildPlatform == stdenv.hostPlatform) [
> +  ] ++ lib.optionals (!isCrossBuild) [
>      sip
> -  ] ++ lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [
> +  ] ++ lib.optionals isCrossBuild [
>      python.pythonOnBuildForHost.pkgs.sip

Can this just always be `python.pythonOnBuildForHost.pkgs.sip` without ifs? Shouldn't  `pyqt-builder` use the same trick?
