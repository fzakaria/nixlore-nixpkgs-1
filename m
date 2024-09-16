From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qgis: add server support
Date: Mon, 16 Sep 2024 10:15:32 +0000
Message-ID: <267301.rc1760877880@nixpkgs.nixlore.dev>
In-Reply-To: <267301.rc1756542303@nixpkgs.nixlore.dev>
References: <267301@nixpkgs.nixlore.dev> <267301.rc1756542303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267301#discussion_r1760877880
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/gis/qgis/unwrapped-ltr.nix b/pkgs/applications/gis/qgis/unwrapped-ltr.nix
> @@ -152,26 +152,32 @@ in mkDerivation rec {
> [...]
>  
>    cmakeFlags = [
> -    "-DWITH_3D=True"
> -    "-DWITH_PDAL=TRUE"
> -    "-DENABLE_TESTS=False"
> -  ] ++ lib.optional (!withWebKit) "-DWITH_QTWEBKIT=OFF"
> -    ++ lib.optional withGrass (let
> +    "-DCMAKE_BUILD_TYPE=Release"

No worries, `-DCMAKE_BUILD_TYPE=Release` is redundant. It is set [by default](https://github.com/NixOS/nixpkgs/blob/040bd3d95a6478c942fed4c22c589345bee76337/pkgs/by-name/cm/cmake/setup-hook.sh#L113).
