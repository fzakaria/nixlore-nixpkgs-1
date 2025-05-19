From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: btrfs mount failure on nixos 25.05 & 25.05 live cd
Date: Mon, 19 May 2025 12:46:07 +0000
Message-ID: <408631.c2890882179@nixpkgs.nixlore.dev>
In-Reply-To: <408631@nixpkgs.nixlore.dev>
References: <408631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/408631#issuecomment-2890882179
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added "nofail" flag and disabled services depending on this volume.

nix 25.05 beta

```
$ btrfs fi show
...
warning, device 2 is missing
warning, device 1 is missing
ERROR: cannot read chunk root

Label: 'HDDPool-data'  uuid: ...
        Total devices 3 FS bytes used 9.72TiB
        devid    3 size 10.91TiB used 6.64TiB path /dev/sdd
        *** Some devices missing
```

```
$ sudo dmesg|grep BTRFS
[   12.090369] BTRFS: device label HDDPool-data devid 3 transid 1372764 /dev/sde (8:64) scanned by btrfs (208)
[   12.090565] BTRFS: device label Rescue3 devid 1 transid 229796 /dev/sdb (8:16) scanned by btrfs (208)
[   12.090765] BTRFS: device label Rescue3 devid 2 transid 229796 /dev/sdf (8:80) scanned by btrfs (208)
```
devid 1 2 missing in dmesg

nixos24.11

```

Label: 'HDDPool-data'  uuid: ...
	Total devices 3 FS bytes used 9.72TiB
	devid    1 size 9.09TiB used 6.48TiB path /dev/sdc
	devid    2 size 9.09TiB used 6.48TiB path /dev/sdf
	devid    3 size 10.91TiB used 6.64TiB path /dev/sdd
```

```

user@nixnas ~> sudo dmesg|grep BTRFS
[   12.841557] BTRFS: device label HDDPool-data devid 2 transid 1372764 /dev/sdc (8:32) scanned by btrfs (210)
[   12.841735] BTRFS: device label HDDPool-data devid 3 transid 1372764 /dev/sde (8:64) scanned by btrfs (210)
[   12.841897] BTRFS: device label HDDPool-data devid 1 transid 1372764 /dev/sdd (8:48) scanned by btrfs (210)
[   12.842054] BTRFS: device label Rescue3 devid 1 transid 229796 /dev/sdb (8:16) scanned by btrfs (210)
[   12.842261] BTRFS: device label Rescue3 devid 2 transid 229796 /dev/sdf (8:80) scanned by btrfs (210)
```
