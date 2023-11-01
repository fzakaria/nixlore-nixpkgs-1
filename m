From: "pks-t" <pks-t@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/restic: fix static paths when not using dynamic parts
Date: Wed, 01 Nov 2023 17:34:43 +0000
Message-ID: <264849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264849
X-GitHub-Login: pks-t
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

When all of the following conditions are true:

    - `backup.initialize` is not true, so the backup repository shall
      not be initialized.

    - `backup.dynamicFilesFrom` is unset, so that we only back up static
      paths.

    - `backup.backupPrepareCommand` is unset, so that there is no
      preparatory logic.

Then we won't use a pre-start command in the generated Restic service
unit at all. This results in a bug though in case the backup is only
configured to use static paths, because the pre-start command is also
used to write the static paths into a temporary file that Restic will
then use via `--files-from=/run/restic-backups-name/includes`. The
result is that the service will fail:

```
systemd[1]: Starting restic-backups-name.service...
restic[1181]: open /run/restic-backups-name/includes: no such file or directory
systemd[1]: restic-backups-name.service: Main process exited, code=exited, status=1/FAILURE
systemd[1]: restic-backups-name.service: Failed with result 'exit-code'.
systemd[1]: Failed to start restic-backups-name.service.
```

Fix this bug by using the static paths file written to the Nix store
directly in case we're not using dynamic paths. Add a test to verify
that this works.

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
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/264849
base-commit: ec2e217c52bf8461d090d3887791da0506814e97
