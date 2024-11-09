From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] postgresqlPackages: fix some builds on darwin
Date: Sat, 09 Nov 2024 11:38:44 +0000
Message-ID: <354748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354748
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We currently have the following failures on https://zh.fail/failed/all.html for `postgresqlXPackages`:
```
nixpkgs.postgresql12JitPackages.system_stats.aarch64-darwin
nixpkgs.postgresql12JitPackages.system_stats.x86_64-darwin
nixpkgs.postgresql12Packages.system_stats.aarch64-darwin
nixpkgs.postgresql12Packages.system_stats.x86_64-darwin
nixpkgs.postgresql13JitPackages.system_stats.aarch64-darwin
nixpkgs.postgresql13JitPackages.system_stats.x86_64-darwin
nixpkgs.postgresql13Packages.system_stats.aarch64-darwin
nixpkgs.postgresql13Packages.system_stats.x86_64-darwin
nixpkgs.postgresql14JitPackages.system_stats.aarch64-darwin
nixpkgs.postgresql14JitPackages.system_stats.x86_64-darwin
nixpkgs.postgresql14Packages.system_stats.aarch64-darwin
nixpkgs.postgresql14Packages.system_stats.x86_64-darwin
nixpkgs.postgresql15JitPackages.system_stats.aarch64-darwin
nixpkgs.postgresql15JitPackages.system_stats.x86_64-darwin
nixpkgs.postgresql15Packages.system_stats.aarch64-darwin
nixpkgs.postgresql15Packages.system_stats.x86_64-darwin
nixpkgs.postgresql16JitPackages.pg_auto_failover.aarch64-darwin
nixpkgs.postgresql16JitPackages.pg_auto_failover.x86_64-darwin
nixpkgs.postgresql16JitPackages.system_stats.aarch64-darwin
nixpkgs.postgresql16JitPackages.system_stats.x86_64-darwin
nixpkgs.postgresql16Packages.pg_auto_failover.aarch64-darwin
nixpkgs.postgresql16Packages.pg_auto_failover.x86_64-darwin
nixpkgs.postgresql16Packages.system_stats.aarch64-darwin
nixpkgs.postgresql16Packages.system_stats.x86_64-darwin
nixpkgs.postgresql17JitPackages.pg_cron.x86_64-darwin
nixpkgs.postgresql17JitPackages.pg_hll.x86_64-darwin
nixpkgs.postgresql17JitPackages.system_stats.aarch64-darwin
nixpkgs.postgresql17JitPackages.system_stats.x86_64-darwin
nixpkgs.postgresql17Packages.pg_cron.x86_64-darwin
nixpkgs.postgresql17Packages.pg_hll.x86_64-darwin
nixpkgs.postgresql17Packages.system_stats.aarch64-darwin
nixpkgs.postgresql17Packages.system_stats.x86_64-darwin
nixpkgs.postgresqlJitPackages.pg_auto_failover.aarch64-darwin
nixpkgs.postgresqlJitPackages.pg_auto_failover.x86_64-darwin
nixpkgs.postgresqlJitPackages.system_stats.aarch64-darwin
nixpkgs.postgresqlJitPackages.system_stats.x86_64-darwin
nixpkgs.postgresqlPackages.pg_auto_failover.aarch64-darwin
nixpkgs.postgresqlPackages.pg_auto_failover.x86_64-darwin
nixpkgs.postgresqlPackages.system_stats.aarch64-darwin
nixpkgs.postgresqlPackages.system_stats.x86_64-darwin
```
The `pg_auto_failover` failures should be fixed once #344039 [reaches master](https://nixpk.gs/pr-tracker.html?pr=344039).

The remaining failures are fixed in this PR.

ZHF: #352882

## Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] x86_64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/354748
base-commit: e79b71782a4c64e1d01d1befde483565a096f6e3
