From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lix: package `nix-eval-jobs`
Date: Wed, 19 Mar 2025 23:19:26 +0000
Message-ID: <391402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391402
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds packaging for the Lix fork of `nix-eval-jobs`.

`lixVersions.lix_2_91` has been renamed to `lixPackageSets.lix_2_91.lix`.

The elements of `lixPackageSets` are proper scopes instead of single packages. This makes it easy to build `nix-eval-jobs` against the correct version of Lix.

TODO:
- [x] Should the attribute be called `nix-eval-jobs` or `lix-eval-jobs`?
- [x] Should the overridden dependencies be part of the scope as well, or should I keep those hidden like they were previously?
```
$ nix repl --file .
nix-repl> lixPackageSets.lix_2_91
{
  Security = «derivation /nix/store/ivj0dwr2g18gf3bci9xva6g8qfan59ya-Security-11.0.drv»;
  aws-sdk-cpp = «derivation /nix/store/cds59fiybckyg0d4ls5a4l5afp2y1q1c-aws-sdk-cpp-1.11.448.drv»;
  boehmgc = «derivation /nix/store/r6i08v2sj1gkxf1nwq79sm6qfc96qlbs-boehm-gc-8.2.8.drv»;
  callPackage = «lambda callPackageWith @ /Users/wiggles/nixpkgs/lixos-module/lib/customisation.nix:240:15»;
  confDir = "/etc";
  lix = «derivation /nix/store/1mmy5wyr8fmprc52f9xkgrvn3qm7wfs3-lix-2.91.1.drv»;
  newScope = «lambda newScope @ /Users/wiggles/nixpkgs/lixos-module/lib/customisation.nix:609:20»;
  nix-eval-jobs = «derivation /nix/store/ka5lm9g1ylbzznzrdfkyadgkjxvhvjvv-nix-eval-jobs-2.91.0.drv»;
  overrideScope = «lambda overrideScope @ /Users/wiggles/nixpkgs/lixos-module/lib/customisation.nix:611:25»;
  packages = «lambda @ /Users/wiggles/nixpkgs/lixos-module/pkgs/tools/package-management/lix/default.nix:22:29»;
  stateDir = "/nix/var";
  storeDir = "/nix/store";
}
```
## Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/391402
base-commit: 4c36f071483f6d4972438585b9b33aaa218c2793
