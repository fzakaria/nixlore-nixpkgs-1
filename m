From: "debainz" <debainz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: systemd or grub refuses to install in dual-boot efi partition, unable to get into NixOS after installation
Date: Fri, 06 Sep 2024 02:32:54 +0000
Message-ID: <339956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339956
X-GitHub-Login: debainz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
NixOS installs fine via the graphical installer, no noticeable issues ever appear during installation. However, upon completion of installation, no changes are made to the efi partition that is shared with Windows, causing my inability to enter NixOS upon restart.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Have a default Windows installation, with an adjusted 750mib efi partition as opposed to the typical 100mib Windows usually defaults to.
2. Install NixOS (Gnome) using a flash drive running Ventoy, with partitions as the following:
- 1gib boot (I've tried with and without)
- 30gib root
- 20gib var
- 25gib nix
- whatever is left for home
- all partitions are running ext4, and flags changed from bios-grub to boot, esr, and no_automount for efi partition. I've also attempted with and without changes to flags.
3. When the installation is completed and the restart prompt appears, check to see if changes have been made to the efi partition by mounting said efi partition and checking the files inside. No Linux or NixOS directory is ever made, it looks exactly like before installation.

### Expected behavior
I expect to see any evidence of systemd or NixOS as a directory inside the efi partition.

### Screenshots
I don't have screenshots at the moment, but will promptly acquire and post them when prompted.

### Additional context
I've had issues before installing other distros on this disk in this laptop, but I was always eventually able to figure it out. The most recent major issue was inability to install grub during Debian installation, but that was resolved by increasing the size of the efi partition using gparted.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/339956
