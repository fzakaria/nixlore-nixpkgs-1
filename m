From: "baileylu121" <baileylu121@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] graphhopper: init at 10.2
Date: Fri, 28 Mar 2025 21:44:40 +0000
Message-ID: <394116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394116
X-GitHub-Login: baileylu121
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[GraphHopper](https://github.com/graphhopper/graphhopper) is an open source Open Street Map based routing engine written in java and packaged in maven.

To quote their own description:

> GraphHopper is a fast and memory-efficient routing engine released under Apache License 2.0. It can be used as a Java library or standalone web server to calculate the distance, time, turn-by-turn instructions and many road attributes for a route between two or more points. Beyond this "A-to-B" routing it supports ["snap to road"](https://github.com/graphhopper/graphhopper/blob/master/README.md#Map-Matching), [Isochrone calculation](https://github.com/graphhopper/graphhopper/blob/master/README.md#Analysis), [mobile navigation](https://github.com/graphhopper/graphhopper/blob/master/README.md#mobile-apps) and [more](https://github.com/graphhopper/graphhopper/blob/master/README.md#Features). GraphHopper uses OpenStreetMap and GTFS data by default and it can import [other data sources too](https://github.com/graphhopper/graphhopper/blob/master/README.md#OpenStreetMap-Support).

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin (with a slightly older iteration of the package code)
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [x] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [25.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

The way I approached building this package was:
- Original attempt with `buildMavenPackage`: This did not work as graphhopper depends on [maven-frontend-plugin](https://github.com/eirslett/frontend-maven-plugin), which installs it's own version of node/npm and uses it to fetch a [single npm package with no dependencies](https://www.npmjs.com/package/@graphhopper/graphhopper-maps-bundle).
- As a result, I decided to write a patch which removes the dependency from `pom.xml` and instead fetch the npm package manually during the derivation.
- In light of this, I decided to implement the [double-invocation](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/maven.section.md#double-invocation-double-invocation) pattern where dependencies are fetched first and separately so I could load the tarball of the npm package into the correct place.

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/394116
base-commit: ea801ed47baa0a0f37765f0abd571482f61fbcc3
