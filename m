From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6.qtshadertools: add mingw support
Date: Fri, 15 Mar 2024 17:59:57 +0000
Message-ID: <296194.rc1526647944@nixpkgs.nixlore.dev>
In-Reply-To: <296194.patch.930ce1226449@nixpkgs.nixlore.dev>
References: <296194@nixpkgs.nixlore.dev> <296194.patch.930ce1226449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296194#discussion_r1526647944
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/modules/qtshadertools.nix b/pkgs/development/libraries/qt-6/modules/qtshadertools.nix
> @@ -1,8 +1,18 @@
> [...]
> +let
> +  isCrossBuild = stdenv.hostPlatform != stdenv.buildPlatform;
> +in
>  qtModule {
>    pname = "qtshadertools";
>    propagatedBuildInputs = [ qtbase ];
> +  cmakeFlags = [ ] ++ lib.optionals isCrossBuild [
> +    "-DQt6ShaderToolsTools_DIR=${pkgsBuildBuild.qt6.qtshadertools}/lib/cmake/Qt6ShaderToolsTools"

Is the isCrossBuild conditional just to avoid mass rebuild?
