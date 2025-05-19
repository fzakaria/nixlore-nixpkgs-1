From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: btrfs mount failure on nixos 25.05 & 25.05 live cd
Date: Mon, 19 May 2025 07:29:47 +0000
Message-ID: <408631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/408631
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: I can reproduce this issue on 25.05 live cd gnome lts  and gnome with latest 6.14 kernel
I am facing a btrf mount failure on nixos 25.05 beta the system could not find the path /dev/disk/by-uuid/<uuid>
I can see `A start job is running for /dev/disk/by-uuid/<uuid>` and then it timed out.

I have multiple btrfs filesystems configured in nixos. they all use multiple physical disks and they all work fine on 24.11
```

  fileSystems."/mnt/HDDPool-data" = {
    device = "UUID=...";
    fsType = "btrfs";
    options = [ "subvol=@" "compress-force=zstd" "noatime" ];
  };

  fileSystems."/mnt/Rescue3" = {
    device = "UUID=...";
    fsType = "btrfs";
    options = [ "nofail" "subvol=@" "compress-force=zstd" "noatime" ];
  };

```
on 25.05 beta the second filesystem succeed to mount but the first one failed

I currently am unable to log into the rescue shell with my password set by `sudo passwd root` to debug this problem further

The machine running nixos is a virtual machine running on the top of Proxmox VE (pve-no-subscription) with all packages of Proxmox VE updated to the latest version

24.11 and 25.05 shared the same configurations unless for debugging this issue

![Image](https://github.com/user-attachments/assets/01940a80-8a1f-4c21-b6ad-31071bf731b8)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/408631
