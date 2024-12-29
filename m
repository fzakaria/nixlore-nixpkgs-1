From: "Rishik-Y" <Rishik-Y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Showing "No space left on device" even though clearly having enough space
Date: Sun, 29 Dec 2024 04:45:27 +0000
Message-ID: <368739.c2564611668@nixpkgs.nixlore.dev>
In-Reply-To: <368739@nixpkgs.nixlore.dev>
References: <368739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368739#issuecomment-2564611668
X-GitHub-Login: Rishik-Y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also 
I do have found this Reddit post with exactly similar issue (except in his case is for /home and mine is probably /)
[Here](https://www.reddit.com/r/btrfs/comments/k17v4z/no_space_left_during_rebalance/).
The user here states that its a bug for the kernel version
which is 5.4.0-54 (mine is 6.6.67)

Also i think i should post additional info here as well
```
btrfs version
btrfs-progs v6.11
-EXPERIMENTAL -INJECT -STATIC +LZO +ZSTD +UDEV +FSVERITY +ZONED CRYPTO=builtin
```

```
sudo btrfs filesystem usage /
[sudo] password for Kihsir: 
Overall:
    Device size:		 22.00GiB
    Device allocated:		 22.00GiB
    Device unallocated:		  1.00MiB
    Device missing:		    0.00B
    Device slack:		    0.00B
    Used:			 17.77GiB
    Free (estimated):		  4.10GiB	(min: 4.10GiB)
    Free (statfs, df):		  4.10GiB
    Data ratio:			     1.00
    Metadata ratio:		     2.00
    Global reserve:		 54.12MiB	(used: 0.00B)
    Multiple profiles:		       no

Data,single: Size:19.47GiB, Used:15.37GiB (78.93%)
   /dev/nvme0n1p9	 19.47GiB

Metadata,DUP: Size:1.26GiB, Used:1.20GiB (95.74%)
   /dev/nvme0n1p9	  2.51GiB

System,DUP: Size:8.00MiB, Used:16.00KiB (0.20%)
   /dev/nvme0n1p9	 16.00MiB

Unallocated:
   /dev/nvme0n1p9	  1.00MiB
```

```
[Kihsir@NixOS:~]$ cd /sys/fs/btrfs/
06e8130c-9c10-448e-9482-7f62643cf21a/ a39b159a-bdf1-48f6-81da-852ffe58b818/
6f4aa860-6dfe-4fb6-9d62-729f4ce7ec95/ features/

[Kihsir@NixOS:~]$ cd /sys/fs/btrfs/a39b159a-bdf1-48f6-81da-852ffe58b818/

[Kihsir@NixOS:/sys/fs/btrfs/a39b159a-bdf1-48f6-81da-852ffe58b818]$ grep -R . allocation/
allocation/metadata/disk_used:2581954560
allocation/metadata/bytes_pinned:0
allocation/metadata/chunk_size:268435456
allocation/metadata/bytes_used:1290977280
allocation/metadata/bg_reclaim_threshold:0
allocation/metadata/size_classes:none 0
allocation/metadata/size_classes:small 0
allocation/metadata/size_classes:medium 0
allocation/metadata/size_classes:large 0
allocation/metadata/dup/used_bytes:1290977280
allocation/metadata/dup/total_bytes:1348468736
allocation/metadata/disk_total:2696937472
allocation/metadata/total_bytes:1348468736
allocation/metadata/bytes_reserved:0
allocation/metadata/bytes_readonly:65536
allocation/metadata/bytes_zone_unusable:0
allocation/metadata/bytes_may_use:57278464
allocation/metadata/flags:4
allocation/system/disk_used:32768
allocation/system/bytes_pinned:0
allocation/system/chunk_size:33554432
allocation/system/bytes_used:16384
allocation/system/bg_reclaim_threshold:0
allocation/system/size_classes:none 0
allocation/system/size_classes:small 0
allocation/system/size_classes:medium 0
allocation/system/size_classes:large 0
allocation/system/dup/used_bytes:16384
allocation/system/dup/total_bytes:8388608
allocation/system/disk_total:16777216
allocation/system/total_bytes:8388608
allocation/system/bytes_reserved:0
allocation/system/bytes_readonly:0
allocation/system/bytes_zone_unusable:0
allocation/system/bytes_may_use:0
allocation/system/flags:2
allocation/global_rsv_reserved:56754176
allocation/data/disk_used:16500699136
allocation/data/bytes_pinned:0
allocation/data/chunk_size:10737418240
allocation/data/bytes_used:16500699136
allocation/data/bg_reclaim_threshold:0
allocation/data/size_classes:none 3
allocation/data/size_classes:small 9
allocation/data/size_classes:medium 5
allocation/data/size_classes:large 4
allocation/data/single/used_bytes:16500699136
allocation/data/single/total_bytes:20906508288
allocation/data/disk_total:20906508288
allocation/data/total_bytes:20906508288
allocation/data/bytes_reserved:0
allocation/data/bytes_readonly:0
allocation/data/bytes_zone_unusable:0
allocation/data/bytes_may_use:0
allocation/data/flags:1
allocation/global_rsv_size:56754176
```
