From: "MaeIsBad" <MaeIsBad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vendor-reset packages should includ the udev rules
Date: Sun, 04 Aug 2024 15:38:14 +0000
Message-ID: <332270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332270
X-GitHub-Login: MaeIsBad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The vendor-reset packages don't include the udev modules required by upstream for the kernel module to properly function. 

### Steps To Reproduce
Steps to reproduce the behavior:
0. Use a card supported by vendor-reset
1. Add vendor-reset package to udev.packages
2. reboot

### Expected behavior
reset_method(from `/sys/bus/pci/devices/[pci address]/reset_method` is set to `device_specific`

### Additional context

https://github.com/gnif/vendor-reset/issues/46

### Notify maintainers

@mfrischknecht, you were the last person to touch this package in your PR https://github.com/NixOS/nixpkgs/pull/305306

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.10.2, NixOS, 24.11 (Vicuna), 24.11.20240731.9f918d6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.23.3`
 - nixpkgs: `/etc/nix/inputs/nixpkgs`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/332270
