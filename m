From: "norpol" <norpol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Plymouth suddenly omits key-presses on password entry
Date: Sun, 14 Jan 2024 11:20:41 +0000
Message-ID: <280910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280910
X-GitHub-Login: norpol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
For a few days, when booting my amd computer with plymouth enabled I can't enter my passphrase anymore.
Pushing keys multiple times eventually end up in one key-press being accepted. Booting with `nosplash` instead of `splash` suddenly has no more issues with keyboard entries.

### Steps To Reproduce
Steps to reproduce the behavior:

NixOS Unstable

1. Setting to `initrd.systemd.enable = true;` and `plymouth.enable = true;`
```nix
  boot = {
	  consoleLogLevel = 0;
	  initrd.compressor = "zstd";
          initrd.systemd = {
            enable = true;
            network.enable = true;
          };
          loader.systemd-boot = { 
            enable = true;
            configurationLimit = 32;
          };
	  initrd.verbose = false;
	  kernelParams = [ "udev.log_level=3" ];
	  plymouth.enable = true;
	  plymouth.theme = "solar";
  };
```
2. Rebooting with a LUKS/ZFS Passphrase
3. Key-presses are omitted

### Expected behavior
Every key I hit will be used.

@cillianderoiste @dasj19 @lilyinstarlight ?@K900?

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.10, NixOS, 24.05 (Uakari), 24.05pre567746.317484b1ead8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(pl): `"nixos"`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/280910
