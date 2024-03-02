From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.gdalcubes: fixed build
Date: Sat, 02 Mar 2024 21:18:51 +0000
Message-ID: <292792.rc1510078573@nixpkgs.nixlore.dev>
In-Reply-To: <292792.rc1510078213@nixpkgs.nixlore.dev>
References: <292792@nixpkgs.nixlore.dev> <292792.rc1510078213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292792#discussion_r1510078573
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
> @@ -395,6 +395,7 @@ let
>      RcppZiggurat = [ pkgs.gsl ];
>      reprex = [ pkgs.which ];
>      rgdal = with pkgs; [ proj.dev gdal ];
> +    gdalcubes = [ pkgs.pkg-config pkgs.proj pkgs.gdal pkgs.sqlite.dev pkgs.netcdf ];

Otherwise, the package compiled and worked.
```r
> gdalcubes::gdalcubes_version()
$VERSION_MAJOR
[1] 0

$VERSION_MINOR
[1] 3

$VERSION_PATCH
[1] 2

$BUILD_DATE
[1] "Apr 14 2023"

$BUILD_TIME
[1] "11:50:05"

$GIT_DESC
[1] "v0.3.0-45-gdf51e935"

$GIT_COMMIT
[1] "df51e9352d60d399f7186d870421fa9f523f24d2"
```
