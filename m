From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] haskellPackages: re-enable tests for many packages
Date: Sat, 22 Feb 2025 02:39:00 +0000
Message-ID: <384127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384127
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been prototyping a snippet that returns all derivations for which `doCheck = false`, but with the flag set to true instead. Then I build the whole bunch against `haskellPackages` and see which ones succeed. Out of ~300 ones, close to 100 built.

I didn't remove a good chunk of them that had scary comments, e.g.
- 32 bit only behavior (not sure how we want to test that)
- mutual cycles between test packages
- non determinism in tests

These ones also built but they have `doCheck = false` right in `hackage-packages.nix`. Not sure why
- Cabal-3.10
- Cabal-3.12
- Cabal-3.14
- haskell-src-exts
- mwc-random
- req
- websockets

Before and after this PR there's no failures when running
```
nix-build -E 'with (import ./. {}).haskell.packages.ghc98; [ HList Random123 configuration-tools css-text data-hash direct-sqlite dlist docopt doctest-parallel domain-auth fft fsnotify ghcide haeredes hath hedn hindent hspec-contrib implicit isocline memcache metrics mfsolve monad-dijkstra mysql-haskell netpbm network network-transport-tcp path-io pipes-websockets raven-haskell safecopy sequence-formats servant-auth-client socket store snap-core strive system-fileio system-filepath systemd th-printf token-bucket tree-diff typed-process unagi-chan unicode-data unordered-containers xml-picklers wai-logger webdriver wuss yi-keymap-vim zip-archive ]'
```
and there are exactly these failures when using `ghc910`: `HList`, `hindent` `ghcide`

Given the large volume, I wouldn't be surprised if we eventually end up having to add a few back, but hard to tell the reasons for a `doCheck` when there's no comment.

## Things done

- Built on platform(s)
  - [ ] x86_64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/384127
base-commit: 6ad54076207938a4ec231b55bf23d2521f0895a7
