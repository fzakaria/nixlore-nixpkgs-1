From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.gdalcubes: fixed build
Date: Sat, 02 Mar 2024 21:16:21 +0000
Message-ID: <292792.rc1510078213@nixpkgs.nixlore.dev>
In-Reply-To: <292792.patch.88fb5c8d192a@nixpkgs.nixlore.dev>
References: <292792@nixpkgs.nixlore.dev> <292792.patch.88fb5c8d192a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292792#discussion_r1510078213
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

```suggestion
    gdalcubes = with pkgs; [ pkg-config proj.dev gdal sqlite.dev netcdf ];
```
I checked, and `with` statements are used extensively in r-modules to shorten lists and make them more readable. So I think it's OK to follow this pattern, as long as we don't nest them.
