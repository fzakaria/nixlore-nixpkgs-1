From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gdal: unbreak
Date: Sun, 12 Nov 2023 22:44:59 +0000
Message-ID: <267117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267117
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Disables failing test. It was fixed upstream in https://github.com/OSGeo/gdal/commit/c8b471ca1e6318866ff668d2b57bb6f076e3ae29, tagged in 3.8.0RC1. It nor the whole PR can be cherry picked.

ZHF #265948:

`x86_64-linux gdal-3.7.3 <https://hydra.nixos.org/build/240203404>` dependents:

- apacheHttpdPackages.mod_tile.x86_64-linux
- apacheHttpdPackages_2_4.mod_tile.x86_64-linux
- cloudcompare.x86_64-linux
- entwine.x86_64-linux
- gmt.x86_64-linux
- gplates.x86_64-linux
- haskellPackages.hgdal.x86_64-linux
- mapcache.x86_64-linux
- mapnik.x86_64-linux
- mapproxy.x86_64-linux
- mapserver.x86_64-linux
- merkaartor.x86_64-linux
- octavePackages.mapping.x86_64-linux
- openorienteering-mapper.x86_64-linux
- paraview.x86_64-linux
- pdal.x86_64-linux
- perl536Packages.Tirex.x86_64-linux
- perl538Packages.Tirex.x86_64-linux
- postgresql12JitPackages.postgis.x86_64-linux
- postgresql12Packages.postgis.x86_64-linux
- postgresql13JitPackages.postgis.x86_64-linux
- postgresql13Packages.postgis.x86_64-linux
- postgresql14JitPackages.postgis.x86_64-linux
- postgresql14Packages.postgis.x86_64-linux
- postgresql15JitPackages.postgis.x86_64-linux
- postgresql15Packages.postgis.x86_64-linux
- postgresql16JitPackages.postgis.x86_64-linux
- postgresql16Packages.postgis.x86_64-linux
- postgresqlJitPackages.postgis.x86_64-linux
- postgresqlPackages.postgis.x86_64-linux
- python310Packages.pygmt.x86_64-linux
- python310Packages.python-mapnik.x86_64-linux
- python311Packages.bsuite.x86_64-linux
- python311Packages.cartopy.x86_64-linux
- python311Packages.django-bootstrap4.x86_64-linux
- python311Packages.fiona.x86_64-linux
- python311Packages.folium.x86_64-linux
- python311Packages.geopandas.x86_64-linux
- python311Packages.osmnx.x86_64-linux
- python311Packages.plotnine.x86_64-linux
- python311Packages.pygmt.x86_64-linux
- python311Packages.python-mapnik.x86_64-linux
- python311Packages.rasterio.x86_64-linux
- python311Packages.wktutils.x86_64-linux
- qmapshack.x86_64-linux
- saga.x86_64-linux
- sumo.x86_64-linux
- udig.x86_64-linux
- vpv.x86_64-linux

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

#

---
GitHub: https://github.com/NixOS/nixpkgs/pull/267117
base-commit: 45c8340ae636b0f2bb25a2d13e230071f73acb33
