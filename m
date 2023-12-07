From: "yl3dy" <yl3dy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS fails to mount partitions with "label=partitionlabel" because it is wrongly using by-label instead of by-partlabel
Date: Thu, 07 Dec 2023 09:06:02 +0000
Message-ID: <271731.c1844956113@nixpkgs.nixlore.dev>
In-Reply-To: <271731@nixpkgs.nixlore.dev>
References: <271731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271731#issuecomment-1844956113
X-GitHub-Login: yl3dy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 1. `.label` is too ambiguous to someone glancing over it
>        For me it was lucky because it was just my swap partition, but I imagine someone in the future will also assume `.label` refers to `by-partlabel` (which I feel is not a gigantic leap to make), footgun themselves and lose access to their root partition. Then they'll either need to be comfortable in SystemD's emergency shell, or have a LiveUSB at the ready.

True, these names can be confusing. However, in NixOS it's not that much of a problem: you can just select the previous generation in the bootloader (just with arrow keys in systemd-boot, a separate menu in GRUB IIRC) and boot to the last good configuration. Also, in the case of swap, you can do a `nixos-rebuild switch` which would just show an error without crashing the system if your labels are wrong.

> 2\. `.partlabel` doesn't exist yet
>         Like mentioned by @eclairevoyant, this needs to be written. I might check out how `.label` works and take it from there

It doesn't seem like a very popular feature, but don't hesitate to try to implement it. You'll get acquianted with Nixpkgs module system in the process! But IMO it should be a separate option: it won't do good to guess too much here.

> 3\. `encrypted.label` also uses `.label`
>         This is much less of an issue / priority as here the label refers to `/dev/mapper/<label>` and as I understand (wrongly?) that's the only way to really use a label with an encrypted device, but I feel it should be included for posterity as we're already talking about `.label` being aspecific

Well, _this_ `label` is really confusing, because it doesn't have anything in common with filesystem labels :smile: It's connected with how device-mapper works. It's the transparent block layer between a physical device (or devices) and some useful representation as a block device inside of `/dev/mapper/` with arbitrary name ("mapped name"), and that device can be mounted as a filesystem. Two common applications are LVM (Logical Volume Manager, can be used to merge several physical drives into a single physical partition, `/dev/mapper/<volume-group-name>-<volume-name>` is a block device of a specific volume) and dm-crypt (usually used with LUKS, the block device in `/dev/mapper` is the unencrypted partition). So in case of LUKS, the manual procedure of mounting might look like this: unlock the encrypted partition with `cryptsetup luksOpen /dev/sda1 nix_rocks` and mount it with `mount /dev/mapper/nix_rocks /mnt/data`. Note that the mapped name (in this case `nix_rocks`) can be replaced with anything you like, and _that's_ the label in `swapDevices.*.encrypted.label` and `fileSystems.<name>.encrypted.label`.

However, do note that in the case of LUKS-encrypted root, you'd like to do it a bit differently. First, specify it to be unlocked in initrd via `boot.initrd.luks.devices."nvme0n1p6_crypt".device = "/dev/disk/by-uuid/<uuid>";` (or using labels). Then you can mount it using its mapped name (`nvme0n1p6` here) via `fileSystems."/" = { device = "/dev/mapper/nvme0n1p6_crypt"; ... };` (you can use the unencrypted filesystem's UUID here too, that's what `nixos-generate-config` does). This way you'd have all necessary pieces ready at appropriate times during boot.
