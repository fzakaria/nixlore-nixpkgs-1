From: "therainisme" <therainisme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/1]_systemd:_fix_typo_in_boot.kernelParams_(hierachy_?= =?utf-8?q?=E2=86=92_hierarchy)?=
Date: Fri, 07 Feb 2025 04:19:04 +0000
Message-ID: <379987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379987
X-GitHub-Login: therainisme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


I have a project that, due to legacy requirements, needs to use cgroup v1. Following the instructions in nixpkgs, I updated my configuration.nix, but it didn’t work.
```
To forcibly reenable cgroup v1 support, you can set boot.kernelParams = [ "systemd.unified_cgroup_hierachy=0" "SYSTEMD_CGROUP_ENABLE_LEGACY_FORCE=1" ].
```
This issue troubled me for a long time and wasted a lot of my time debugging. Eventually, I realized the problem was caused by a typo in the instructions, which was very misleading: "hierachy" should be corrected to "hierarchy".

While cgroup v1 might be removed entirely in the future, I believe it is necessary to fix this typo to prevent others from facing the same confusion.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/379987
base-commit: 001a9c92e1a926dca7cadb304ec109eb1c061515
