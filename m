From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.rasterio: 1.3.9 -> 1.3.10
Date: Wed, 17 Apr 2024 09:49:17 +0000
Message-ID: <304358.c2060859017@nixpkgs.nixlore.dev>
In-Reply-To: <304358@nixpkgs.nixlore.dev>
References: <304358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304358#issuecomment-2060859017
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
@sikmir , I can't reproduce this error
```
nix-build -A python3Packages.rasterio

./result/bin/rio
Usage: rio [OPTIONS] COMMAND [ARGS]...

  Rasterio command line interface.

Options:
  -v, --verbose           Increase verbosity.
  -q, --quiet             Decrease verbosity.
  --aws-profile TEXT      Select a profile from the AWS credentials file
  --aws-no-sign-requests  Make requests anonymously
  --aws-requester-pays    Requester pays data transfer costs
  --version               Show the version and exit.
  --gdal-version
  --show-versions         Show dependency versions
  --help                  Show this message and exit.

Commands:
  blocks     Write dataset blocks as GeoJSON features.
  bounds     Write bounding boxes to stdout as GeoJSON.
  calc       Raster data calculator.
  clip       Clip a raster to given bounds.
  convert    Copy and convert raster dataset.
  edit-info  Edit dataset metadata.
  env        Print information about the Rasterio environment.
  gcps       Print ground control points as GeoJSON.
  info       Print information about a data file.
  insp       Open a data file and start an interpreter.
  mask       Mask in raster using features.
  merge      Merge a stack of raster datasets.
  overview   Construct overviews in an existing dataset.
  rasterize  Rasterize features.
  rm         Delete a dataset.
  sample     Sample a dataset.
  shapes     Write shapes extracted from bands or masks.
  stack      Stack a number of bands into a multiband dataset.
  transform  Transform coordinates.
  warp       Warp a raster dataset.
```
