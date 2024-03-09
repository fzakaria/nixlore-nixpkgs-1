From: "sinavir" <sinavir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python311Packages.aiohttp-client-cache: Use standard packaging
Date: Sat, 09 Mar 2024 23:06:53 +0000
Message-ID: <294592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294592
X-GitHub-Login: sinavir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

The current packaging makes it impossible to deal with python overrides. More precisely, I got a problem when trying to package a new package with a modified version of python :
```
Found duplicated packages in closure for dependency 'aiohttp':
  aiohttp 3.9.3 (/nix/store/idh9g9m80jdjlg6jmyh5z89p03pdrr2n-python3.11-aiohttp-3.9.3)
    dependency chain:
      this derivation: /nix/store/yw1j61319zdlib27z17d4dgf6qq1zj60-python3.11-homeassistant-api-4.2.1
      ...depending on: /nix/store/idh9g9m80jdjlg6jmyh5z89p03pdrr2n-python3.11-aiohttp-3.9.3
  aiohttp 3.9.3 (/nix/store/z8gd5li9y5ycbjvskraq8q78gnvallfg-python3.11-aiohttp-3.9.3)
    dependency chain:
      this derivation: /nix/store/yw1j61319zdlib27z17d4dgf6qq1zj60-python3.11-homeassistant-api-4.2.1
      ...depending on: /nix/store/5jnv202px2znrw741ydmi1razzwhrk6q-python3.11-aiohttp_client_cache-0.11.0
      ...depending on: /nix/store/z8gd5li9y5ycbjvskraq8q78gnvallfg-python3.11-aiohttp-3.9.3
```
In the first case it is pointing to aiohttp built with my modified version of python. The second case aiohttp is built against python3 (due to defective packaging). I believe this problem may also arise if the "modified python" is just python 3.12.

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
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) (or backporting [23.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md) and [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/294592
base-commit: 9336998b519fa62fa13ec0e2c770ff0178d6c3d6
