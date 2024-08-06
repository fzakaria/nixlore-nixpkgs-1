From: "wildwestrom" <wildwestrom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spatialite-tools: add missing libz dependency
Date: Tue, 06 Aug 2024 15:25:14 +0000
Message-ID: <332727.c2271564448@nixpkgs.nixlore.dev>
In-Reply-To: <332727@nixpkgs.nixlore.dev>
References: <332727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332727#issuecomment-2271564448
X-GitHub-Login: wildwestrom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was the one who originally submitted #332723. Everything seems to be working now on my machine (x86_64, NixOS).

```console
❯ nix run nixpkgs/ba5fe710df27a0e4b2533b5d0d63c5b70feab7d6#spatialite_tools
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

Trying to do a review however failed.
```console
❯ nix run nixpkgs#nixpkgs-review -- pr 332727
no oauth token found for github.com
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/332727/head:refs/nixpkgs-review/1
$ git worktree add /home/main/.cache/nixpkgs-review/pr-332727-2/nixpkgs 2a13929e1f191b3690dd2f2db13098b04adb9043
Preparing worktree (detached HEAD 2a13929e1f19)
Updating files: 100% (42701/42701), done.
HEAD is now at 2a13929e1f19 postgresqlPackages.timescaledb_toolkit: fix on macos (#332353)
$ git merge --no-commit --no-ff ba5fe710df27a0e4b2533b5d0d63c5b70feab7d6
fatal: refusing to merge unrelated histories
https://github.com/NixOS/nixpkgs/pull/332727 failed to build: Failed to merge ba5fe710df27a0e4b2533b5d0d63c5b70feab7d6 into /home/main/.cache/nixpkgs-review/pr-332727-2/nixpkgs. git merge failed with exit code 128
$ git worktree remove -f /home/main/.cache/nixpkgs-review/pr-332727-2/nixpkgs`
```
