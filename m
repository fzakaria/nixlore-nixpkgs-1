From: "wildwestrom" <wildwestrom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: spatialite_tools
Date: Tue, 06 Aug 2024 13:34:03 +0000
Message-ID: <332723.c2271310065@nixpkgs.nixlore.dev>
In-Reply-To: <332723@nixpkgs.nixlore.dev>
References: <332723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332723#issuecomment-2271310065
X-GitHub-Login: wildwestrom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Supah! Now I can continue setting up valhalla. :+1:

```console
$ nix run nixpkgs/ba5fe710df27a0e4b2533b5d0d63c5b70feab7d6#spatialite_tools
undefined CMD


usage: spatitalite_tool CMD ARGLIST
==============================================================
CMD has to be one of the followings:
------------------------------------
-h or --help                      print this help message
-v or --version                   print version infos
-i or --import                    import [CSV/TXT, DBF or SHP]
-e or --export-shp                exporting some shapefile

supported ARGs are:
-------------------
-dbf or --dbf-path pathname       the full DBF path
-shp or --shapefile pathname      the shapefile path [NO SUFFIX]
-d or --db-path pathname          the SpatiaLite db path
-t or --table table_name          the db geotable
-g or --geometry-column col_name  the Geometry column
-c or --charset charset_name      a charset name
-s or --srid SRID                 the SRID
--type         [POINT | LINESTRING | POLYGON | MULTIPOINT]

optional ARGs for SHP import are:
---------------------------------
-2 or --coerce-2d                  coerce to 2D geoms [x,y]
-k or --compressed                 apply geometry compression

examples:
---------
spatialite_tool -i -dbf abc.dbf -d db.sqlite -t tbl -c CP1252
spatialite_tool -i -shp abc -d db.sqlite -t tbl -c CP1252 [-s 4326] [-g geom]
spatialite_tool -i -shp abc -d db.sqlite -t tbl -c CP1252 [-s 4326] [-2] [-k]
spatialite_tool -e -shp abc -d db.sqlite -t tbl -g geom -c CP1252 [--type POINT]
```
