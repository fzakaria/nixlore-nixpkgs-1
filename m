From: "jezcope" <jezcope@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Direct firmware load for mediatek/BT_RAM_CODE_MT7961_1a_2_hdr.bin failed with error -2
Date: Mon, 27 May 2024 14:38:09 +0000
Message-ID: <315103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315103
X-GitHub-Login: jezcope
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
As of Linux kernel 6.9.1 (as currently assigned to `linux_latest`), the kernel tries to load a 

### Steps To Reproduce
Steps to reproduce the behavior:
1. Have a USB BT controller with mediatek MT7961
2. Update to Linux kernel 9.6.1 (e.g. with `{ boot.kernelPackages = pkgs.linuxPackages_latest; }`
3. Bluetooth does not work (no controller found) and journal shows:

```
May 27 14:59:40 gwydion kernel: bluetooth hci0: Direct firmware load for mediatek/BT_RAM_CODE_MT7961_1a_2_hdr.bin failed with error -2
May 27 14:59:40 gwydion kernel: Bluetooth: hci0: Failed to load firmware file (-2)
May 27 14:59:40 gwydion kernel: Bluetooth: hci0: Failed to set up firmware (-2)
May 27 14:59:40 gwydion kernel: Bluetooth: hci0: HCI Enhanced Setup Synchronous Connection command is advertised, but not supported.
```

### Expected behavior
Firmware loads and bluetooth functions correctly.

### Additional context
Problem is known upstream, reported in [218757 on Kernel.org Bugzilla](https://bugzilla.kernel.org/show_bug.cgi?id=218757) which gives a few workarounds. The cause is that the updated firmware is not yet available in `linux-firmware`. I have currently worked around it by reverting to a 6.8-series kernel, but symlinking the current firmware to the new name or manually downloading the updated firmware both seem to work.

### Notify maintainers

@TredwellGit @Ma27 @NeQuissimus @alyssais @thoughtpolice 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.10, NixOS, 24.11 (Vicuña), 24.11.20240524.bfb7a88`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.90.0-beta.1-lixpre20240506-b6799ab`
 - channels(jez): `""`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/store/z71lmgd0ydfnax1b13zbrls5idf1y7ak-source`
```

_NB. this is while booting the working system (kernel 6.8.10)_

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/315103
