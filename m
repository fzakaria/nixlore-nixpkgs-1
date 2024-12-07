From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/filesystems: mounting file system by label when that label contains spaces fails
Date: Sat, 07 Dec 2024 15:55:13 +0000
Message-ID: <362542.c2525221905@nixpkgs.nixlore.dev>
In-Reply-To: <362542@nixpkgs.nixlore.dev>
References: <362542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/362542#issuecomment-2525221905
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mount -a doesn't print anything either, except for the error that the mountpoint doesn't exist.

```
root@spike /etc/nixos/flake (git)-[master] # mount -a -v
/                        : ignored
mount: /Foo Bar: mount point does not exist.
       dmesg(1) may have more information after failed mount system call.
/Volumes                 : already mounted
/boot                    : already mounted
/Volumes/Nextcloud       : already mounted
/Volumes/vol1            : already mounted
/Volumes/maven           : already mounted
root@spike /etc/nixos/flake (git)-[master] # mkdir /Foo' Bar'
root@spike /etc/nixos/flake (git)-[master] # mount -a -v
/                        : ignored
/Volumes                 : already mounted
/boot                    : already mounted
/Volumes/Nextcloud       : already mounted
/Volumes/vol1            : already mounted
/Volumes/maven           : already mounted
```

I figured it out though! Setting device = "LABEL=Foo Bar" (resulting in LABEL=Foo\040Bar in fstab) instead of label = "Foo Bar" works (I assume because in /dev/disk/by-label, the space is escaped in a different way, with \x20).

IMO This is what the label option should do in the first place and let mount, systemd and whatever else parses fstab resolve it to the correct device path.

Still, doing this causes an error during rebuild:

```
restarting sysinit-reactivation.target
Error: Failed to get unit Foo\x5c040Bar.mount

Caused by:
    Unit Foo\x5c040Bar.mount not loaded.
warning: error(s) occurred while switching to the new configuration
```

(the unit file is called "Foo\x20Bar.mount" as per systemctl)

This has the effect that the partition isn't automatically mounted or unmounted during rebuild.
