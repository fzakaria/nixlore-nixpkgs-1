From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/grub: failed to get blkid info
Date: Sat, 10 May 2025 06:16:44 +0000
Message-ID: <404907.c2868467633@nixpkgs.nixlore.dev>
In-Reply-To: <404907@nixpkgs.nixlore.dev>
References: <404907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404907#issuecomment-2868467633
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like the issue is there's a nvlist hanging out in the last 512k of your disk:
> 
> `813141: libblkid: LOWPROBE: read: off=257694384128 len=114688`
> 
> Depending on how much you care about the data on your disk if something goes haywire, `dd if=/dev/zero of=/dev/disk/by-partlabel/disk-vda-root bs=1 count=$((114688-113936-36)) seek=257694384128 conv=notrunc` may work.
> 
> Here's where I got those values:
> 
> ```
> 813141: libblkid: LOWPROBE: 	read: off=257694384128 len=114688
> 813141: libblkid: LOWPROBE: left 114676 nvp_size 36
> 813141: libblkid: LOWPROBE: nvlist: size 36, namelen 7, name version
> ```

After run this, `vda2` disappeared from `/dev/disk/by-partuuid` and `/dev/disk/by-partlabel`.
