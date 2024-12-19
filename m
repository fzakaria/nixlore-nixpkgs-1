From: "dustyhorizon" <dustyhorizon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3Packages.numpy
Date: Thu, 19 Dec 2024 07:05:36 +0000
Message-ID: <366441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/366441
X-GitHub-Login: dustyhorizon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

0. Start colima with rosetta
1. `docker run -it --rm --platform linux/amd64 nixos/nix:2.24.11`
2. `echo "filter-syscalls = false" >> /etc/nix/nix.conf`
3. `nix --extra-experimental-features "nix-command flakes" build --rebuild 'nixpkgs#python3Packages.numpy' -L`

## Build log

Build Log
```
log exceeds maxchar

full log at https://gist.github.com/dustyhorizon/fc5bf465e70974ae7c21bfba2a0c19c9
```
## Additional context

Running within Rosetta enabled colima on M3 Pro, specific specs:
- 2023 MBP 16", M3 Pro, 36GB
- Colima v0.8.0, vmType=vz, arch=aarch64, cpus=8, memory=24GB, rosetta=true

Interim solution is to disable affected tests and patch `/bin/true` to `${coreutils}/bin/true`

## Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.0-51-generic`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```
## Notify maintainers

@mweinelt

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/366441
