From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS with systemd-boot results in "security hole" warnings
Date: Sun, 07 Jan 2024 12:48:38 +0000
Message-ID: <279362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279362
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Since NixOS 23.11, using `boot.loader.systemd-boot.enable = true;` results in these warnings at bootloader install time:
```
⚠️ Mount point '/boot' which backs the random seed file is world accessible, which is a security hole! ⚠️
⚠️ Random seed file '/boot/loader/.#bootctlrandom-seedc878009c19a876dc' is world accessible, which is a security hole! ⚠️
```
(Minimal repro: `sudo bootctl --esp-path=/mnt/boot install`)

This happens when following the official NixOS installation manual (https://nixos.org/manual/nixos/stable/#sec-installation-manual-partitioning), which in particular says that for UEFI systems the ESP is to be created with `mkfs.fat -F 32 -n boot /dev/sda3` and mounted with `mount /dev/disk/by-label/boot /mnt/boot`. Doing that makes files under `/mnt/boot` world readable, which apparently is a security hole.

I fixed the install time warning by mounting the ESP with `sudo mount -o umask=007 /dev/sda3 /mnt/boot`, but since `nixos-generate-config` doesn't pick up on mount options (at least not the `umask=` one), the installed OS still has the security hole and the warnings will be shown the next time the bootloader gets updated.

Manually adding the required `umask=` mount option in hardware-configuration.nix should permanently fix it.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Boot NixOS live medium in UEFI mode.
2. Follow installation manual: https://nixos.org/manual/nixos/stable/#sec-installation-manual-partitioning.
3. Set `boot.loader.systemd-boot.enable = true;` in configuration.nix.
4. Run `nixos-install ...` and see the mentioned warning.

### Expected behavior
* Installation instructions don't result in a system with security holes.
* `nixos-generate-config` should probably pick up on umask= mount options, so that when the installation instructions get fixed the fix is also propagated to the installed OS.

### Notify maintainers

### Metadata
NixOS 23.11 (32f63574c85fbc80e4ba1fbb932cde9619bad25e).

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/279362
