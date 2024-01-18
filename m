From: "rollf" <rollf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] geoserver: add extensions and update script
Date: Thu, 18 Jan 2024 09:40:28 +0000
Message-ID: <281739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281739
X-GitHub-Login: rollf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

This PR adds the  possibility to run `geoserver` with extensions. This is achieved by adding the function `geoserver.[passthru.]withExtensions` that expects a `selector` function that selects extensions among a given list and returns a `geoserver` derivation with the selected extensions installed. Example:
```nix
geoserverWithImporterExtension = pkgs.geoserver.withExtensions (ps: with ps; [ importer ]);
```
All extensions are listed in a new file `geoserver/extensions.nix`. They are fed to `withExtensions` upon invocation. The standard procedure to install extensions is followed (i.e. unpack extension content into `geoserver/webapps/geoserver/WEB-INF/lib`). My initial implementation used `symlinkJoin`. While the server starts, trying to access it results in `java.io.FileNotFoundException: Could not open ServletContext resource [/WEB-INF/dispatcher-servlet.xml]`. Besides, the wrappers (`geoserver-startup`, `geoserver-shutdown`) would have to be rewritten. So the current implementation copies the files from the extension's `$out` into geoserver's `$out`. Some extensions have dependencies. This is coped with. Some extensions do not work currently. Those are commented out for now.

Since there are >50 extensions, an `update.sh` script has been added to automatically update both `geoserver` as well as all extensions. The script is designed to work by either fetching the latest Geoserver version from GitHub or by providing specific versions. Example:
```bash
cd nixpkgs
export DEBUG=1
export UPDATE_NIX_OLD_VERSION=2.24.1
export UPDATE_NIX_NEW_VERSION=2.24.2
./pkgs/servers/geospatial/geoserver/update.sh # update geoserver + all plugins
./pkgs/servers/geospatial/geoserver/update.sh importer # update geoserver + importer plugin
```
`passthru.updateScript` is set to this new script and things should work as intended (see Nixpkgs manual [section](https://nixos.org/manual/nixpkgs/stable/#special-variables) on `passthru.updateScript`)

`nixos/tests/geoserver.nix` has been adapted to test several geoserver installations. Crucially, a test is run with (nearly) all extensions enabled. This test checks for known issues in the log file.

I think there is room for improvement in this PR and I'm happy to work in comments. Overall, I think the approach is sound.

ToDos:
* [ ] Add entry to "Other Notable Changes" in the 24.05 release notes?

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/281739
base-commit: 45b70ce5a428a22e32f297587e8b95be6d2203da
