From: "Jonas-Sander" <Jonas-Sander@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] nixos/paperless: expose manage package
Date: Fri, 09 May 2025 15:00:17 +0000
Message-ID: <405610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405610
X-GitHub-Login: Jonas-Sander
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add the package output `manage` for `services.paperless` so that it can be used in scripts where the system path is not available.

Use-case: I'm running a backup script that does not have the system path available. I wanted to somehow access the `paperless-manage` cli but had to rely on this workaround:
```nix
{
  lib,
  config,
  pkgs,
  inputs,
  ...
}:

with lib;

let
  cfg = config.services.restic-backup-paperless;

  getPaperlessManagePackage = lib.findFirst (
    p:
    (
      p ? name && builtins.isString p.name && builtins.match "paperless-manage(-[0-9.]+)?$" p.name != null
    )
  ) null config.environment.systemPackages;

in
{
  options.services.restic-backup-paperless = {
    enable = mkEnableOption "Enable Restic backup service for Actual Budget";
  };

  config = mkIf cfg.enable {
    services.restic-hetzner.backups = {
      paperless = {
        enable = true;
        repoPath = "paperless";

        prepare = {
          enable = true;
          user = "root";
          group = "root";
          script = ''
            set -e
            echo "Running paperless-manage document_exporter for job 'paperless' in $(pwd)..."

            paperless-manage document_exporter  --compare-checksums --delete ../export

            echo "Prepare/document_exporter script finished for job 'paperless'."
          '';
          path = [
            getPaperlessManagePackage
            pkgs.bash
          ];
        };

        backup = {
          sourcePath = ".";
          schedule = {
            onCalendar = "*-*-* 03:15:00";
          };
        };
      };
    };
  };
}
```
with this change this should be able to remove `getPaperlessManagePackage` and just use:
```nix
          path = [
            config.services.paperless.manage
            pkgs.bash
          ];
```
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
GitHub: https://github.com/NixOS/nixpkgs/pull/405610
base-commit: 93bf311f43952c22f93cc76b68fc5076c143997e
