From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] vigra: enable tests
Date: Wed, 22 Jan 2025 14:29:15 +0000
Message-ID: <375853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375853
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR enables testing of upstream-provided test cases for the package `vigra`. and switch on the tests during the build.

The test cases took a significant amount of time to run (several minutes, while the build only took 15 seconds). Whether to enable the test during build or in a package test (under `passthru.tests`) is debatable.

Update: Now the test is available as `vigra.tests.check`.

Benchmark on a 8-core, 16 logical core laptop:

| | parallel | singlethreaded |
|-|-|-|
| doCheck = false | 10s | 36s |
| doCheck = true | 2m7s | 12m52s |
```console
nixpkgs_losslesscut on  vigra-test [$] 
❯ nix-store --gc
...

nixpkgs_losslesscut on  vigra-test [$] 
❯ nix build --no-link -f . vigra.inputDerivation

nixpkgs_losslesscut on  vigra-test [$] took 40s 
❯ time nix build --no-link --impure --expr "(import ./. { }).vigra.overrideAttrs { enableParallelBuilding = true; doCheck = false; }"

real	0m10.108s
user	0m0.560s
sys	0m0.190s

nixpkgs_losslesscut on  vigra-test [$] took 10s 
❯ time nix build --no-link --impure --expr "(import ./. { }).vigra.overrideAttrs { enableParallelBuilding = false; doCheck = false; }"

real	0m36.278s
user	0m0.601s
sys	0m0.171s

nixpkgs_losslesscut on  vigra-test [$] took 36s 
❯ time nix build --no-link --impure --expr "(import ./. { }).vigra.overrideAttrs { enableParallelBuilding = true; doCheck = true; }"

real	2m7.454s
user	0m0.724s
sys	0m0.253s

nixpkgs_losslesscut on  vigra-test [$] took 2m7s 
❯ time nix build --no-link --impure --expr "(import ./. { }).vigra.overrideAttrs { enableParallelBuilding = false; doCheck = true; }"

real	12m52.407s
user	0m1.290s
sys	0m0.486s

nixpkgs_losslesscut on  vigra-test [$] took 12m52s 
❯ 
```
## Things done

- Built on platform(s)
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [25.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/375853
base-commit: f6d31ad30ed620b3dd31f4fb5762a6d825487932
