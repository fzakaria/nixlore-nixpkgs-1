From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Minimise/remove `environment.defaultPackages`
Date: Wed, 25 Oct 2023 07:13:56 +0000
Message-ID: <263289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263289
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

~I can understand that [`environment.defaultPackages`](https://search.nixos.org/options?channel=23.05&show=environment.defaultPackages&from=0&size=50&sort=relevance&type=packages&query=defaultPackages) includes a text editor to make sure there is always at least one~ ([no longer the case in 23.11](https://github.com/l0b0/nixpkgs/blob/6edf239bcaadb0e4eec184753ad0ee706d771514/nixos/doc/manual/release-notes/rl-2311.section.md#L259-L259))

Why does `environment.defaultPackages` include `perl`, `rsync`, and `strace`? I've used all of them at some point, but they don't seem important enough to be installed on every single NixOS system.

And if they are all removed, should the `environment.defaultPackages` option itself be removed? The only place it's currently used outside of tests is in the [installer](https://github.com/l0b0/nixpkgs/blob/main/nixos/modules/installer/cd-dvd/installation-cd-graphical-base.nix#L51-L51), which could presumably use `systemPackages` instead.

For the record, `environment.defaultPackages = lib.mkForce [];` should not be necessary as a workaround.

### Steps to reproduce

1. Install NixOS :grin: 

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.59, NixOS, 23.05 (Stoat), 23.05.4448.5550a85a087c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.6`
 - channels(root): `"nixos-23.05, nixos-hardware"`
 - channels(username): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/263289
