From: "cassandracomar" <cassandracomar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fix(ghc): address cc-wrapper warning on darwin
Date: Fri, 21 Mar 2025 23:22:59 +0000
Message-ID: <391975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391975
X-GitHub-Login: cassandracomar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

on `aarch64-darwin`, ghc passes the target flag through as `arm64-apple-darwin`. this doesn't match the targetPlatform, so the check fails in cc-wrapper. the warning is spammy but of greater note is the indication in these PRs that this check should become a hard error as using `cc-wrapper` for a cross-compiler causes breakages.

see:
- https://github.com/NixOS/nixpkgs/pull/379593
- https://github.com/NixOS/nixpkgs/pull/323869

this check is likely to be made into a hard error at some point, so we should address it in the ghc build.

I've fixed this by having hadrian unconditionally set the target (addressing a TODO item in `common-hadrian.nix`) and modifying the name of the target in `llvm-targets` when building on `aarch64-darwin`. we already pass `--target` to configure if `configurePlatforms` includes `target`, so I've also ensured we set it there.

lastly, when `useLLVM` is set, we additionally need to make sure the LLVM target is configured or GHC ignores the target flags and passes the wrong target through anyway. so I've ensured we set the `LlvmTarget` and `bootstrap_llvm_target` configure variables.

this PR does not address the bindists. I don't know if the problem /can/ be solved there as GHC's configuration is set upstream for those -- setting `bootPkgs` to one of the bindists 1) produces the warning and 2) trying to add the same configuration settings for those compilers makes stage 0 compilation fail as the setting doesn't match the compiler's prebaked configuration. perhaps there's a way around this, I don't know.

I haven't tested yet on linux, will do as soon as I get a chance. I've also only tested this with 9.10.1. I'm not sure compiling literally every haskell package is feasible on my laptop but I will update as I get more tested. I'll switch this to "Ready for Review" when I feel I've tested as much as I can.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/391975
base-commit: 95c5cb0bc08c71a9f528e86dbed53de4c6bb90f1
