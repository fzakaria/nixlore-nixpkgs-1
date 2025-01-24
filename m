From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/pay-respects: fix environment config
Date: Fri, 24 Jan 2025 17:39:53 +0000
Message-ID: <376453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376453
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unable to build flake since this was introduced, seems it clobbers other configuration attributes causing evaluation to fail. Haven't validated it produces the desired output, yet... just tested getting my flake to evaluate again since I dont use this module and haven't been able to build since it made it to nixos-unstable.

Follow up to https://github.com/NixOS/nixpkgs/pull/357425
```bash
info  Switching system configuration to .#
error:
       … while calling the 'seq' builtin
         at /nix/store/0mvgypp6dk31wdwx7kf6k2g565mpvhjy-source/lib/modules.nix:334:18:
          333|         options = checked options;
          334|         config = checked (removeAttrs config [ "_module" ]);
             |                  ^
          335|         _module = checked (config._module);

       … while evaluating a branch condition
         at /nix/store/0mvgypp6dk31wdwx7kf6k2g565mpvhjy-source/lib/modules.nix:273:9:
          272|       checkUnmatched =
          273|         if config._module.check && config._module.freeformType == null && merged.unmatchedDefns != [] then
             |         ^
          274|           let

       … while evaluating the option `_module.check':

       … while evaluating definitions from `/nix/store/0mvgypp6dk31wdwx7kf6k2g565mpvhjy-source/nixos/modules/rename.nix':

       … while evaluating the module argument `pkgs' in "/nix/store/0mvgypp6dk31wdwx7kf6k2g565mpvhjy-source/nixos/modules/programs/pay-respects.nix":

       … while evaluating definitions from `/nix/store/0mvgypp6dk31wdwx7kf6k2g565mpvhjy-source/flake.nix':

       … while evaluating the option `_module.check':

       … while evaluating definitions from `/nix/store/0mvgypp6dk31wdwx7kf6k2g565mpvhjy-source/nixos/modules/rename.nix':

       … while evaluating the module argument `pkgs' in "/nix/store/0mvgypp6dk31wdwx7kf6k2g565mpvhjy-source/nixos/modules/programs/pay-respects.nix":

       … while evaluating the option `nixpkgs.localSystem':

       … while evaluating the option `nixpkgs.system':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: Neither nixpkgs.hostPlatform nor the legacy option nixpkgs.system has been set.
       You can set nixpkgs.hostPlatform in hardware-configuration.nix by re-running
       a recent version of nixos-generate-config.
       The option nixpkgs.system is still fully supported for NixOS 22.05 interoperability,
       but will be deprecated in the future, so we recommend to set nixpkgs.hostPlatform.
```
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
GitHub: https://github.com/NixOS/nixpkgs/pull/376453
base-commit: db22c50365535eb018385c4c0ad8b88b42eb106c
