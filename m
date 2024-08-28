From: "Astralchroma" <Astralchroma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Mirrored Boot option for systemd-boot
Date: Wed, 28 Aug 2024 20:38:39 +0000
Message-ID: <338017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338017
X-GitHub-Login: Astralchroma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For a system where redundancy is a goal, it may be preferable to have multiple EFI System Partitions across multiple drives, so that if one drive fails, there is still a usable EFI System Partition.

While this can be accomplished using `mdadm` using an older metadata version, it is somewhat of a hack and shouldn't be used as a go-to solution.

NixOS does provide the capacity to mirror /boot when using GRUB (see `boot.loader.grub.mirroredBoots`), however the option is not available for `systemd-boot`, which I would prefer to use.

This shouldn't be too difficult to implement given that `systemd-boot`'s `bootctl` supports installing to alternate directories using the `--esp-path` option.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/338017
