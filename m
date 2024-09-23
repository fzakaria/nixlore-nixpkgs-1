From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] postgresqlPackages: replace custom installPhase with buildPostgresqlExtension helper
Date: Mon, 23 Sep 2024 19:37:36 +0000
Message-ID: <344039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344039
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Most postgres extensions are built with PGXS, postgres' build system for extension. All of them have in common, that they override the installPhase, because the pgxs Makefiles don't work correctly in nixpkgs out of the box. This PR fixes that - by providing the `DESTDIR` option, which all those Makefiles support. However, this will be added to the full paths which are returned by pg_config and will temporarily result in paths installed as `$out/nix/store/..-postgresql-.../<proper-path`. To deal with that, a postInstall hook cleans up and moves the files back to `$out/` directly without the additional `nix/store/...`.

This works nicely - I was able to build all extension like this without any custom installPhases anymore. Even more, I was able to significantly simplify the `postgis` derivation with that.

The current approach has two downsides, from what I can tell:
- `postInstall` doesn't work as expected, because at this time the files are still in `$out/nix/store/.../` instead of `$out`. The postInstall hook registered via setup hook will always run **after** the `postInstall` hook in the derivation.
- All packages having `postgresql` in their build dependencies will get this setup hook and thus the `DESTDIR` setting automatically, not only the extensions in `postgresql/ext`. While this is good thing for those which use PGXS - there might some other packages that just happen to have postgresql as a dependency without it's build system. Setting `DESTDIR` could have unintended effects, **if** they happen to use that differently.

One way to solve both of this would me to create a wrapper around `mkDerivation` specifically for postgresql extensions - and then prepend the `postInstall` hook code to the derivation-provided `postInstall` code. This would always run first, making `postInstall` work normally again. This wrapper would have to be used explicitly - and all postgresql extensions would do so. Other packages would not be affected.

Before I go that way, I would like to have some feedback on the general approach here and whether is anything that I might have missed or is not working currently. Since `postgis` is changed / simplified the most, I'd welcome a review of some of the postgis maintainers: @NixOS/geospatial @MarcWeber

## Things done

- Built on platform(s)
  - [x] x86_64-linux (all extensions, each on a supported postgresql version)
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin (all extensions, each on a supported postgresql version)
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) (or backporting [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) and [24.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/344039
base-commit: 4147fbe5542d11d8a1eb75fd6f17f94be3464478
