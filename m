From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] hdf4: 4.2.15 -> 4.3.0
Date: Wed, 27 Nov 2024 05:24:28 +0000
Message-ID: <359497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359497
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Includes fixes for GCC 14.

I love it when an update simplifies things. I’ve checked the build with all the feature flags enabled and on GCC 14 and LLVM 19. Not sure if the cross stuff is still necessary, but I didn’t test it so I’ve left it alone.

Result of `nixpkgs-review` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  11 packages marked as broken and skipped:

- hdfview
- python311Packages.python-mapnik
- python311Packages.python-mapnik.dist
- python311Packages.worldengine
- python311Packages.worldengine.dist
- python312Packages.python-mapnik
- python312Packages.python-mapnik.dist
- python312Packages.shimmy
- python312Packages.shimmy.dist
- python312Packages.worldengine
- python312Packages.worldengine.dist

  1 package failed to build:

- t-rex

  145 packages built:

- apacheHttpdPackages.mod_tile
- cloudcompare
- entwine
- gdal (python312Packages.gdal)
- gmt
- gnudatalanguage
- gplates
- grass
- h5utils
- hdf4
- hdf4.bin
- hdf4.dev
- mapcache
- mapnik
- mapproxy
- mapproxy.dist
- mapserver
- merkaartor
- mysql-workbench
- octavePackages.mapping
- openorienteering-mapper
- paraview
- pdal
- perl538Packages.Tirex
- perl538Packages.Tirex.devdoc
- perl540Packages.Tirex
- perl540Packages.Tirex.devdoc
- python311Packages.bsuite
- python311Packages.bsuite.dist
- python311Packages.cartopy
- python311Packages.cartopy.dist
- python311Packages.django-bootstrap4
- python311Packages.django-bootstrap4.dist
- python311Packages.django-bootstrap5
- python311Packages.django-bootstrap5.dist
- python311Packages.drf-extra-fields
- python311Packages.drf-extra-fields.dist
- python311Packages.fiona
- python311Packages.fiona.dist
- python311Packages.folium
- python311Packages.folium.dist
- python311Packages.gdal
- python311Packages.geoarrow-pandas
- python311Packages.geoarrow-pandas.dist
- python311Packages.geoarrow-pyarrow
- python311Packages.geoarrow-pyarrow.dist
- python311Packages.geodatasets
- python311Packages.geodatasets.dist
- python311Packages.geopandas
- python311Packages.geopandas.dist
- python311Packages.geoparquet
- python311Packages.geoparquet.dist
- python311Packages.inequality
- python311Packages.inequality.dist
- python311Packages.libpysal
- python311Packages.libpysal.dist
- python311Packages.mapclassify
- python311Packages.mapclassify.dist
- python311Packages.momepy
- py
- py
- python311Packages.morecantile.dist
- python311Packages.netbox-documents
- python311Packages.netbox-documents.dist
- python311Packages.osmnx
- python311Packages.osmnx.dist
- python311Packages.plotnine
- python311Packages.plotnine.dist
- python311Packages.pygmt
- python311Packages.pygmt.dist
- python311Packages.pyogrio
- python311Packages.pyogrio.dist
- python311Packages.rasterio
- python311Packages.rasterio.dist
- python311Packages.rio-tiler
- python311Packages.rio-tiler.dist
- python311Packages.rioxarray
- python311Packages.rioxarray.dist
- python311Packages.shimmy
- python311Packages.shimmy.dist
- python311Packages.wktutils
- python311Packages.wktutils.dist
- python312Packages.bsuite
- python312Packages.bsuite.dist
- python312Packages.cartopy
- python312Packages.cartopy.dist
- python312Packages.django-bootstrap4
- python312Packages.django-bootstrap4.dist
- python312Packages.django-bootstrap5
- python312Packages.django-bootstrap5.dist
- python312Packages.drf-extra-fields
- python312Packages.drf-extra-fields.dist
- python312Packages.fiona
- python312Packages.fiona.dist
- python312Packages.folium
- python312Packages.folium.dist
- python312Packages.geoarrow-pandas
- python312Packages.geoarrow-pandas.dist
- python312Packages.geoarrow-pyarrow
- python312Packages.geoarrow-pyarrow.dist
- python312Packages.geodatasets
- python312Packages.geodatasets.dist
- python312Packages.geopandas
- python312Packages.geopandas.dist
- python312Packages.geoparquet
- python312Packages.geoparquet.dist
- python312Packages.inequality
- python312Packages.inequality.dist
- python312Packages.libpysal
- python312Packages.libpysal.dist
- python312Packages.mapclassify
- python312Packages.mapclassify.dist
- python312Packages.momepy
- python312Packages.momepy.dist
- python312Packages.morecantile
- python312Packages.morecantile.dist
- python312Packages.netbox-documents
- python312Packages.netbox-documents.dist
- python312Packages.osmnx
- python312Packages.osmnx.dist
- python312Packages.plotnine
- python312Packages.plotnine.dist
- python312Packages.pygmt
- python312Packages.pygmt.dist
- python312Packages.pyogrio
- python312Packages.pyogrio.dist
- python312Packages.rasterio
- python312Packages.rasterio.dist
- python312Packages.rio-tiler
- python312Packages.rio-tiler.dist
- python312Packages.rioxarray
- python312Packages.rioxarray.dist
- python312Packages.wktutils
- python312Packages.wktutils.dist
- pytrainer
- pytrainer.dist
- qgis
- qgis-ltr
- qmapshack
- saga
- sumo
- survex
- therion
- tunnelx
- vpv

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review`

---
### `aarch64-darwin`

  :fast_forward: 16 packages marked as broken and skipped:

- gplates
- hdfview
- python311Packages.python-mapnik
- python311Packages.python-mapnik.dist
- python311Packages.shimmy
- python311Packages.shimmy.dist
- python311Packages.worldengine
- python311Packages.worldengine.dist
- python312Packages.python-mapnik
- python312Packages.python-mapnik.dist
- python312Packages.shimmy
- python312Packages.shimmy.dist
- python312Packages.worldengine
- python312Packages.worldengine.dist
- sumo
- vpv

  :x: 6 packages failed to build:

- mapcache
- merkaartor
- octavePackages.mapping
- saga
- t-rex
- therion

  :white_check_mark: 124 packages built:

- gdal (python312Packages.gdal)
- gmt
- gnudatalanguage
- grass
- h5utils
- hdf4
- hdf4.bin
- hdf4.dev
- mapnik
- mapproxy
- mapproxy.dist
- mapserver
- openorienteering-mapper
- pdal
- perl538Packages.Tirex
- perl538Packages.Tirex.devdoc
- perl540Packages.Tirex
- perl540Packages.Tirex.devdoc
- python311Packages.bsuite
- python311Packages.bsuite.dist
- python311Packages.cartopy
- python311Packages.cartopy.dist
- python311Packages.django-bootstrap4
- python311Packages.django-bootstrap4.dist
- python311Packages.django-bootstrap5
- python311Packages.django-bootstrap5.dist
- python311Packages.drf-extra-fields
- python311Packages.drf-extra-fields.dist
- python311Packages.fiona
- python311Packages.fiona.dist
- python311Packages.folium
- python311Packages.folium.dist
- python311Packages.gdal
- python311Packages.geoarrow-pandas
- python311Packages.geoarrow-pandas.dist
- python311Packages.geoarrow-pyarrow
- python311Packages.geoarrow-pyarrow.dist
- python311Packages.geodatasets
- python311Packages.geodatasets.dist
- python311Packages.geopandas
- python311Packages.geopandas.dist
- python311Packages.geoparquet
- python311Packages.geoparquet.dist
- python311Packages.inequality
- python311Packages.inequality.dist
- python311Packages.libpysal
- python311Packages.libpysal.dist
- python311Packages.mapclassify
- python311Packages.mapclassify.dist
- python311Packages.momepy
- python311Packages.momepy.dist
- python311Packages.morecantile
- python311Packages.morecantile.dist
- python311Packages.netbox-documents
- python311Packages.netbox-documents.dist
- python311Packages.osmnx
- python311Packages.osmnx.dist
- python311Packages.plotnine
- python311Packages.plotnine.dist
- py
- python311Packages.pygmt.dist
- python311Packages.pyogrio
- python311Packages.pyogrio.dist
- python311Packages.rasterio
- python311Packages.rasterio.dist
- python311Packages.rio-tiler
- python311Packages.rio-tiler.dist
- python311Packages.rioxarray
- python311Packages.rioxarray.dist
- python311Packages.wktutils
- python311Packages.wktutils.dist
- python312Packages.bsuite
- python312Packages.bsuite.dist
- python312Packages.cartopy
- python312Packages.cartopy.dist
- python312Packages.django-bootstrap4
- python312Packages.django-bootstrap4.dist
- python312Packages.django-bootstrap5
- python312Packages.django-bootstrap5.dist
- python312Packages.drf-extra-fields
- python312Packages.drf-extra-fields.dist
- python312Packages.fiona
- python312Packages.fiona.dist
- python312Packages.folium
- python312Packages.folium.dist
- python312Packages.geoarrow-pandas
- python312Packages.geoarrow-pandas.dist
- python312Packages.geoarrow-pyarrow
- python312Packages.geoarrow-pyarrow.dist
- python312Packages.geodatasets
- python312Packages.geodatasets.dist
- python312Packages.geopandas
- python312Packages.geopandas.dist
- python312Packages.geoparquet
- python312Packages.geoparquet.dist
- python312Packages.inequality
- python312Packages.inequality.dist
- python312Packages.libpysal
- python312Packages.libpysal.dist
- python312Packages.mapclassify
- python312Packages.mapclassify.dist
- python312Packages.momepy
- python312Packages.momepy.dist
- python312Packages.morecantile
- python312Packages.morecantile.dist
- python312Packages.netbox-documents
- python312Packages.netbox-documents.dist
- python312Packages.osmnx
- python312Packages.osmnx.dist
- python312Packages.plotnine
- python312Packages.plotnine.dist
- python312Packages.pygmt
- python312Packages.pygmt.dist
- python312Packages.pyogrio
- python312Packages.pyogrio.dist
- python312Packages.rasterio
- python312Packages.rasterio.dist
- python312Packages.rio-tiler
- python312Packages.rio-tiler.dist
- python312Packages.rioxarray
- python312Packages.rioxarray.dist
- python312Packages.wktutils
- python312Packages.wktutils.dist
- survex

No regressions, as far as I can tell.

## Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [x] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [25.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/359497
base-commit: 7c30c17a6a81d79bb3896c2813a9f09bba134acb
