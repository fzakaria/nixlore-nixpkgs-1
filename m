From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gdal: 3.8.5 -> 3.9.0
Date: Wed, 22 May 2024 06:54:54 +0000
Message-ID: <311310.c2124006892@nixpkgs.nixlore.dev>
In-Reply-To: <311310@nixpkgs.nixlore.dev>
References: <311310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311310#issuecomment-2124006892
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 311310` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages marked as broken and skipped:

- python311Packages.worldengine
- python311Packages.worldengine.dist
- python312Packages.worldengine
- python312Packages.worldengine.dist
- worldengine-cli
- worldengine-cli.dist

  41 packages failed to build:

- apacheHttpdPackages.mod_tile (apacheHttpdPackages_2_4.mod_tile)
- cloudcompare
- entwine
- grass
- pdal
- python311Packages.bsuite
- python311Packages.bsuite.dist
- python311Packages.cartopy
- python311Packages.cartopy.dist
- python311Packages.folium
- python311Packages.folium.dist
- python311Packages.geopandas
- python311Packages.geopandas.dist
- python311Packages.osmnx
- python311Packages.osmnx.dist
- python311Packages.plotnine
- python311Packages.plotnine.dist
- python311Packages.rasterio
- python311Packages.rasterio.dist
- python311Packages.shimmy
- python311Packages.shimmy.dist
- python311Packages.wktutils
- python311Packages.wktutils.dist
- python312Packages.bsuite
- python312Packages.bsuite.dist
- python312Packages.cartopy
- python312Packages.cartopy.dist
- python312Packages.folium
- python312Packages.folium.dist
- python312Packages.geopandas
- python312Packages.geopandas.dist
- python312Packages.osmnx
- python312Packages.osmnx.dist
- python312Packages.plotnine
- python312Packages.plotnine.dist
- python312Packages.rasterio
- python312Packages.rasterio.dist
- python312Packages.wktutils
- python312Packages.wktutils.dist
- qgis
- qgis-ltr

  67 packages built:

- gdal (python311Packages.gdal)
- gdalMinimal
- gmt
- gplates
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
- python311Packages.django-bootstrap4
- python311Packages.django-bootstrap4.dist
- python311Packages.django-bootstrap5
- python311Packages.django-bootstrap5.dist
- python311Packages.fiona
- python311Packages.fiona.dist
- python311Packages.pygmt
- python311Packages.pygmt.dist
- python311Packages.python-mapnik
- python311Packages.python-mapnik.dist
- python312Packages.django-bootstrap4
- python312Packages.django-bootstrap4.dist
- python312Packages.django-bootstrap5
- python312Packages.django-bootstrap5.dist
- python312Packages.fiona
- python312Packages.fiona.dist
- python312Packages.gdal
- python312Packages.pygmt
- python312Packages.pygmt.dist
- pytrainer
- pytrainer.dist
- qmapshack
- saga
- sumo
- t-rex
- udig
- vpv

## Logs

* pdal (`pdal_io_ogr_writer_test` is failing) (https://github.com/PDAL/PDAL/issues/4403)
```
 42/129 Test  #42: pdal_io_ogr_writer_test ......................***Failed    5.75 sec                                                                                                                                                        │
│[==========] Running 15 tests from 1 test suite.                                                                                                                                                                                              │
│[----------] Global test environment set-up.                                                                                                                                                                                                  │
│[----------] 15 tests from OGRWriterTest                                                                                                                                                                                                      │
│[ RUN      ] OGRWriterTest.shapefile                                                                                                                                                                                                          │
│[       OK ] OGRWriterTest.shapefile (421 ms)                                                                                                                                                                                                 │
│[ RUN      ] OGRWriterTest.json                                                                                                                                                                                                               │
│[       OK ] OGRWriterTest.json (431 ms)                                                                                                                                                                                                      │
│[ RUN      ] OGRWriterTest.geopackage                                                                                                                                                                                                         │
│[       OK ] OGRWriterTest.geopackage (448 ms)                                                                                                                                                                                                │
│[ RUN      ] OGRWriterTest.creation_options                                                                                                                                                                                                   │
│/build/source/test/unit/io/OGRWriterTest.cpp:121: Failure                                                                                                                                                                                     │
│Expected equality of these values:                                                                                                                                                                                                            │
│  compare(infofile, outinfofile, 1)                                                                                                                                                                                                           │
│    Which is: 4                                                                                                                                                                                                                               │
│  0                                                                                                                                                                                                                                           │
│  (/build/source/test/data/ogr/creation_options.geojson.ogrinfo <-> /build/source/test/data/../temp/ogr/creation_options.geojson.ogrinfo)                                                                                                     │
│[  FAILED  ] OGRWriterTest.creation_options (487 ms)                                                                                                                                                                                          │
│[ RUN      ] OGRWriterTest.shapefile_measure                                                                                                                                                                                                  │
│[       OK ] OGRWriterTest.shapefile_measure (623 ms)                                                                                                                                                                                         │
│[ RUN      ] OGRWriterTest.attrs_all                                                                                                                                                                                                          │
│[       OK ] OGRWriterTest.attrs_all (583 ms)                                                                                                                                                                                                 │
│[ RUN      ] OGRWriterTest.geopackage_attrs_all                                                                                                                                                                                               │
│/build/source/test/unit/io/OGRWriterTest.cpp:121: Failure                                                                                                                                                                                     │
│Expected equality of these values:                                                                                                                                                                                                            │
│  compare(infofile, outinfofile, 1)                                                                                                                                                                                                           │
│    Which is: 237                                                                                                                                                                                                                             │
│  0                                                                                                                                                                                                                                           │
│  (/build/source/test/data/ogr/geopackage_attrs_all.gpkg.ogrinfo <-> /build/source/test/data/../temp/ogr/geopackage_attrs_all.gpkg.ogrinfo)                                                                                                   │
│[  FAILED  ] OGRWriterTest.geopackage_attrs_all (273 ms)                                                                                                             
```
