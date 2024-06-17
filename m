From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `boot.loader.raspberrypi.firmwareConfig` got deprecated without providing alternatives
Date: Mon, 17 Jun 2024 15:23:46 +0000
Message-ID: <320557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/320557
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Commit https://github.com/NixOS/nixpkgs/commit/a6e61a1ea9c71cec5eb83b1dc800805f55594a83 deprecated several options for raspberrypi boards due to them never having worked well. 

Specifically the `boot.loader.raspberryPi.firmwareConfig` was not given any alternative apart from a vague example using `hardware.deviceTree.overlays` on the [wiki](https://wiki.nixos.org/wiki/NixOS_on_ARM/Raspberry_Pi_4#Enabling_the_SPI) with no explanation how to port preexisting `dtoverlay`/`dtparam` entries. Searching for github issues around dtoverlay/peripherals seems to indicate people have kept using the deprecated options which suggests there is an issue in documentation on how to migrate. 

This would also be very useful for people migrating non-nixos setups using `/boot/config.txt` to nixos by greatly lowering the entry barrier of porting peripheral setups. 

### Expected behavior
A description, or a reference to a chapter in the manual, in the docstring/deprecation warning explaining how to port existing code using `config.txt` entries instead of just telling users their config will break with 24.11. 

### Notify maintainers

@samueldr (as the deprecator of the options)

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[root@localhost:~]# nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-linux"`
 - host os: `Linux 6.1.63, NixOS, 24.05 (Uakari), 24.05.20240612.cc54fb4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/aa0zsahvyqnvzkicsh29jirm9hwv95pg-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/320557
