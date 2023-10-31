From: "pjlover95" <pjlover95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Infinite recursion blocking upgrade on boot.swraid.mdadmConf setting to config value.
Date: Tue, 31 Oct 2023 21:22:23 +0000
Message-ID: <264669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264669
X-GitHub-Login: pjlover95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Infinite recursion error when attempting nixos-rebuild switch --upgrade.  Can't tell if it's an issue with warnDeprecation function related to boot.swraid.mdadmConf, or something in how environment.etc."mdadm.conf".source is set.
```
[root@hetzner:/etc/nixos]# nix-channel --list
home-manager https://github.com/nix-community/home-manager/archive/master.tar.gz
nixos https://nixos.org/channels/nixos-unstable
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. configuration.nix + hardware-configuration.nix in [this Gist](https://gist.github.com/pjlover95/9c24152394a071fe955e06f9d63144c5), along with the --show-trace output from ```nixos-rebuild switch --upgrade```
### Expected behavior
A normal rebuild to update the latest packages.  I had seen a warning before to migrate TO boot.swraid.mdadmConf (instead of the other settings before), but now the deprecation warning for something appears to cause infinite recursion.  That's blocking my upgrades completely, and I would normally just remove the setting, but this is a Hetzner box and I don't feel comfortable that the swraid configuration isn't critical to booting (I suspect it is).

### Screenshots
Details in [the gist](https://gist.github.com/pjlover95/9c24152394a071fe955e06f9d63144c5).

### Additional context
The contents of ./mdadm/mdadm.conf file, if interested, is exactly the same as the commented environment.etc."mdadm".text value (with the email changed for privacy).  I'm relatively new to NixOS, so if there's something dumb I'm doing that I can correct on my end, that would be lovely.

### Notify maintainers
@SuperSandro2000 (just guessing, please redirect liberally :) )

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[root@hetzner:/etc/nixos]# nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.3.6, NixOS, 23.11 (Tapir), 23.11pre523790.db9208ab987c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
 ```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/264669
