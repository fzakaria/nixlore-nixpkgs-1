From: "gauravjuvekar" <gauravjuvekar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Regression lvm2: 2.03.23 -> 2.03.25 #312314
Date: Sun, 06 Oct 2024 19:58:38 +0000
Message-ID: <346935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346935
X-GitHub-Login: gauravjuvekar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
After https://github.com/NixOS/nixpkgs/commit/8e06d10fb6909d12684be5cac7007b264e6ca671 , my systems with LVM2 on crypt on LVM2 on LVM2 no longer boot.

init times out waiting for disks to be online without ever reaching systemd-cryptsetup unlock prompt.

### Steps To Reproduce
Have a system with LVM2 on crypt on LVM2 on LVM2. The nested lvm2 will require `scan_lvs = 1` in initrd.
Example https://github.com/gauravjuvekar/nixos_common/blob/670b4c39255194a737beb670b481bd084b19e1eb/common/base_boot.nix#L27

Systemd waits for the crypt physical partition to be up and times out after 90s during boot at nixos-unstable https://github.com/NixOS/nixpkgs/commit/e2f08f4d8b3ecb5cf5c9fd9cb2d53bb3c71807da

Reverting https://github.com/NixOS/nixpkgs/commit/8e06d10fb6909d12684be5cac7007b264e6ca671 fixes this showing the unlock prompt during boot.

https://github.com/gauravjuvekar/nixpkgs/commit/de8a1174e38f4c9d7a7e4fcc095933bcab7bec1c works correctly.

### Notify maintainers
@ajs124
@raskin
@helsinki-systems
@alyssais
@7c6f434c

### Metadata
```console
[gaurav@dt:/nix/var/nix/profiles]$ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.02 MiB download, 0.06 MiB unpacked):
  /nix/store/91d27rjqlhkzx7mhzxrir1jcr40nyc7p-stdenv-linux
copying path '/nix/store/91d27rjqlhkzx7mhzxrir1jcr40nyc7p-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.2, NixOS, 24.11 (Vicuna), 24.11.20241006.de8a117`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.8`
 - nixpkgs: `/nix/store/nn8y7pkarzhb5zkzx1cy0src0d1rr2d6-source`

```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/346935
