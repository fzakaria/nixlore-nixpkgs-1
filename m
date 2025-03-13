From: "simaotwx" <simaotwx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: systemd-repart: documentation is incorrect about upstream options
Date: Thu, 13 Mar 2025 10:31:44 +0000
Message-ID: <389478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389478
X-GitHub-Login: simaotwx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The description for `systemd.repart.partitions` states:
https://github.com/NixOS/nixpkgs/blob/ef00cc48803d9f718f44bde8fe6c1b07cf1a8fe9/nixos/modules/system/boot/systemd/repart.nix#L110-L113

The "MountPoint" option accepts multiple values by repeating the same key as described in the [upstream documentation](https://www.freedesktop.org/software/systemd/man/latest/repart.d.html):

> MountPoint=
> 
>     Specifies where and how the partition should be mounted. Takes at least one and at most two fields separated with a colon (":"). The first field specifies where the partition should be mounted. The second field specifies extra mount options to append to the default mount options. These fields correspond to the second and fourth column of the [fstab(5)](https://man7.org/linux/man-pages/man5/fstab.5.html) format. This setting may be specified multiple times to mount the partition multiple times. This can be used to add mounts for different [btrfs(8)](https://btrfs.readthedocs.io/en/latest/btrfs.html) subvolumes located on the same btrfs partition.
> 
>     Note that this setting is only taken into account when --generate-fstab= is specified on the systemd-repart command line.
> 
>     Added in version 256.

This directly contradicts the allowed types:
https://github.com/NixOS/nixpkgs/blob/ef00cc48803d9f718f44bde8fe6c1b07cf1a8fe9/nixos/modules/system/boot/systemd/repart.nix#L89-L97

Causing following error message if I attempt to use a list to specify multiple mount points (`MountPoint = [ "..." "..." ]`):

```
error: A definition for option `systemd.repart.partitions.var.MountPoint' is not of type `string or signed integer or boolean'. Definition values:
```

If I instead specify the same setting multiple times, as suggested by the upstream documentation, it also fails:

```
error: attribute 'MountPoint' already defined at /nix/store/cga5nslfy59sz0wzvc11rrl9frr5a2zb-source/x86_64/partitions.nix:83:11
```

The file has the same syntax as a regular unit file. For unit files, it [appears to already be possible](https://discourse.nixos.org/t/specifying-a-key-multiple-times-for-systemd-serviceconfig/18793/2) to use a list to specify the same setting multiple times.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/389478
