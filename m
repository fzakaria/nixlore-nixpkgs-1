From: "wildwestrom" <wildwestrom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spatialite-tools: add missing libz dependency
Date: Tue, 06 Aug 2024 16:49:50 +0000
Message-ID: <332727.c2271723984@nixpkgs.nixlore.dev>
In-Reply-To: <332727@nixpkgs.nixlore.dev>
References: <332727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332727#issuecomment-2271723984
X-GitHub-Login: wildwestrom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After running another review, my setup started working (inexplicably).

```console
❯ nix run nixpkgs#nixpkgs-review -- pr 332727
no oauth token found for github.com
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/332727/head:refs/nixpkgs-review/1
From https://github.com/NixOS/nixpkgs
 + d6de18216fda...ba5fe710df27 refs/pull/332727/head -> refs/nixpkgs-review/1  (forced update)
$ git worktree add /home/main/.cache/nixpkgs-review/pr-332727-3/nixpkgs e16e4d74c55c7780781487cee2325ffc6120e6a7
Preparing worktree (detached HEAD e16e4d74c55c)
Updating files: 100% (42701/42701), done.
HEAD is now at e16e4d74c55c Merge pull request #332199 from illdefined/vapoursynth-new
$ git merge --no-commit --no-ff ba5fe710df27a0e4b2533b5d0d63c5b70feab7d6
Automatic merge went well; stopped before committing as requested
$ nix build --nix-path nixpkgs=/home/main/.cache/nixpkgs-review/pr-332727-3/nixpkgs nixpkgs-overlays=/tmp/tmpiiju9cof --extra-experimental-features nix-command no-url-literals --no-link --keep-going --no-allow-import-from-derivation --option build-use-sandbox relaxed -f /home/main/.cache/nixpkgs-review/pr-332727-3/build.nix

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/332727

1 package built:
spatialite_tools

$ /nix/store/6r0bm8shswm9v08kzvq24ib48mx3kxmn-nix-2.18.1/bin/nix-shell /home/main/.cache/nixpkgs-review/pr-332727-3/shell.nix --nix-path nixpkgs=/home/main/.cache/nixpkgs-review/pr-332727-3/nixpkgs nixpkgs-overlays=/tmp/tmpiiju9cof

[nix-shell:~/.cache/nixpkgs-review/pr-332727-3]$ spa
spa-acp-tool              spatialite_dxf            spatialite_tool
spa-inspect               spatialite_gml            spatialite_xml2utf8
spa-json-dump             spatialite_network        spatialite_xml_collapse
spa-monitor               spatialite_osm_filter     spatialite_xml_load
spa-resample              spatialite_osm_map        spatialite_xml_print
spatialite                spatialite_osm_net        spatialite_xml_validator
spatialite_convert        spatialite_osm_overpass   spawn_console
spatialite_dem            spatialite_osm_raw        spawn_login

[nix-shell:~/.cache/nixpkgs-review/pr-332727-3]$ spatialite
SpatiaLite version ..: 5.1.0	Supported Extensions:
	- 'VirtualShape'	[direct Shapefile access]
	- 'VirtualDbf'		[direct DBF access]
	- 'VirtualText'		[direct CSV/TXT access]
	- 'VirtualGeoJSON'		[direct GeoJSON access]
	- 'VirtualXL'		[direct XLS access]
	- 'VirtualNetwork'	[Dijkstra shortest path - obsolete]
	- 'RTree'		[Spatial Index - R*Tree]
	- 'MbrCache'		[Spatial Index - MBR cache]
	- 'VirtualFDO'		[FDO-OGR interoperability]
	- 'VirtualBBox'		[BoundingBox tables]
	- 'VirtualSpatialIndex'	[R*Tree metahandler]
	- 'VirtualElementary'	[ElemGeoms metahandler]
	- 'VirtualRouting'	[Dijkstra shortest path - advanced]
	- 'VirtualKNN2'	[K-Nearest Neighbors metahandler]
	- 'VirtualGPKG'	[OGC GeoPackage interoperability]
	- 'VirtualXPath'	[XML Path Language - XPath]
	- 'SpatiaLite'		[Spatial SQL - OGC]
PROJ version ........: Rel. 9.4.1, June 1st, 2024
GEOS version ........: 3.12.2-CAPI-1.18.2
RTTOPO version ......: 1.1.0
TARGET CPU ..........: x86_64-unknown-linux-gnu
the SPATIAL_REF_SYS table already contains some row(s)
SQLite version ......: 3.46.0
Enter ".help" for instructions
SQLite version 3.46.0 2024-05-23 13:25:27
Enter ".help" for instructions
Enter SQL statements terminated with a ";"
spatialite>
```
