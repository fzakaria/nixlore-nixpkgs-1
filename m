From: "SaltyKitkat" <SaltyKitkat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS won't resume from `swapDevice` if `boot.initrd.systemd` is enabled
Date: Sat, 09 Dec 2023 01:58:55 +0000
Message-ID: <273053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273053
X-GitHub-Login: SaltyKitkat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The description of `boot.resumeDevice` says
> ... If left empty, the swap partitions are used. ...

And it's implemented [here](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/system/boot/stage-1.nix#L321).

However, when `boot.initrd.systemd` is enabled, as I know ,resume device is set [here](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/system/boot/systemd/initrd.nix#L559), which does not check the swap partitions.

Maybe we should not auto use swap partitions if `boot.resumeDevice` is empty?

### Steps To Reproduce
Steps to reproduce the behavior:
1. Set `boot.initrd.systemd` to enable and left `boot.resumeDevice` as default(`""`).
2. Set a swap device and suspend the system to disk.
3. Power up the system, and found that it's not resumed.

### Expected behavior
System should resume after the power up.

### Additional context
https://github.com/NixOS/nixpkgs/pull/168477
https://github.com/NixOS/nixpkgs/pull/4244

### Notify maintainers

@dasJ
@abbradar

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.4, NixOS, 24.05 (Uakari), 24.05.20231204.2c7f3c0`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `not found`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/273053
