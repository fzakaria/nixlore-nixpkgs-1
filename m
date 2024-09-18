From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qgis: add server support
Date: Wed, 18 Sep 2024 11:09:20 +0000
Message-ID: <267301.rc1764861628@nixpkgs.nixlore.dev>
In-Reply-To: <267301.rc1756547740@nixpkgs.nixlore.dev>
References: <267301@nixpkgs.nixlore.dev> <267301.rc1756547740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267301#discussion_r1764861628
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/gis/qgis/unwrapped.nix b/pkgs/applications/gis/qgis/unwrapped.nix
> @@ -153,11 +153,13 @@ in mkDerivation rec {
> [...]
> -  ] ++ lib.optional (!withWebKit) "-DWITH_QTWEBKIT=OFF"
> -    ++ lib.optional withGrass (let
> +    (lib.cmakeBool "ENABLE_TESTS" false)
> +    (lib.cmakeBool "WITH_3D" true)
> +    (lib.cmakeBool "WITH_PDAL" true)
> +    (lib.cmakeBool "WITH_QTWEBKIT" withWebKit)
> +    (lib.cmakeBool "WITH_SERVER" true)
> +    "-DQGIS_CGIBIN_SUBDIR=${placeholder "out"}/lib/cgi-bin"

Not sure if I remember correctly, but I guess just using `$out` didn't work.
