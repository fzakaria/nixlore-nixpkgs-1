From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/tests/ec2-nixops: fix build
Date: Thu, 29 Aug 2024 09:54:23 +0000
Message-ID: <338147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338147
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

- change image format to qcow2
- add 10 minute meta.timeout
- add 2 minute timeout to ssh check

Image format change is needed to fix build, after #226214 it seem to only accept qcow2 here:
https://www.github.com/NixOS/nixpkgs/blob/4dfe798decc582285d0d4e3ec426db524ca1b10f/nixos/tests/common/ec2.nix#L40-L41

Timeout for ssh may not be necessary, but I had one off run that was somehow stuck there.
This should fail early and skip ~8 minutes of just waiting for it if happens again (full test run only lasts 1 minute on average).

Fixes build of `nixosTests.ec2-nixops` (last successful run was `2021-01-22`):
https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.ec2-nixops.x86_64-linux
https://hydra.nixos.org/build/270756187

Error log:
```text
qemu-img: /build/tmp/vm-state-machine/machine.qcow2: Image is not in qcow2 format
Could not open backing image.
...
subprocess.CalledProcessError: Command '['qemu-img', 'create', '-f', 'qcow2', '-F', 'qcow2', '-o', 'backing_file=/nix/store/6icvvcj844r8c70fy4lwnbm9ccw419a4-nixos-amazon-image-24.11pre-git-x86_64-linux/nixos-amazon-image-24.11pre-git-x86_64-linux.vhd', '/build/tmp/vm-state-machine/machine.qcow2']' returned non-zero exit status 1.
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
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/338147
base-commit: dd6c0ee128ae96cbb32855741ec85576a1368c1c
