From: "antifuchs" <antifuchs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: initrd-find-system-closure fails passing --symbolic to busybox ln
Date: Sun, 08 Dec 2024 22:02:16 +0000
Message-ID: <363385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363385
X-GitHub-Login: antifuchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

The system where I have `boot.initrd.systemd.enable = true;` has recently stopped booting, failing in the `initrd-find-system-closure.service` step. The journal has busybox `ln` complaining that it is passed `--symbolic`.

## Steps To Reproduce

Steps to reproduce the behavior:

1. Set `boot.initrd.systemd.enable` to true, set the system closure to bootable
2. reboot
3. See "Find NixOS Closure" fail

## Expected behavior

System should boot

## Screenshots

https://github.com/user-attachments/assets/a6e79dc1-c0d6-47b4-afb3-14f8abd4257d

## Additional context

Seems the line that fails is https://github.com/NixOS/nixpkgs/blame/109f05c89daecd824dd1d367dd3dce744d706933/nixos/modules/system/boot/systemd/initrd.nix#L554; I suspect it might be necessary to add coreutils to the PATH above...

## Metadata

(sorry, impossible to do on this unbootable system right now. I'll try and recover from a USB key)

## Notify maintainers

@r-vdp and I think @ElvishJerricco?

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/363385
