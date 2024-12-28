From: "bleetube" <bleetube@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] albyhub: init at 1.17.1
Date: Sat, 28 Dec 2024 21:47:08 +0000
Message-ID: <368929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368929
X-GitHub-Login: bleetube
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#369196

This turned out to be yarn + Go + CGO + Rust shared libraries with Go bindings Nix derivation. Most of this was new territory for me! I used the [Dockerfile](https://github.com/getAlby/hub/blob/master/Dockerfile) as a starting point for how this is supposed to be built.

Progress:

- [x] prebuild frontend artifacts
- [x] buildinput for precompiled ldk_node
- [x]  buildinput for precompiled breez_sdk
- [x]  buildinput for precompiled "glalby_bindings"
- [x] clean RPATHs
- [x] build and run `http`
- [x] minor cleanup
- [x] set up build imports, somehow
- [x] handle the LDK cargo.lock without including the whole thing
- [x] rename the binary name from `http` to `albyhub`
- [x] request clarity for the lnd-node-go [license](https://github.com/getAlby/ldk-node-go/issues/27)

[breez and glalby are no longer supported](https://github.com/getAlby/glalby/issues/18) and slated to be removed in 1.16. This package currently pulls them in as pre-compiled shared libraries. I was going to build them from source, which is when I discovered they are being removed. Just as well, there were quite a few issues trying to get them to build. I think keeping the pre-compiled bins is good enough for the package init. I'd maybe hold off on adding the package to a stable channel until 1.16.0 lands and they can be removed. Hopefully by then the license will be clarified on the lnd-node-go submodule too.

Minor note on the pre-compiled breez/glalby libs: I tried to use `autoPatchelfHook` to clean the RPATHs, but the resulting binary would still have forbidden references to /build/. So to clean the RPATHs I had to add a postInstall step with `patchelf --set-rpath "${lib.makeLibraryPath buildInputs}" $out/bin/http`. It'll be nice to remove all of this when 1.16.0 lands.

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
- [25.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/368929
base-commit: 3b6ac1937327e231397e84bf3f39494a408bb40d
