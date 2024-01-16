From: "p-alik" <p-alik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ivsc-firmware: file not found vsc/soc_a1_prod/ivsc_fw_a1_prod.bin
Date: Tue, 16 Jan 2024 18:47:24 +0000
Message-ID: <281373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281373
X-GitHub-Login: p-alik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Observed the problem after enabling Intel IPU6 webcam-support #225743
``` 
[:~]$ dmesg | grep vsc
..
[   12.898799] intel vsc not ready
[   12.909779] mei_vsc spi-INTC1094:00: Direct firmware load for vsc/soc_a1_prod/ivsc_fw_a1_prod.bin failed with error -2
[   12.909784] mei_vsc spi-INTC1094:00: file not found vsc/soc_a1_prod/ivsc_fw_a1_prod.bin
```

The issue was resolved as mentioned in the discourse's thread [Missing ivsc-firmware on Dell XPS 13 Plus 9320](https://discourse.nixos.org/t/missing-ivsc-firmware-on-dell-xps-13-plus-9320/36724/2?u=palik) almost by `cp firmware/ivsc_fw.bin $out/lib/firmware/vsc/soc_a1_prod/ivsc_fw_a1_prod.bin`

Looks like that's the only difference to [os-specific/linux/firmware/ivsc-firmware/default.nix](https://github.com/NixOS/nixpkgs/blob/b263ab4b464169289c25f5ed417aea66ed24189f/pkgs/os-specific/linux/firmware/ivsc-firmware/default.nix#L23).

### Notify maintainers

@hexa due to [ivsc-firmware/default.nix](https://github.com/NixOS/nixpkgs/blob/b263ab4b464169289c25f5ed417aea66ed24189f/pkgs/os-specific/linux/firmware/ivsc-firmware/default.nix#L37)

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.68, NixOS, 23.11 (Tapir), 23.11.2004.1e2e384c5b7c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/281373
