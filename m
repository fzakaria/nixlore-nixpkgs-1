From: "grische" <grische@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: mongodb5 fails building on aarch64 with static_assert(sizeof(decltype(_together)) <= stdx::hardware_constructive_interference_size
Date: Sun, 14 Jul 2024 10:59:04 +0000
Message-ID: <327078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327078
X-GitHub-Login: grische
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build mongodb for NixOS 24.05

### Build log
```
src/mongo/util/with_alignment.h:64:90: note: its value can vary between compiler versions or with different ‘-mtune’ or ‘-mcpu’ flags
src/mongo/util/with_alignment.h:64:90: note: if this use is part of a public ABI, change it to instead use a constant variable you define
src/mongo/util/with_alignment.h:64:90: note: the default value for the current CPU tuning is 256 bytes
src/mongo/util/with_alignment.h:64:90: note: you can stabilize this value with ‘--param hardware_destructive_interference_size=256’, or disable this warning with ‘-Wno-interference-size’
src/mongo/db/stats/counters.h:224:47: error: static assertion failed: cache line spill
  224 |     static_assert(sizeof(decltype(_together)) <= stdx::hardware_constructive_interference_size,
      |                   ~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
src/mongo/db/stats/counters.h:224:47: note: the comparison reduces to ‘(256 <= 64)’
```
Longer excerpt:
https://gist.github.com/grische/d39a296ba1ae1adc0454e89c99818edb

### Additional context

There were no build issues with MongoDB 4.4.25 on the same system.

The system is using an Amlogic S905X3 that is [according to Wikipedia](https://en.wikipedia.org/wiki/Amlogic#Comparison_table) an ARMv8.2-A, hence fulfills the [minimum requirements for MongoDB 5.0](https://www.mongodb.com/docs/manual/release-notes/5.0/#minimum-microarchitecture).

Is this potentially related to [this Arch Mongodb 4.4 patch](https://aur.archlinux.org/cgit/aur.git/tree/mongodb-4.4.15-adjust-cache-alignment-assumptions.patch.arm64?h=mongodb44)?

### Notify maintainers

@bluescreen303 @offlinehacker

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-linux"`
 - host os: `Linux 6.1.92, NixOS, 23.11 (Tapir), 23.11.7776.28f8f3531ebd`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.4`
 - channels(root): `"nixos-24.05, nixos-23.05-23.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
```
[root@system:~]# cat /sys/firmware/devicetree/base/model
Banana Pi BPI-M5
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/327078
