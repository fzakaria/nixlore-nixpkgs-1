From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/systemd-boot: Avoid remote mypy executions
Date: Wed, 25 Oct 2023 19:04:29 +0000
Message-ID: <263397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263397
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

In the systemd-boot NixOS module, set `preferLocalBuilds` when type-checking `systemd-boot-builder.py`, to avoid the overhead of remote builds.

This is a second go at this, #261640 wrongly used `runCommandLocal` instead, breaking a NixOS test and blocking the nixos-unstable channel.

Many thanks to @vcunat for pointing out `runCommandLocal` also sets `allowSubstitutes = false;`


## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
- [x] Tested, as applicable:
  - NixOS test `installer.simpleUefiSystemdBoot`
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/263397
base-commit: f81fb75083b97cc40c455c4a4d61d3acefdf4882
