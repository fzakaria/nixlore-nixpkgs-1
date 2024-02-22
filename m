From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] proj-data: add proj-data package and integration support
Date: Thu, 22 Feb 2024 15:18:46 +0000
Message-ID: <290643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290643
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

* add  `proj-data` package to `proj`

* add optional support for installing `proj-data` grid files to `proj` using `withProjData` passthru function

### Implementation notes

AFAIK, installation of `proj-data` resource files in `share/proj` directory is the only user-friendly way of enabling them for all programs using `proj`. Another alternative methods are:

* setting `PROJ_DATA` variable to `${proj}/share/proj:${proj-data}`
* adding them to user home directories

which can be very tricky for other applications using `proj` in containers or multi-user environments and can be error-prone.
For more information, see: https://proj.org/en/9.3/resource_files.html

Installation of `proj-data` files to `proj` is optional, because `proj-data` repository size is large (can reach 1GB of size soon) and `proj-data` support is not always needed.

## Example usage

* Example of building proj package without proj-data support:
```
$ nix-build -A proj

ls ./result/share/proj
CH  deformation_model.schema.json  GL27  ITRF2000  ITRF2008  ITRF2014  nad27  nad83  nad.lst  other.extra  proj.db  proj.ini  projjson.schema.json  triangulation.schema.json  world
```
* Example of building proj package containing proj-data grids provided by nz_linz:
```
$ nix-build -I nixpkgs=. -E 'with import <nixpkgs> {}; proj.withProjData [ "nz_linz" ]'

$ ls ./result/share/proj
CH                               nz_linz_gisbht1926-nzvd2016.tif         nz_linz_nzgd2000-c220110222-grid01.tif   nz_linz_nzgd2000-ka20161114-grid03.tif   nz_linz_nzgd2000-mq20041223-grid012.tif  nz_linz_stisht1977-nzvd2016.tif
deformation_model.schema.json    nz_linz_lyttht1937-nzvd2016.tif         nz_linz_nzgd2000-c320110613-grid01.tif   nz_linz_nzgd2000-ka20161114-grid04.tif   nz_linz_nzgd2000-mq20041223-grid013.tif  nz_linz_taraht1970-nzvd2016.tif
GL27                             nz_linz_motuht1953-nzvd2016.tif         nz_linz_nzgd2000-c420111223-grid01.tif   nz_linz_nzgd2000-ka20161114-grid05.tif   nz_linz_nzgd2000-mq20041223-grid014.tif  nz_linz_wellht1953-nzvd2016.tif
ITRF2000                         nz_linz_napiht1962-nzvd2016.tif         nz_linz_nzgd2000-ch20160214-grid01.tif   nz_linz_nzgd2000-ka20161114-grid06.tif   nz_linz_nzgd2000-mq20041223-grid015.tif  other.extra
ITRF2008                         nz_linz_nelsht1955-nzvd2016.tif         nz_linz_nzgd2000-cs20130721-grid01.tif   nz_linz_nzgd2000-ka20161114-grid07.tif   nz_linz_nzgd2000-mq20041223-grid016.tif  proj.db
ITRF2014                         nz_linz_nzgd2000-20000101.json          nz_linz_nzgd2000-cs20130721-grid02.tif   nz_linz_nzgd2000-ka20161114-grid08.tif   nz_linz_nzgd2000-ndm-grid01.tif          proj.ini
nad27                            nz_linz_nzgd2000-20130801.json          nz_linz_nzgd2000-ds20090715-grid011.tif  nz_linz_nzgd2000-ka20161114-grid09.tif   nz_linz_nzgd2000-ndm-grid02.tif          projjson.schema.json
nad83                            nz_linz_nzgd2000-20140201.json          nz_linz_nzgd2000-ds20090715-grid012.tif  nz_linz_nzgd2000-ka20161114-grid10.tif   nz_linz_nzgd2000-si20030821-grid01.tif   README-PROJ-DATA.md
nad.lst                          nz_linz_nzgd2000-20150101.json          nz_linz_nzgd2000-ds20090715-grid013.tif  nz_linz_nzgd2000-ka20161114-grid11.tif   nz_linz_nzgd2kgrid0005.tif               triangulation.schema.json
nz_linz_auckht1946-nzvd2016.tif  nz_linz_nzgd2000-20160701.json          nz_linz_nzgd2000-ds20090715-grid014.tif  nz_linz_nzgd2000-ka20161114-grid12.tif   nz_linz_nzgeoid2009.tif                  world
nz_linz_blufht1955-nzvd2016.tif  nz_linz_nzgd2000-20171201.json          nz_linz_nzgd2000-gs20071016-grid01.tif   nz_linz_nzgd2000-lg20130816-grid01.tif   nz_linz_nzgeoid2016.tif
nz_linz_dublht1960-nzvd2016.tif  nz_linz_nzgd2000-20180701.json          nz_linz_nzgd2000-ka20161114-grid01.tif   nz_linz_nzgd2000-lg20130816-grid02.tif   nz_linz_ontpht1964-nzvd2016.tif
nz_linz_duneht1958-nzvd2016.tif  nz_linz_nzgd2000-c120100904-grid01.tif  nz_linz_nzgd2000-ka20161114-grid02.tif   nz_linz_nzgd2000-mq20041223-grid011.tif  nz_linz_README.txt
```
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
- [24.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) (or backporting [23.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md) and [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/290643
base-commit: c3c1ef9cae0b4683260c31eb8c7da5520eab5cd9
