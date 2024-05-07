From: "moontoaster" <moontoaster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Grub configuration contains incorrect paths if the /nix directory is a bind mount
Date: Tue, 07 May 2024 18:58:40 +0000
Message-ID: <309912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309912
X-GitHub-Login: moontoaster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The [install-grub.pl](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/boot/loader/grub/install-grub.pl) script has logic (inside [GrubFs](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/boot/loader/grub/install-grub.pl#L172) and [GetFs](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/boot/loader/grub/install-grub.pl#L132) functions) that resolves a path in the booted system (e.g. `/partition/file`) into a direct path on the file system + partition it's on (e.g. `($drive1)/file`). This involves going through each mountpoint (in `/proc/self/mountinfo`), checking if the path is adjacent to it, and stripping the mountpoint from the path. This logic does not take bind mounts into the account, which results in incorrect paths being generated for bind mounts.

The setup I encountered this bug on has the mounts set up like this:
- `/` is tmpfs
- an ext4 partition is mounted at `/os`
- `/os/nix` is bind mounted to `/nix`
- `/os/boot` is bind mounted to `/boot`

With this setup Grub fails to find the kernel, since the path to /nix/store is incorrectly resolved:
```
error: file /store/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx-linux-6.1.90/bzImage not found.
error: you need to load the kernel first.
```

I have also encountered this bug on a setup with the following mounts:
- an ext4 partition is mounted at `/`
- `/real-nix` is bind mounted to `/nix`

The difference between these setups is that in the second one `/boot` is not a bind mount. Setting `boot.loader.grub.copyKernels` to true will work around the issue in the second setup but not in the first one, because the path to kernels (or to the boot directory in general) is resolved through the aforementioned logic, which only fails when the path is a bind mount.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Create a virtual machine in BIOS mode and launch a NixOS install ISO
2. Replicate either one of the setups using the following commands (assuming `/dev/sda1` is an ext4 partition):
```
# Setup 1
mount -t tmpfs none /mnt
mount --mkdir /dev/sda1 /mnt
mkdir /mnt/os/{nix,boot}
mount --rbind --mkdir /mnt/os/nix /mnt/nix
mount --bind --mkdir /mnt/os/boot /mnt/boot
# optional
mkdir /mnt/os/etc
mount --bind --mkdir /mnt/os/etc /mnt/etc
```
or
```
mount /dev/sda1 /mnt
mkdir /mnt/real-nix
mount --rbind --mkdir /mnt/real-nix /mnt/nix
```
3. Do the manual installation using `nixos-generate-config --root /mnt` and `nixos-install`, modifying the config to include the Grub boot device or to set the `boot.loader.grub.copyKernels` option
4. Reboot the system

### Expected behavior
install-grub.pl realizes the path is on a bind mount and resolves it to its correct location.

### Additional context
There are multiple workarounds to this issue, such as:
- using the `boot.loader.grub.copyKernels` option (works only if the `/boot` directory is a bind mount)
- editing the boot commands in Grub
- editing the Grub configuration file directly

The `/proc/self/mountinfo` file provides the mount root (column 4 per https://www.kernel.org/doc/html/latest/filesystems/proc.html#proc-pid-mountinfo-information-about-mounts), which is the path in the filesystem to which the mount point is bound. This can be used to get the real path on the filesystem.

### Notify maintainers

@samueldr

### Metadata

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.90, NixOS, 23.11 (Tapir), 23.11.6981.27c13997bf45`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/309912
