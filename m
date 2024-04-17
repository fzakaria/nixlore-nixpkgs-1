From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.rasterio: 1.3.9 -> 1.3.10
Date: Wed, 17 Apr 2024 09:52:33 +0000
Message-ID: <304358.c2060864954@nixpkgs.nixlore.dev>
In-Reply-To: <304358@nixpkgs.nixlore.dev>
References: <304358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304358#issuecomment-2060864954
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> $ results/python311Packages.rasterio/bin/rio
> Traceback (most recent call last):
>   File "/nix/store/hc8w70ihnp07d5pdxmadjma2ga7hq48c-python3.11-rasterio-1.3.10/bin/.rio-wrapped", line 6, in <module>
>     from rasterio.rio.main import main_group
>   File "/nix/store/gfjvramxn3lnkq9c8605smcyvyg603k7-python3.12-rasterio-1.3.10/lib/python3.12/site-packages/rasterio/__init__.py", line 28, in <module>
>     from rasterio._version import gdal_version, get_geos_version, get_proj_version
> ModuleNotFoundError: No module named 'rasterio._version'
> ```
Also, `"${rasterio}/bin/rio --version"` is executed in `testVersion` and is passing as well.
```
nix-build -A python3Packages.rasterio.tests
this derivation will be built:
  /nix/store/hfvcg6ngs3vyfi55wxqzwgm1fakdg9wx-python3.11-rasterio-1.3.10-test-version.drv
building '/nix/store/hfvcg6ngs3vyfi55wxqzwgm1fakdg9wx-python3.11-rasterio-1.3.10-test-version.drv'...
1.3.10
/nix/store/cn4pkvmqgr3q1rakdfzgs76bns9labvy-python3.11-rasterio-1.3.10-test-version
```
