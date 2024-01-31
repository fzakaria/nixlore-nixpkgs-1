From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gdal: add java bindings
Date: Wed, 31 Jan 2024 10:31:52 +0000
Message-ID: <280279.c1918827738@nixpkgs.nixlore.dev>
In-Reply-To: <280279@nixpkgs.nixlore.dev>
References: <280279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280279#issuecomment-1918827738
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 280279` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  13 packages marked as broken and skipped:

- python311Packages.worldengine
- python311Packages.worldengine.dist
- python312Packages.fiona
- python312Packages.fiona.dist
- python312Packages.geopandas
- python312Packages.geopandas.dist
- python312Packages.plotnine
- python312Packages.plotnine.dist
- python312Packages.worldengine
- python312Packages.worldengine.dist
- t-rex
- worldengine-cli
- worldengine-cli.dist

  7 packages failed to build:

- apacheHttpdPackages.mod_tile (apacheHttpdPackages_2_4.mod_tile)
- cloudcompare
- python311Packages.osmnx
- python311Packages.osmnx.dist
- python311Packages.rasterio
- python311Packages.rasterio.dist
- qgis-ltr

  75 packages built:

- entwine
- flatcam
- gdal (python311Packages.gdal)
- gdalMinimal
- gmt
- gplates
- grass
- haskellPackages.hgdal
- haskellPackages.hgdal.doc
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
- perl536Packages.Tirex
- perl536Packages.Tirex.devdoc
- perl538Packages.Tirex
- perl538Packages.Tirex.devdoc
- postgresql12JitPackages.postgis
- postgresql12JitPackages.postgis.doc
- postgresql12Packages.postgis
- postgresql12Packages.postgis.doc
- postgresql13JitPackages.postgis
- postgresql13JitPackages.postgis.doc
- postgresql13Packages.postgis
- postgresql13Packages.postgis.doc
- postgresql14JitPackages.postgis
- postgresql14JitPackages.postgis.doc
- postgresql14Packages.postgis
- postgresql14Packages.postgis.doc
- postgresqlJitPackages.postgis (postgresql15JitPackages.postgis)
- postgresqlJitPackages.postgis.doc (postgresql15JitPackages.postgis.doc)
- postgresqlPackages.postgis (postgresql15Packages.postgis)
- postgresqlPackages.postgis.doc (postgresql15Packages.postgis.doc)
- postgresql16JitPackages.postgis
- postgresql16JitPackages.postgis.doc
- postgresql16Packages.postgis
- postgresql16Packages.postgis.doc
- python311Packages.bsuite
- python311Packages.bsuite.dist
- python311Packages.cartopy
- python311Packages.cartopy.dist
- python311Packages.django-bootstrap4
- python311Packages.django-bootstrap4.dist
- python311Packages.fiona
- python311Packages.fiona.dist
- python311Packages.folium
- python311Packages.folium.dist
- python311Packages.geopandas
- python311Packages.geopandas.dist
- python311Packages.plotnine
- python311Packages.plotnine.dist
- python311Packages.pygmt
- python311Packages.pygmt.dist
- python311Packages.python-mapnik
- python311Packages.python-mapnik.dist
- python311Packages.wktutils
- python311Packages.wktutils.dist
- python312Packages.gdal
- python312Packages.pygmt
- python312Packages.pygmt.dist
- pytrainer
- pytrainer.dist
- qgis
- qmapshack
- saga
- sumo
- udig
- vpv

* QGIS-LTR build failure is OK (see https://github.com/NixOS/nixpkgs/pull/283718)
* rasterio test failure is flaky test (manual `nix-build -A python311Packages.rasterio` was successful)
```
E           hypothesis.errors.Flaky: Hypothesis test_outer_boundless_pixel_fidelity(path_rgb_byte_tif='/build/source/tests/data/RGB.byte.tif', col_start=-3, row_start=-53, col_stop=2, row_stop=256) produces unreliable results: Falsified on the first call but did not on a subsequent one
E           Falsifying example: test_outer_boundless_pixel_fidelity(
E               path_rgb_byte_tif='/build/source/tests/data/RGB.byte.tif',
E               col_start=-3,
E               row_start=-53,
E               col_stop=2,
E               row_stop=256,
E           )
E           Unreliable test timings! On an initial run, this test took 597.15ms, which exceeded the deadline of 200.00ms, but on a subsequent run it took 40.38 ms, which did not. If you expect this sort of variability in your test timings, consider turning deadlines off for this test by setting deadline=None.

/nix/store/1yhs34ajg2s4ydqvnlflkc8imhg4pl2g-python3.11-hypothesis-6.91.0/lib/python3.11/site-packages/hypothesis/core.py:892: Flaky
```
