From: "glebdovzhenko" <glebdovzhenko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/0] Emscripten: node_modules fix, cache location fix.
Date: Thu, 29 May 2025 06:27:52 +0000
Message-ID: <411979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411979
X-GitHub-Login: glebdovzhenko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR fixes two issues with the current state of emscripten:
1. When launching `emcc` it complained that it could not find `html-minifier-terser` node module. [Link](https://discourse.nixos.org/t/emscripten-doesnt-see-node-modules/64001) to my original discourse post describing the issue. The module was fine, the problem was that emscripten checks a hardcoded location `node_modules/.bin` instead of `node_modules`. Fixed this by creating ".bin" subfolder and putting a copy of installed modules there. Looks hacky, but as far as I can tell emscripten requires the modules to be in both locations.
2. Default behavior for emscripten is to try to write its cache to `/nix/store`. [Link](https://github.com/NixOS/nixpkgs/issues/139943) to the GH issue. The cache location can be changed by setting `EM_CACHE` environment variable, so the problem is just that emscripten does not work out of the box when installed. The fix is based on [this solution](https://github.com/NixOS/nixpkgs/issues/139943#issuecomment-930432045). It works as follows: If `EM_CACHE` is set in the shell, nothing happens, so users can set it as they wish. If `EM_CACHE` is not set, a unique-per-derivation cache dir is put in `/tmp` and used as `EM_CACHE`, so that it just works out of the box.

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
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [Nixpkgs 25.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes/rl-2511.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/doc/manual/release-notes/rl-2505.section.md) Nixpkgs Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
- [NixOS 25.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2511.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) NixOS Release notes)
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/411979
base-commit: eabba34075ff34e4c2312a2ffce747b2e2c94a77
