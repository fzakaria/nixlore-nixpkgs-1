From: "dcarosone" <dcarosone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zfs: check pool state with -d, like import
Date: Tue, 19 Dec 2023 23:12:06 +0000
Message-ID: <272794.c1863599256@nixpkgs.nixlore.dev>
In-Reply-To: <272794@nixpkgs.nixlore.dev>
References: <272794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272794#issuecomment-1863599256
X-GitHub-Login: dcarosone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the meantime, I've done some more debugging.  strace confirms that `zpool import` is looking at devices under `/dev` and `/sys/block`, including the device(s) that contain the pool in question.

There is something amiss with disk labelling though, some disks are not showing up in blkid or with the `/dev/disk/by-` symlinks that would be expected.

Here's another example, from a different host, of a pool that only imports with `-d /dev/disk/by-id`.

```console

[root@ilus:~]# zpool status cpool
  pool: cpool
 state: ONLINE
  scan: scrub repaired 0B in 02:48:45 with 0 errors on Mon Dec 18 13:44:14 2023
config:

	NAME                        STATE     READ WRITE CKSUM
	cpool                       ONLINE       0     0     0
	  mirror-0                  ONLINE       0     0     0
	    wwn-0x5000c500c4791fbd  ONLINE       0     0     0
	    wwn-0x5000c500ccfe3f82  ONLINE       0     0     0

errors: No known data errors

[root@ilus:~]# zpool status -L cpool
  pool: cpool
 state: ONLINE
  scan: scrub repaired 0B in 02:48:45 with 0 errors on Mon Dec 18 13:44:14 2023
config:

	NAME        STATE     READ WRITE CKSUM
	cpool       ONLINE       0     0     0
	  mirror-0  ONLINE       0     0     0
	    sdd     ONLINE       0     0     0
	    sdc     ONLINE       0     0     0

errors: No known data errors

[root@ilus:~]# sgdisk -p /dev/sdc
Disk /dev/sdc: 7814037167 sectors, 3.6 TiB
Model: Expansion Desk
Sector size (logical/physical): 512/4096 bytes
Disk identifier (GUID): 89CD8EF2-05CB-0F4D-A4D6-1EC6BC1F43F9
Partition table holds up to 128 entries
Main partition table begins at sector 2 and ends at sector 33
First usable sector is 34, last usable sector is 7814037133
Partitions will be aligned on 2048-sector boundaries
Total free space is 3692 sectors (1.8 MiB)

Number  Start (sector)    End (sector)  Size       Code  Name
   1            2048      7814019071   3.6 TiB     BF01  zfs-06cca00f4ac3e221
   9      7814019072      7814035455   8.0 MiB     BF07

[root@ilus:~]# sgdisk -p /dev/sdd
Disk /dev/sdd: 7814037167 sectors, 3.6 TiB
Model: Expansion Desk
Sector size (logical/physical): 512/4096 bytes
Disk identifier (GUID): 5A8719C3-9E21-D24B-96AF-24FD0F760BD6
Partition table holds up to 128 entries
Main partition table begins at sector 2 and ends at sector 33
First usable sector is 34, last usable sector is 7814037133
Partitions will be aligned on 2048-sector boundaries
Total free space is 3692 sectors (1.8 MiB)

Number  Start (sector)    End (sector)  Size       Code  Name
   1            2048      7814019071   3.6 TiB     BF01  zfs-7403528230ddb949
   9      7814019072      7814035455   8.0 MiB     BF07

[root@ilus:~]# blkid /dev/sdc
/dev/sdc: PTUUID="89cd8ef2-05cb-0f4d-a4d6-1ec6bc1f43f9" PTTYPE="gpt"

[root@ilus:~]# blkid /dev/sdd
/dev/sdd: PTUUID="5a8719c3-9e21-d24b-96af-24fd0f760bd6" PTTYPE="gpt"

[root@ilus:~]# blkid /dev/sdc1

[root@ilus:~]# blkid -p /dev/sdc1

[root@ilus:~]# blkid -p /dev/sdd1

[root@ilus:~]# lsblk | grep 'sd[cd]'
sdc                                                                        8:32   0   3.6T  0 disk
├─sdc1                                                                     8:33   0   3.6T  0 part
└─sdc9                                                                     8:41   0     8M  0 part
sdd                                                                        8:48   0   3.6T  0 disk
├─sdd1                                                                     8:49   0   3.6T  0 part
└─sdd9                                                                     8:57   0     8M  0 part

[root@ilus:~]# l /dev/disk/by-partlabel/
total 0
drwxr-xr-x 2 root root 120 Dec 18 20:13 .
drwxr-xr-x 9 root root 180 Dec 18 20:12 ..
lrwxrwxrwx 1 root root  10 Dec 18 20:13 export_cache -> ../../sda1
lrwxrwxrwx 1 root root  10 Dec 18 20:13 export_NAAAVAPH -> ../../sdb1
lrwxrwxrwx 1 root root  10 Dec 18 20:13 export_NAAAYS0N -> ../../sde1
lrwxrwxrwx 1 root root  15 Dec 18 20:13 export_slog -> ../../nvme0n1p5

[root@ilus:~]#
```

note:
* blikid just doesn't print anything for the partitions (which seems to be why `zpool import` ignores them). The partitions for other pools have all the expected UUIDs, TYPE="zfs_member", and so on.
* the zfs-UUID labels don't show up in `by-partlabel`, whereas others do. 

So, this is all very weird, but I feel is a separate bug (probably in zfs that *made* these labels?), and this change is still correct on its own.
