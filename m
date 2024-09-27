From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: linux-rpi-6.6.31-stable_20240529-modules-shrunk
Date: Fri, 27 Sep 2024 22:51:08 +0000
Message-ID: <344963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344963
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. rebuild a clean raspberry 4 NixOS system with `boot.kernelPackages = pkgs.linuxKernel.packages.linux_rpi4`

### Build log
```
modprobe: FATAL: Module tpm-crb not found in directory /nix/store/p5g5xd8dq4mfg0ack06r02vdq33l6abc-linux-rpi-6.6.31-stable_20240529-modules/lib/modules/6.6.31
```
Full log: https://gist.github.com/gepbird/fc5f706e3a482c10ed4fb33ab9c936ab

### Additional context

Bisected: a0165bd5afa5f7c2c045fcc6988810cc85e1d8f1 is the first bad commit.
https://github.com/NixOS/nixpkgs/pull/343307

### Notify maintainers

@ElvishJerricco @Kranzes

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-linux"`
 - host os: `Linux 6.6.31, NixOS, 24.11 (Vicuna), 24.11.20240919.c04d565`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"nixos-23.11.1115.5de0b32be6e8"`
 - nixpkgs: `/nix/store/hiasfhl8f5yy88hcfbr3s8s4bm63wsjw-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/344963
