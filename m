From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: linux_lqx
Date: Sat, 14 Dec 2024 08:42:57 +0000
Message-ID: <365136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365136
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. build pkgs.linux_lqx (`nix-build -A pkgs.linux_lqx`)
2. build fails with `error: unused option: SCHED_CLASS_EXT`

## Build log

Build Log
Full file: https://gist.github.com/GGG-KILLER/88499c435b1d6ff298ba8a78d09f5a4d
```
[...]
warning: unused option: NUMA_BALANCING
warning: unused option: POWER_RESET_GPIO
warning: unused option: POWER_RESET_GPIO_RESTART
warning: unused option: PSI
warning: unused option: RCU_BOOST_DELAY
warning: unused option: SCHED_AUTOGROUP
error: unused option: SCHED_CLASS_EXT
warning: unused option: SCHED_CORE
warning: unused option: UCLAMP_TASK_GROUP
```
## Additional context

This was initially reported on https://github.com/NixOS/nixpkgs/pull/362258#issuecomment-2522017660
The change got backported to 24.11 on #362587, and the issue also happens on the `release-24.11` branch.
I'm unsure whether this was caused by that PR or if (most likely) it happened on the initial 6.11 -> 6.12 upgrade but wasn't noticed.

I was unable to solve the issue by unsetting the option:
```nix
  boot.kernelPackages = pkgs.linuxPackagesFor (pkgs.linux_lqx.override {
    structuredExtraConfig = {
      SCHED_CLASS_EXT = lib.mkForce lib.kernel.unset;
    };
  });
```
## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.5-lqx1, NixOS, 25.05 (Vicuna), 25.05.20241211.5d67ea6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.25.2`
 - nixpkgs: `/nix/store/sh0v21n9zc03b94qjj4jkkg5mbsjkpzr-source`

## Notify maintainers

@thiagokokada @jerrysm64

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/365136
