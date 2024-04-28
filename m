From: "fin444" <fin444@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GRUB commands not available in specialisations
Date: Sun, 28 Apr 2024 21:54:20 +0000
Message-ID: <307567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/307567
X-GitHub-Login: fin444
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When booted into any non-default specialisation, GRUB commands are not in the `PATH`.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Have GRUB set as your bootloader
2. Boot into a non-default specialisation
3. Try to run a GRUB command (i.e. `grub-reboot`)

### Expected behavior
Commands should be available in the `PATH`.

### Additional context
As far as I can tell, the cause is this:

GRUB is included in `environment.systemPackages` provided `boot.loader.grub.devices != [ "nodev" ]`
https://github.com/NixOS/nixpkgs/blob/58a1abdbae3217ca6b702f03d3b35125d88a2994/nixos/modules/system/boot/loader/grub/grub.nix#L756
https://github.com/NixOS/nixpkgs/blob/58a1abdbae3217ca6b702f03d3b35125d88a2994/nixos/modules/system/boot/loader/grub/grub.nix#L42-L47

Specialisations set `boot.loader.grub.devices = [ "nodev" ]` to prevent them from reinstalling the bootloader.
https://github.com/NixOS/nixpkgs/blob/58a1abdbae3217ca6b702f03d3b35125d88a2994/nixos/modules/system/activation/specialisation.nix#L67
https://github.com/NixOS/nixpkgs/blob/5a46ac99919e8b36c3152505f07968d78a834f35/nixos/modules/system/activation/no-clone.nix#L6

### Notify maintainers
@samueldr 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.28, NixOS, 24.05 (Uakari), 24.05.20240419.5c24cf2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/v4pcs3nzx54m5bmxd39win0rgl2d2hbx-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/307567
