From: "sincorchetes" <sincorchetes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: linux-firmware - rt8129 - error -ENODEV: unknown chip XID 688, contact r8169 maintainers (see MAINTAINERS file)
Date: Wed, 23 Oct 2024 09:48:32 +0000
Message-ID: <350679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350679
X-GitHub-Login: sincorchetes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The module is loaded, but It is not supported.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Boot the system
2. You don't have Network Interface Controller

### Expected behavior
Should work...

### Notify maintainers

@jmbaur 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
nix-shell -p nix-info --run "nix-info -m"
install: cannot remove '/tmp/env-vars': Operation not permitted
 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.4, NixOS, 24.05 (Uakari), 24.05.5860.89172919243d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - channels(root): `"nixos-24.05, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

#### PCI Output
```console
06:00.0 Ethernet controller [0200]: Realtek Semiconductor Co., Ltd. RTL8125 2.5GbE Controller [10ec:8125] (rev 0c)
	DeviceName: Realtek RTL8125D LAN
	Subsystem: ASUSTeK Computer Inc. Device [1043:88e1]
	Kernel modules: r8169
```

The kernel + linux-firmware + Nvidia drivers are installed from nixos-unstable. The rest of the entire system is in 24.05.

---

Add a :+1

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/350679
