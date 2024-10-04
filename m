From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geoserver: 2.25.3 -> 2.26.0
Date: Fri, 04 Oct 2024 08:44:40 +0000
Message-ID: <345638.c2393168468@nixpkgs.nixlore.dev>
In-Reply-To: <345638@nixpkgs.nixlore.dev>
References: <345638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345638#issuecomment-2393168468
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> libxml2

It is really annoying. I'm not sure what others are doing. 

Quick search shows only few packages with `enableHttp` override, most of them are our ones. But I have a feeling that it was more before.

```
git grep "libxml2" | grep "enableHttp"
pkgs/applications/gis/grass/default.nix:    (libxml2.override { enableHttp = true; })
pkgs/applications/misc/mysql-workbench/default.nix:    (libxml2.override { enableHttp = true; })
pkgs/by-name/ma/mapserver/package.nix:    (libxml2.override { enableHttp = true; })
pkgs/development/libraries/gdal/default.nix:      (libxml2.override { enableHttp = true; })
pkgs/development/libraries/librasterlite2/default.nix:    (libxml2.override { enableHttp = true; })
pkgs/development/libraries/libspatialite/default.nix:    (libxml2.override { enableHttp = true; })
pkgs/development/libraries/mapnik/default.nix:    (libxml2.override { enableHttp = true; })
pkgs/development/libraries/pdal/default.nix:    (libxml2.override { enableHttp = true; })
pkgs/games/armagetronad/default.nix:      buildInputs = lib.singleton (libxml2.override { enableHttp = true; })
pkgs/servers/sql/postgresql/generic.nix:      (libxml2.override {enableHttp = true;})
```
