From: "keirlawson" <keirlawson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nvidia UVM not being loaded
Date: Sat, 03 Feb 2024 10:06:49 +0000
Message-ID: <286028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/286028
X-GitHub-Login: keirlawson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Even though it is specified as a softdep in `/etc/modprobe.d/nixos.conf` nvidia-uvm is not loaded

### Steps To Reproduce
Steps to reproduce the behavior:
1. boot system with nvidia driver enabled

### Expected behavior
nvidia-uvm is loaded

### Additional context
```console
❯ cat /etc/modprobe.d/nixos.conf
blacklist usblp
blacklist nouveau
blacklist nvidiafb



softdep nvidia post: nvidia-uvm

```

This is the same bug as https://github.com/NixOS/nixpkgs/issues/272413 which was closed

### Metadata

```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.74, NixOS, 23.11 (Tapir), 23.11.3496.a77ab169a83a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/286028
