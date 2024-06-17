From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Bcachefs boot decryption wont work with initrd.systemd enabled
Date: Mon, 17 Jun 2024 13:53:43 +0000
Message-ID: <320540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/320540
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

If `initrd.systemd.enable = true` the boot process doesn't ask for a decryption password anymore. It does work with the scripted initrd implementation without further configuration

### Steps To Reproduce
Steps to reproduce the behavior:
1. NixOS installation with Bcachefs encrypted rootfs
2. Set `boot.initrd.systemd.enable = true`
3. Reboot

### Expected behavior
Should ask for a decryption password to continue booting

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
- system: `"x86_64-linux"`
 - host os: `Linux 6.8.9, NixOS, 24.05 (Uakari), 24.05.20240531.805a384`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos-23.11, nixos-hardware, nixos-unstable"`
 - nixpkgs: `/nix/store/i1aw9jjgxcvyd642s12kw3iasmarwd42-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/320540
