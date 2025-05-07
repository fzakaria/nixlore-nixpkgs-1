From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/grub: failed to get blkid info
Date: Wed, 07 May 2025 13:08:03 +0000
Message-ID: <404907.c2858534266@nixpkgs.nixlore.dev>
In-Reply-To: <404907@nixpkgs.nixlore.dev>
References: <404907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404907#issuecomment-2858534266
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`sudo LIBBLKID_DEBUG=all blkid -o export /dev/disk/by-partlabel/disk-vda-root`
```
813141: libblkid:     INIT: library debug mask: 0xffff
813141: libblkid:     INIT: library version: 2.41.0 [18-Mar-2025]
Available "LIBBLKID_DEBUG=<name>[,...]|<mask>" debug masks:
   all      [0x00ffff] : info about all subsystems
   cache    [0x000004] : blkid tags cache
   config   [0x000008] : config file utils
   dev      [0x000010] : device utils
   devname  [0x000020] : /proc/partitions evaluation
   devno    [0x000040] : conversions to device name
   evaluate [0x000080] : tags resolving
   help     [0x000001] : this help
   lowprobe [0x000100] : superblock/raids/partitions probing
   buffer   [0x002000] : low-probing buffers
   probe    [0x000200] : devices verification
   read     [0x000400] : cache parsing
   save     [0x000800] : cache writing
   tag      [0x001000] : tags utils
813141: libblkid:    CACHE: [0x30bf64a0]: alloc (from default cache)
813141: libblkid:   CONFIG: reading config file: /etc/blkid.conf.
813141: libblkid:   CONFIG: /etc/blkid.conf: does not exist, using built-in default
813141: libblkid:    CACHE: reading cache file /run/blkid/blkid.tab
813141: libblkid:     READ: line: <device DEVNO="0xfc00" TIME="1746620805.876907" LABEL="zram0" UUID="60edb193-ddb1-44cf-80ea-4246a3b58f55" TYPE="swap">/dev/zram0</device>

813141: libblkid:     READ: found device header: <device DEVNO="0xfc00" TIME="1746620805.876907" LABEL="zram0" UUID="60edb193-ddb1-44cf-80ea-4246a3b58f55" TYPE="swap">/dev/zram0</device>
813141: libblkid:     READ: device should be /dev/zram0</device>
813141: libblkid:     READ: found device trailer </device>
813141: libblkid:     READ: found dev /dev/zram0
813141: libblkid:      DEV: [0x30bf7740]: alloc
813141: libblkid:  DEVNAME: /dev/zram0 requested, found /dev/zram0 in cache
813141: libblkid:     READ: tag: DEVNO="0xfc00"
813141: libblkid:     READ: tag: TIME="1746620805.876907"
813141: libblkid:     READ: tag: LABEL="zram0"
813141: libblkid:      TAG: [0x30bf77c0]: alloc
813141: libblkid:      TAG: [0x30bf77c0]: setting (LABEL) 'zram0'
813141: libblkid:      TAG: [0x30bf7820]: alloc
813141: libblkid:      TAG: [0x30bf7820]: creating new cache tag head LABEL
813141: libblkid:     READ: tag: UUID="60edb193-ddb1-44cf-80ea-4246a3b58f55"
813141: libblkid:      TAG: [0x30bf78b0]: alloc
813141: libblkid:      TAG: [0x30bf78b0]: setting (UUID) '60edb193-ddb1-44cf-80ea-4246a3b58f55'
813141: libblkid:      TAG: [0x30bf7910]: alloc
813141: libblkid:      TAG: [0x30bf7910]: creating new cache tag head UUID
813141: libblkid:     READ: tag: TYPE="swap"
813141: libblkid:      TAG: [0x30bf7990]: alloc
813141: libblkid:      TAG: [0x30bf7990]: setting (TYPE) 'swap'
813141: libblkid:      TAG: [0x30bf79f0]: alloc
813141: libblkid:      TAG: [0x30bf79f0]: creating new cache tag head TYPE
813141: libblkid:  DEVNAME: search canonical /dev/vda2
813141: libblkid:      DEV: [0x30bf6730]: alloc
813141: libblkid:    PROBE: need to revalidate /dev/vda2 (cache time -9223372036854775808.0, stat time 1743756882.89930,	time since last check -9223372035108152763)
813141: libblkid: LOWPROBE: allocate a new probe
813141: libblkid: LOWPROBE: zeroize wiper
813141: libblkid: LOWPROBE: ready for low-probing, offset=0, size=257694892032, zonesize=0, iosize=512
813141: libblkid: LOWPROBE: whole-disk: NO, regfile: NO
813141: libblkid: LOWPROBE: start probe
813141: libblkid: LOWPROBE: zeroize wiper
813141: libblkid: LOWPROBE: chain safeprobe superblocks ENABLED
813141: libblkid: LOWPROBE: --> starting probing loop [SUBLKS idx=-1]
813141: libblkid: LOWPROBE: [0] crypto_LUKS:
813141: libblkid: LOWPROBE: 	call probefunc()
813141: libblkid: LOWPROBE: 	read: off=0 len=512
813141: libblkid: LOWPROBE: [1] linux_raid_member:
813141: libblkid: LOWPROBE: 	call probefunc()
813141: libblkid: LOWPROBE: 	read: off=257694826496 len=512
813141: libblkid: LOWPROBE: 	read: off=257694883840 len=512
813141: libblkid:   BUFFER: 	reuse: off=0 len=512 (for off=0 len=512)
813141: libblkid: LOWPROBE: 	read: off=4096 len=512
813141: libblkid: LOWPROBE: [2] ddf_raid_member:
813141: libblkid: LOWPROBE: 	call probefunc()
813141: libblkid: LOWPROBE: 	read: off=257694891520 len=512
813141: libblkid: LOWPROBE: 	read: off=257694760448 len=512
813141: libblkid: LOWPROBE: [3] isw_raid_member:
813141: libblkid: LOWPROBE: 	call probefunc()
813141: libblkid: LOWPROBE: [4] lsi_mega_raid_member:
813141: libblkid: LOWPROBE: 	call probefunc()
813141: libblkid: LOWPROBE: [5] via_raid_member:
813141: libblkid: LOWPROBE: 	call probefunc()
813141: libblkid: LOWPROBE: [6] silicon_medley_raid_member:
813141: libblkid: LOWPROBE: 	call probefunc()
813141: libblkid: LOWPROBE: [7] nvidia_raid_member:
813141: libblkid: LOWPROBE: 	call probefunc()
813141: libblkid: LOWPROBE: [8] promise_fasttrack_raid_member:
813141: libblkid: LOWPROBE: 	call probefunc()
813141: libblkid: LOWPROBE: [9] hpt45x_raid_member:
813141: libblkid: LOWPROBE: 	call probefunc()
813141: libblkid: LOWPROBE: [10] hpt37x_raid_member:
813141: libblkid: LOWPROBE: 	read: off=4608 len=512
813141: libblkid:   BUFFER: 	reuse: off=4608 len=512 (for off=4608 len=512)
813141: libblkid: LOWPROBE: [11] adaptec_raid_member:
813141: libblkid: LOWPROBE: 	call probefunc()
813141: libblkid: LOWPROBE: [12] jmicron_raid_member:
813141: libblkid: LOWPROBE: 	call probefunc()
813141: libblkid: LOWPROBE: [13] bcache:
813141: libblkid:   BUFFER: 	reuse: off=4096 len=512 (for off=4096 len=512)
813141: libblkid: LOWPROBE: [14] bcachefs:
813141: libblkid:   BUFFER: 	reuse: off=4096 len=512 (for off=4096 len=512)
813141: libblkid:   BUFFER: 	reuse: off=4096 len=512 (for off=4096 len=512)
813141: libblkid: LOWPROBE: 	read: off=2097152 len=512
813141: libblkid: LOWPROBE: 	read: off=257693843456 len=512
813141: libblkid: LOWPROBE: [15] ceph_bluestore:
813141: libblkid:   BUFFER: 	reuse: off=0 len=512 (for off=0 len=512)
813141: libblkid: LOWPROBE: [16] drbd:
813141: libblkid: LOWPROBE: 	read: off=257694887936 len=512
813141: libblkid:   BUFFER: 	reuse: off=257694887936 len=512 (for off=257694887936 len=512)
813141: libblkid:   BUFFER: 	reuse: off=257694887936 len=512 (for off=257694887936 len=512)
813141: libblkid: LOWPROBE: [17] drbdmanage_control_volume:
813141: libblkid:   BUFFER: 	reuse: off=0 len=512 (for off=0 len=512)
813141: libblkid: LOWPROBE: [18] drbdproxy_datalog:
813141: libblkid:   BUFFER: 	reuse: off=0 len=512 (for off=0 len=512)
813141: libblkid: LOWPROBE: [19] LVM2_member:
813141: libblkid: LOWPROBE: 	read: off=512 len=512
813141: libblkid:   BUFFER: 	reuse: off=0 len=512 (for off=0 len=512)
813141: libblkid: LOWPROBE: 	read: off=1024 len=512
813141: libblkid: LOWPROBE: 	read: off=1536 len=512
813141: libblkid: LOWPROBE: [20] LVM1_member:
813141: libblkid:   BUFFER: 	reuse: off=0 len=512 (for off=0 len=512)
813141: libblkid: LOWPROBE: [21] DM_snapshot_cow:
813141: libblkid:   BUFFER: 	reuse: off=0 len=512 (for off=0 len=512)
813141: libblkid: LOWPROBE: [22] DM_verity_hash:
813141: libblkid:   BUFFER: 	reuse: off=0 len=512 (for off=0 len=512)
813141: libblkid: LOWPROBE: [23] DM_integrity:
813141: libblkid:   BUFFER: 	reuse: off=0 len=512 (for off=0 len=512)
813141: libblkid: LOWPROBE: [24] crypto_LUKS:
813141: libblkid: LOWPROBE: 	call probefunc()
813141: libblkid:   BUFFER: 	reuse: off=0 len=512 (for off=0 len=512)
813141: libblkid: LOWPROBE: 	read: off=16384 len=512
813141: libblkid: LOWPROBE: 	read: off=32768 len=512
813141: libblkid: LOWPROBE: 	read: off=65536 len=512
813141: libblkid: LOWPROBE: 	read: off=131072 len=512
813141: libblkid: LOWPROBE: 	read: off=262144 len=512
813141: libblkid: LOWPROBE: 	read: off=524288 len=512
813141: libblkid: LOWPROBE: 	read: off=1048576 len=512
813141: libblkid:   BUFFER: 	reuse: off=2097152 len=512 (for off=2097152 len=512)
813141: libblkid: LOWPROBE: 	read: off=4194304 len=512
813141: libblkid: LOWPROBE: [25] VMFS_volume_member:
813141: libblkid:   BUFFER: 	reuse: off=1048576 len=512 (for off=1048576 len=512)
813141: libblkid: LOWPROBE: [26] ubi:
813141: libblkid:   BUFFER: 	reuse: off=0 len=512 (for off=0 len=512)
813141: libblkid: LOWPROBE: [27] vdo:
813141: libblkid:   BUFFER: 	reuse: off=0 len=512 (for off=0 len=512)
813141: libblkid: LOWPROBE: [28] stratis:
813141: libblkid:   BUFFER: 	reuse: off=512 len=512 (for off=512 len=512)
813141: libblkid:   BUFFER: 	reuse: off=4608 len=512 (for off=4608 len=512)
813141: libblkid: LOWPROBE: [29] BitLocker:
813141: libblkid:   BUFFER: 	reuse: off=0 len=512 (for off=0 len=512)
813141: libblkid:   BUFFER: 	reuse: off=0 len=512 (for off=0 len=512)
813141: libblkid:   BUFFER: 	reuse: off=0 len=512 (for off=0 len=512)
813141: libblkid: LOWPROBE: [30] cs_fvault2:
813141: libblkid:   BUFFER: 	reuse: off=0 len=512 (for off=0 len=512)
813141: libblkid: LOWPROBE: [31] vfat:
813141: libblkid:   BUFFER: 	reuse: off=0 len=512 (for off=0 len=512)
813141: libblkid:   BUFFER: 	reuse: off=0 len=512 (for off=0 len=512)
813141: libblkid:   BUFFER: 	reuse: off=0 len=512 (for off=0 len=512)
813141: libblkid:   BUFFER: 	reuse: off=0 len=512 (for off=0 len=512)
813141: libblkid:   BUFFER: 	reuse: off=0 len=512 (for off=0 len=512)
813141: libblkid:   BUFFER: 	reuse: off=0 len=512 (for off=0 len=512)
813141: libblkid:   BUFFER: 	reuse: off=0 len=512 (for off=0 len=512)
813141: libblkid:   BUFFER: 	reuse: off=0 len=512 (for off=0 len=512)
813141: libblkid:   BUFFER: 	reuse: off=0 len=512 (for off=0 len=512)
813141: libblkid: LOWPROBE: [32] swsuspend:
813141: libblkid:   BUFFER: 	reuse: off=0 len=512 (for off=0 len=512)
813141: libblkid: LOWPROBE: 	read: off=3584 len=512
813141: libblkid:   BUFFER: 	reuse: off=3584 len=512 (for off=3584 len=512)
813141: libblkid:   BUFFER: 	reuse: off=3584 len=512 (for off=3584 len=512)
813141: libblkid:   BUFFER: 	reuse: off=3584 len=512 (for off=3584 len=512)
813141: libblkid: LOWPROBE: 	read: off=7680 len=512
813141: libblkid:   BUFFER: 	reuse: off=7680 len=512 (for off=7680 len=512)
813141: libblkid:   BUFFER: 	reuse: off=7680 len=512 (for off=7680 len=512)
813141: libblkid:   BUFFER: 	reuse: off=7680 len=512 (for off=7680 len=512)
813141: libblkid: LOWPROBE: 	read: off=15872 len=512
813141: libblkid:   BUFFER: 	reuse: off=15872 len=512 (for off=15872 len=512)
813141: libblkid:   BUFFER: 	reuse: off=15872 len=512 (for off=15872 len=512)
813141: libblkid:   BUFFER: 	reuse: off=15872 len=512 (for off=15872 len=512)
813141: libblkid: LOWPROBE: 	read: off=32256 len=512
813141: libblkid:   BUFFER: 	reuse: off=32256 len=512 (for off=32256 len=512)
813141: libblkid:   BUFFER: 	reuse: off=32256 len=512 (for off=32256 len=512)
813141: libblkid:   BUFFER: 	reuse: off=32256 len=512 (for off=32256 len=512)
813141: libblkid: LOWPROBE: 	read: off=65024 len=512
813141: libblkid:   BUFFER: 	reuse: off=65024 len=512 (for off=65024 len=512)
813141: libblkid:   BUFFER: 	reuse: off=65024 len=512 (for off=65024 len=512)
813141: libblkid:   BUFFER: 	reuse: off=65024 len=512 (for off=65024 len=512)
813141: libblkid: LOWPROBE: [33] swap:
813141: libblkid:   BUFFER: 	reuse: off=3584 len=512 (for off=3584 len=512)
813141: libblkid:   BUFFER: 	reuse: off=3584 len=512 (for off=3584 len=512)
813141: libblkid:   BUFFER: 	reuse: off=7680 len=512 (for off=7680 len=512)
813141: libblkid:   BUFFER: 	reuse: off=7680 len=512 (for off=7680 len=512)
813141: libblkid:   BUFFER: 	reuse: off=15872 len=512 (for off=15872 len=512)
813141: libblkid:   BUFFER: 	reuse: off=15872 len=512 (for off=15872 len=512)
813141: libblkid:   BUFFER: 	reuse: off=32256 len=512 (for off=32256 len=512)
813141: libblkid:   BUFFER: 	reuse: off=32256 len=512 (for off=32256 len=512)
813141: libblkid:   BUFFER: 	reuse: off=65024 len=512 (for off=65024 len=512)
813141: libblkid:   BUFFER: 	reuse: off=65024 len=512 (for off=65024 len=512)
813141: libblkid: LOWPROBE: [34] xfs:
813141: libblkid:   BUFFER: 	reuse: off=0 len=512 (for off=0 len=512)
813141: libblkid: LOWPROBE: [35] xfs_external_log:
813141: libblkid: LOWPROBE: 	call probefunc()
813141: libblkid: LOWPROBE: 	read: off=0 len=262144
813141: libblkid:   BUFFER:  remove buffer: [off=65024, len=512]
813141: libblkid:   BUFFER:  remove buffer: [off=32256, len=512]
813141: libblkid:   BUFFER:  remove buffer: [off=15872, len=512]
813141: libblkid:   BUFFER:  remove buffer: [off=7680, len=512]
813141: libblkid:   BUFFER:  remove buffer: [off=3584, len=512]
813141: libblkid:   BUFFER:  remove buffer: [off=131072, len=512]
813141: libblkid:   BUFFER:  remove buffer: [off=65536, len=512]
813141: libblkid:   BUFFER:  remove buffer: [off=32768, len=512]
813141: libblkid:   BUFFER:  remove buffer: [off=16384, len=512]
813141: libblkid:   BUFFER:  remove buffer: [off=1536, len=512]
813141: libblkid:   BUFFER:  remove buffer: [off=1024, len=512]
813141: libblkid:   BUFFER:  remove buffer: [off=512, len=512]
813141: libblkid:   BUFFER:  remove buffer: [off=4608, len=512]
813141: libblkid:   BUFFER:  remove buffer: [off=4096, len=512]
813141: libblkid:   BUFFER:  remove buffer: [off=0, len=512]
813141: libblkid: LOWPROBE: [36] exfs:
813141: libblkid:   BUFFER: 	reuse: off=0 len=262144 (for off=0 len=512)
813141: libblkid: LOWPROBE: [37] ext4dev:
813141: libblkid:   BUFFER: 	reuse: off=0 len=262144 (for off=1024 len=512)
813141: libblkid: LOWPROBE: 	magic sboff=56, kboff=1
813141: libblkid: LOWPROBE: 	call probefunc()
813141: libblkid:   BUFFER: 	reuse: off=0 len=262144 (for off=1024 len=1024)
813141: libblkid: LOWPROBE: [38] ext4:
813141: libblkid:   BUFFER: 	reuse: off=0 len=262144 (for off=1024 len=512)
813141: libblkid: LOWPROBE: 	magic sboff=56, kboff=1
813141: libblkid: LOWPROBE: 	call probefunc()
813141: libblkid:   BUFFER: 	reuse: off=0 len=262144 (for off=1024 len=1024)
813141: libblkid:    PROBE: ext2_sb.compat = 0000103C:000022C6:0001046B
813141: libblkid: LOWPROBE: assigning UUID [superblocks]
813141: libblkid: LOWPROBE: assigning BLOCK_SIZE [superblocks]
813141: libblkid: LOWPROBE: assigning TYPE [superblocks]
813141: libblkid: LOWPROBE: <-- leaving probing loop (type=ext4) [SUBLKS idx=38]
813141: libblkid: LOWPROBE: saving superblocks values
813141: libblkid: LOWPROBE: --> starting probing loop [SUBLKS idx=38]
813141: libblkid: LOWPROBE: [39] ext3:
813141: libblkid:   BUFFER: 	reuse: off=0 len=262144 (for off=1024 len=512)
813141: libblkid: LOWPROBE: 	magic sboff=56, kboff=1
813141: libblkid: LOWPROBE: 	call probefunc()
813141: libblkid:   BUFFER: 	reuse: off=0 len=262144 (for off=1024 len=1024)
813141: libblkid: LOWPROBE: [40] ext2:
813141: libblkid:   BUFFER: 	reuse: off=0 len=262144 (for off=1024 len=512)
813141: libblkid: LOWPROBE: 	magic sboff=56, kboff=1
813141: libblkid: LOWPROBE: 	call probefunc()
813141: libblkid:   BUFFER: 	reuse: off=0 len=262144 (for off=1024 len=1024)
813141: libblkid: LOWPROBE: [41] jbd:
813141: libblkid:   BUFFER: 	reuse: off=0 len=262144 (for off=1024 len=512)
813141: libblkid: LOWPROBE: 	magic sboff=56, kboff=1
813141: libblkid: LOWPROBE: 	call probefunc()
813141: libblkid:   BUFFER: 	reuse: off=0 len=262144 (for off=1024 len=1024)
813141: libblkid: LOWPROBE: [42] reiserfs:
813141: libblkid:   BUFFER: 	reuse: off=0 len=262144 (for off=8192 len=512)
813141: libblkid:   BUFFER: 	reuse: off=0 len=262144 (for off=65536 len=512)
813141: libblkid:   BUFFER: 	reuse: off=0 len=262144 (for off=65536 len=512)
813141: libblkid:   BUFFER: 	reuse: off=0 len=262144 (for off=65536 len=512)
813141: libblkid:   BUFFER: 	reuse: off=0 len=262144 (for off=8192 len=512)
813141: libblkid: LOWPROBE: [43] reiser4:
813141: libblkid:   BUFFER: 	reuse: off=0 len=262144 (for off=65536 len=512)
813141: libblkid: LOWPROBE: [44] jfs:
813141: libblkid:   BUFFER: 	reuse: off=0 len=262144 (for off=32768 len=512)
813141: libblkid: LOWPROBE: [45] udf:
813141: libblkid:   BUFFER: 	reuse: off=0 len=262144 (for off=32768 len=512)
813141: libblkid:   BUFFER: 	reuse: off=0 len=262144 (for off=32768 len=512)
813141: libblkid:   BUFFER: 	reuse: off=0 len=262144 (for off=32768 len=512)
813141: libblkid:   BUFFER: 	reuse: off=0 len=262144 (for off=32768 len=512)
813141: libblkid:   BUFFER: 	reuse: off=0 len=262144 (for off=32768 len=512)
813141: libblkid:   BUFFER: 	reuse: off=0 len=262144 (for off=32768 len=512)
813141: libblkid:   BUFFER: 	reuse: off=0 len=262144 (for off=32768 len=512)
813141: libblkid: LOWPROBE: [46] iso9660:
813141: libblkid:   BUFFER: 	reuse: off=0 len=262144 (for off=32768 len=512)
813141: libblkid:   BUFFER: 	reuse: off=0 len=262144 (for off=32768 len=512)
813141: libblkid: LOWPROBE: [47] zfs_member:
813141: libblkid: LOWPROBE: 	call probefunc()
813141: libblkid:    PROBE: probe_zfs
813141: libblkid:   BUFFER: 	reuse: off=0 len=262144 (for off=16384 len=114688)
813141: libblkid: LOWPROBE: 	read: off=278528 len=114688
813141: libblkid: LOWPROBE: 	read: off=257694384128 len=114688
813141: libblkid: LOWPROBE: left 114676 nvp_size 36
813141: libblkid: LOWPROBE: nvlist: size 36, namelen 7, name version
813141: libblkid: LOWPROBE: left 114640 nvp_size 36
813141: libblkid: LOWPROBE: nvlist: size 36, namelen 4, name name
813141: libblkid: LOWPROBE: left 114604 nvp_size 36
813141: libblkid: LOWPROBE: nvlist: size 36, namelen 5, name state
813141: libblkid: LOWPROBE: left 114568 nvp_size 32
813141: libblkid: LOWPROBE: nvlist: size 32, namelen 3, name txg
813141: libblkid: LOWPROBE: left 114536 nvp_size 40
813141: libblkid: LOWPROBE: nvlist: size 40, namelen 9, name pool_guid
813141: libblkid: LOWPROBE: left 114496 nvp_size 36
813141: libblkid: LOWPROBE: nvlist: size 36, namelen 6, name errata
813141: libblkid: LOWPROBE: left 114460 nvp_size 36
813141: libblkid: LOWPROBE: nvlist: size 36, namelen 6, name hostid
813141: libblkid: LOWPROBE: left 114424 nvp_size 48
813141: libblkid: LOWPROBE: nvlist: size 48, namelen 8, name hostname
813141: libblkid: LOWPROBE: left 114376 nvp_size 36
813141: libblkid: LOWPROBE: nvlist: size 36, namelen 8, name top_guid
813141: libblkid: LOWPROBE: left 114340 nvp_size 32
813141: libblkid: LOWPROBE: nvlist: size 32, namelen 4, name guid
813141: libblkid: LOWPROBE: left 114308 nvp_size 44
813141: libblkid: LOWPROBE: nvlist: size 44, namelen 13, name vdev_children
813141: libblkid: LOWPROBE: left 114264 nvp_size 484
813141: libblkid: LOWPROBE: nvlist: size 484, namelen 9, name vdev_tree
813141: libblkid: LOWPROBE: left 114224 nvp_size 32
813141: libblkid: LOWPROBE: nvlist: size 32, namelen 4, name type
813141: libblkid: LOWPROBE: left 114192 nvp_size 32
813141: libblkid: LOWPROBE: nvlist: size 32, namelen 2, name id
813141: libblkid: LOWPROBE: left 114160 nvp_size 32
813141: libblkid: LOWPROBE: nvlist: size 32, namelen 4, name guid
813141: libblkid: LOWPROBE: left 114128 nvp_size 64
813141: libblkid: LOWPROBE: nvlist: size 64, namelen 4, name path
813141: libblkid: LOWPROBE: left 114064 nvp_size 40
813141: libblkid: LOWPROBE: nvlist: size 40, namelen 10, name whole_disk
813141: libblkid: LOWPROBE: left 114024 nvp_size 44
813141: libblkid: LOWPROBE: nvlist: size 44, namelen 14, name metaslab_array
813141: libblkid: LOWPROBE: left 113980 nvp_size 44
813141: libblkid: LOWPROBE: nvlist: size 44, namelen 14, name metaslab_shift
813141: libblkid: LOWPROBE: left 113936 nvp_size 36
813141: libblkid: LOWPROBE: nvlist: size 36, namelen 6, name ashift
813141: libblkid: LOWPROBE: left 113900 nvp_size 36
813141: libblkid: LOWPROBE: nvlist: size 36, namelen 5, name asize
813141: libblkid: LOWPROBE: left 113864 nvp_size 36
813141: libblkid: LOWPROBE: nvlist: size 36, namelen 6, name is_log
813141: libblkid: LOWPROBE: left 113828 nvp_size 40
813141: libblkid: LOWPROBE: nvlist: size 40, namelen 10, name create_txg
813141: libblkid: LOWPROBE: left 113780 nvp_size 200
813141: libblkid: LOWPROBE: nvlist: size 200, namelen 17, name features_for_read
813141: libblkid: LOWPROBE: left 113732 nvp_size 44
813141: libblkid: LOWPROBE: nvlist: size 44, namelen 22, name com.delphix:hole_birth
813141: libblkid: LOWPROBE: left 113688 nvp_size 48
813141: libblkid: LOWPROBE: nvlist: size 48, namelen 25, name com.delphix:embedded_data
813141: libblkid: LOWPROBE: left 113640 nvp_size 52
813141: libblkid: LOWPROBE: nvlist: size 52, namelen 29, name com.klarasystems:vdev_zaps_v2
813141: libblkid: LOWPROBE: left 114676 nvp_size 36
813141: libblkid: LOWPROBE: nvlist: size 36, namelen 7, name version
813141: libblkid: LOWPROBE: nvuint64: type 8 value 5000
813141: libblkid: LOWPROBE: left 114640 nvp_size 36
813141: libblkid: LOWPROBE: nvlist: size 36, namelen 4, name name
813141: libblkid: LOWPROBE: nvstring: type 9 string zroot
813141: libblkid: LOWPROBE: assigning LABEL [superblocks]
813141: libblkid: LOWPROBE: left 114604 nvp_size 36
813141: libblkid: LOWPROBE: nvlist: size 36, namelen 5, name state
813141: libblkid: LOWPROBE: left 114568 nvp_size 32
813141: libblkid: LOWPROBE: nvlist: size 32, namelen 3, name txg
813141: libblkid: LOWPROBE: left 114536 nvp_size 40
813141: libblkid: LOWPROBE: nvlist: size 40, namelen 9, name pool_guid
813141: libblkid: LOWPROBE: nvuint64: type 8 value 1189732193092047240
813141: libblkid: LOWPROBE: assigning UUID [superblocks]
813141: libblkid: LOWPROBE: left 114496 nvp_size 36
813141: libblkid: LOWPROBE: nvlist: size 36, namelen 6, name errata
813141: libblkid: LOWPROBE: left 114460 nvp_size 36
813141: libblkid: LOWPROBE: nvlist: size 36, namelen 6, name hostid
813141: libblkid: LOWPROBE: left 114424 nvp_size 48
813141: libblkid: LOWPROBE: nvlist: size 48, namelen 8, name hostname
813141: libblkid: LOWPROBE: left 114376 nvp_size 36
813141: libblkid: LOWPROBE: nvlist: size 36, namelen 8, name top_guid
813141: libblkid: LOWPROBE: left 114340 nvp_size 32
813141: libblkid: LOWPROBE: nvlist: size 32, namelen 4, name guid
813141: libblkid: LOWPROBE: nvuint64: type 8 value 10450304113328691693
813141: libblkid: LOWPROBE: assigning UUID_SUB [superblocks]
813141: libblkid: LOWPROBE: left 114308 nvp_size 44
813141: libblkid: LOWPROBE: nvlist: size 44, namelen 13, name vdev_children
813141: libblkid: LOWPROBE: left 114264 nvp_size 484
813141: libblkid: LOWPROBE: nvlist: size 484, namelen 9, name vdev_tree
813141: libblkid: LOWPROBE: left 114224 nvp_size 32
813141: libblkid: LOWPROBE: nvlist: size 32, namelen 4, name type
813141: libblkid: LOWPROBE: left 114192 nvp_size 32
813141: libblkid: LOWPROBE: nvlist: size 32, namelen 2, name id
813141: libblkid: LOWPROBE: left 114160 nvp_size 32
813141: libblkid: LOWPROBE: nvlist: size 32, namelen 4, name guid
813141: libblkid: LOWPROBE: left 114128 nvp_size 64
813141: libblkid: LOWPROBE: nvlist: size 64, namelen 4, name path
813141: libblkid: LOWPROBE: left 114064 nvp_size 40
813141: libblkid: LOWPROBE: nvlist: size 40, namelen 10, name whole_disk
813141: libblkid: LOWPROBE: left 114024 nvp_size 44
813141: libblkid: LOWPROBE: nvlist: size 44, namelen 14, name metaslab_array
813141: libblkid: LOWPROBE: left 113980 nvp_size 44
813141: libblkid: LOWPROBE: nvlist: size 44, namelen 14, name metaslab_shift
813141: libblkid: LOWPROBE: left 113936 nvp_size 36
813141: libblkid: LOWPROBE: nvlist: size 36, namelen 6, name ashift
813141: libblkid: LOWPROBE: assigning BLOCK_SIZE [superblocks]
813141: libblkid: LOWPROBE: assigning TYPE [superblocks]
813141: libblkid: LOWPROBE: <-- leaving probing loop (type=zfs_member) [SUBLKS idx=47]
813141: libblkid: LOWPROBE: Resetting superblocks values
813141: libblkid: LOWPROBE:  free value LABEL
813141: libblkid: LOWPROBE:  free value UUID
813141: libblkid: LOWPROBE:  free value UUID_SUB
813141: libblkid: LOWPROBE:  free value BLOCK_SIZE
813141: libblkid: LOWPROBE:  free value TYPE
813141: libblkid: LOWPROBE: --> starting probing loop [SUBLKS idx=47]
813141: libblkid: LOWPROBE: [48] hfsplus:
813141: libblkid:   BUFFER: 	reuse: off=0 len=262144 (for off=1024 len=512)
813141: libblkid:   BUFFER: 	reuse: off=0 len=262144 (for off=1024 len=512)
813141: libblkid:   BUFFER: 	reuse: off=0 len=262144 (for off=1024 len=512)
813141: libblkid: LOWPROBE: [49] hfs:
813141: libblkid:   BUFFER: 	reuse: off=0 len=262144 (for off=1024 len=512)
813141: libblkid: LOWPROBE: [50] ufs:
813141: libblkid: LOWPROBE: 	call probefunc()
813141: libblkid:   BUFFER: 	reuse: off=0 len=262144 (for off=0 len=1536)
813141: libblkid:   BUFFER: 	reuse: off=0 len=262144 (for off=8192 len=1536)
813141: libblkid:   BUFFER: 	reuse: off=0 len=262144 (for off=65536 len=1536)
813141: libblkid: LOWPROBE: 	read: off=262144 len=1536
813141: libblkid:   BUFFER:  remove buffer: [off=262144, len=512]
813141: libblkid: LOWPROBE: [51] hpfs:
813141: libblkid:   BUFFER: 	reuse: off=0 len=262144 (for off=8192 len=512)
813141: libblkid: LOWPROBE: [52] sysv:
813141: libblkid: LOWPROBE: 	call probefunc()
813141: libblkid:   BUFFER: 	reuse: off=0 len=262144 (for off=512 len=512)
813141: libblkid:   BUFFER: 	reuse: off=0 len=262144 (for off=9728 len=512)
813141: libblkid:   BUFFER: 	reuse: off=0 len=262144 (for off=15872 len=512)
813141: libblkid:   BUFFER: 	reuse: off=0 len=262144 (for off=18944 len=512)
813141: libblkid: LOWPROBE: [53] xenix:
813141: libblkid:   BUFFER: 	reuse: off=0 len=262144 (for off=2048 len=512)
813141: libblkid:   BUFFER: 	reuse: off=0 len=262144 (for off=2048 len=512)
813141: libblkid: LOWPROBE: [54] ntfs:
813141: libblkid:   BUFFER: 	reuse: off=0 len=262144 (for off=0 len=512)
813141: libblkid: LOWPROBE: [55] ReFS:
813141: libblkid:   BUFFER: 	reuse: off=0 len=262144 (for off=0 len=512)
813141: libblkid: LOWPROBE: [56] cramfs:
813141: libblkid:   BUFFER: 	reuse: off=0 len=262144 (for off=0 len=512)
813141: libblkid:   BUFFER: 	reuse: off=0 len=262144 (for off=0 len=512)
813141: libblkid: LOWPROBE: [57] romfs:
813141: libblkid:   BUFFER: 	reuse: off=0 len=262144 (for off=0 len=512)
813141: libblkid: LOWPROBE: [58] minix:
813141: libblkid:   BUFFER: 	reuse: off=0 len=262144 (for off=1024 len=512)
813141: libblkid:   BUFFER: 	reuse: off=0 len=262144 (for off=1024 len=512)
813141: libblkid:   BUFFER: 	reuse: off=0 len=262144 (for off=1024 len=512)
813141: libblkid:   BUFFER: 	reuse: off=0 len=262144 (for off=1024 len=512)
813141: libblkid:   BUFFER: 	reuse: off=0 len=262144 (for off=1024 len=512)
813141: libblkid:   BUFFER: 	reuse: off=0 len=262144 (for off=1024 len=512)
813141: libblkid:   BUFFER: 	reuse: off=0 len=262144 (for off=1024 len=512)
813141: libblkid:   BUFFER: 	reuse: off=0 len=262144 (for off=1024 len=512)
813141: libblkid:   BUFFER: 	reuse: off=0 len=262144 (for off=1024 len=512)
813141: libblkid:   BUFFER: 	reuse: off=0 len=262144 (for off=1024 len=512)
813141: libblkid: LOWPROBE: [59] gfs:
813141: libblkid:   BUFFER: 	reuse: off=0 len=262144 (for off=65536 len=512)
813141: libblkid: LOWPROBE: [60] gfs2:
813141: libblkid:   BUFFER: 	reuse: off=0 len=262144 (for off=65536 len=512)
813141: libblkid: LOWPROBE: [61] ocfs:
813141: libblkid:   BUFFER: 	reuse: off=0 len=262144 (for off=8192 len=512)
813141: libblkid: LOWPROBE: [62] ocfs2:
813141: libblkid:   BUFFER: 	reuse: off=0 len=262144 (for off=1024 len=512)
813141: libblkid:   BUFFER: 	reuse: off=0 len=262144 (for off=2048 len=512)
813141: libblkid:   BUFFER: 	reuse: off=0 len=262144 (for off=4096 len=512)
813141: libblkid:   BUFFER: 	reuse: off=0 len=262144 (for off=8192 len=512)
813141: libblkid: LOWPROBE: [63] oracleasm:
813141: libblkid:   BUFFER: 	reuse: off=0 len=262144 (for off=0 len=512)
813141: libblkid: LOWPROBE: [64] vxfs:
813141: libblkid:   BUFFER: 	reuse: off=0 len=262144 (for off=1024 len=512)
813141: libblkid:   BUFFER: 	reuse: off=0 len=262144 (for off=8192 len=512)
813141: libblkid: LOWPROBE: [65] squashfs:
813141: libblkid:   BUFFER: 	reuse: off=0 len=262144 (for off=0 len=512)
813141: libblkid: LOWPROBE: [66] squashfs3:
813141: libblkid:   BUFFER: 	reuse: off=0 len=262144 (for off=0 len=512)
813141: libblkid:   BUFFER: 	reuse: off=0 len=262144 (for off=0 len=512)
813141: libblkid: LOWPROBE: [67] nss:
813141: libblkid:   BUFFER: 	reuse: off=0 len=262144 (for off=4096 len=512)
813141: libblkid: LOWPROBE: [68] btrfs:
813141: libblkid:   BUFFER: 	reuse: off=0 len=262144 (for off=65536 len=512)
813141: libblkid: LOWPROBE: [69] ubifs:
813141: libblkid:   BUFFER: 	reuse: off=0 len=262144 (for off=0 len=512)
813141: libblkid: LOWPROBE: [70] bfs:
813141: libblkid:   BUFFER: 	reuse: off=0 len=262144 (for off=0 len=512)
813141: libblkid: LOWPROBE: [71] VMFS:
813141: libblkid:   BUFFER: 	reuse: off=2097152 len=512 (for off=2097152 len=512)
813141: libblkid: LOWPROBE: [72] befs:
813141: libblkid:   BUFFER: 	reuse: off=0 len=262144 (for off=0 len=512)
813141: libblkid:   BUFFER: 	reuse: off=0 len=262144 (for off=0 len=512)
813141: libblkid:   BUFFER: 	reuse: off=0 len=262144 (for off=512 len=512)
813141: libblkid:   BUFFER: 	reuse: off=0 len=262144 (for off=512 len=512)
813141: libblkid: LOWPROBE: [73] nilfs2:
813141: libblkid: LOWPROBE: 	call probefunc()
813141: libblkid:   BUFFER: 	reuse: off=0 len=262144 (for off=1024 len=1024)
813141: libblkid: LOWPROBE: 	read: off=257694887936 len=1024
813141: libblkid:   BUFFER:  remove buffer: [off=257694887936, len=512]
813141: libblkid: LOWPROBE: [74] exfat:
813141: libblkid:   BUFFER: 	reuse: off=0 len=262144 (for off=0 len=512)
813141: libblkid: LOWPROBE: [75] f2fs:
813141: libblkid:   BUFFER: 	reuse: off=0 len=262144 (for off=1024 len=512)
813141: libblkid: LOWPROBE: [76] mpool:
813141: libblkid:   BUFFER: 	reuse: off=0 len=262144 (for off=0 len=512)
813141: libblkid: LOWPROBE: [77] apfs:
813141: libblkid:   BUFFER: 	reuse: off=0 len=262144 (for off=0 len=512)
813141: libblkid: LOWPROBE: [78] zonefs:
813141: libblkid:   BUFFER: 	reuse: off=0 len=262144 (for off=0 len=512)
813141: libblkid: LOWPROBE: [79] erofs:
813141: libblkid:   BUFFER: 	reuse: off=0 len=262144 (for off=1024 len=512)
813141: libblkid: LOWPROBE: <-- leaving probing loop (failed=1) [SUBLKS idx=79]
813141: libblkid: LOWPROBE: ERROR: superblocks chain: ambivalent result detected (2 filesystems)!
813141: libblkid: LOWPROBE: freeing values list
813141: libblkid: LOWPROBE:  free value UUID
813141: libblkid: LOWPROBE:  free value BLOCK_SIZE
813141: libblkid: LOWPROBE:  free value TYPE
813141: libblkid: LOWPROBE: end probe
813141: libblkid: LOWPROBE: zeroize wiper
813141: libblkid:      DEV: [0x30bf6730]: freeing (/dev/vda2)
813141: libblkid: LOWPROBE: zeroize wiper
813141: libblkid:   BUFFER: Resetting probing buffers
813141: libblkid:   BUFFER:  remove buffer: [off=257694826496, len=512]
813141: libblkid:   BUFFER:  remove buffer: [off=257694883840, len=512]
813141: libblkid:   BUFFER:  remove buffer: [off=257694891520, len=512]
813141: libblkid:   BUFFER:  remove buffer: [off=257694760448, len=512]
813141: libblkid:   BUFFER:  remove buffer: [off=2097152, len=512]
813141: libblkid:   BUFFER:  remove buffer: [off=257693843456, len=512]
813141: libblkid:   BUFFER:  remove buffer: [off=524288, len=512]
813141: libblkid:   BUFFER:  remove buffer: [off=1048576, len=512]
813141: libblkid:   BUFFER:  remove buffer: [off=4194304, len=512]
813141: libblkid:   BUFFER:  remove buffer: [off=0, len=262144]
813141: libblkid:   BUFFER:  remove buffer: [off=278528, len=114688]
813141: libblkid:   BUFFER:  remove buffer: [off=257694384128, len=114688]
813141: libblkid:   BUFFER:  remove buffer: [off=262144, len=1536]
813141: libblkid:   BUFFER:  remove buffer: [off=257694887936, len=1024]
813141: libblkid: LOWPROBE:  buffers summary: 498688 bytes by 14 read() calls
813141: libblkid:     SAVE: writing cache file /run/blkid/blkid.tab (really /run/blkid/blkid.tab-BiMVbH)
813141: libblkid:     SAVE: device /dev/zram0, type swap
813141: libblkid:     SAVE: moved temp cache /run/blkid/blkid.tab-BiMVbH
813141: libblkid:    CACHE: [0x30bf64a0]: freeing cache struct
813141: libblkid:      DEV: [0x30bf7740]: freeing (/dev/zram0)
813141: libblkid:      TAG: [0x30bf77c0]: freeing tag LABEL (zram0)
813141: libblkid:      TAG: [0x30bf78b0]: freeing tag UUID (60edb193-ddb1-44cf-80ea-4246a3b58f55)
813141: libblkid:      TAG: [0x30bf7990]: freeing tag TYPE (swap)
813141: libblkid:    CACHE: [0x30bf64a0]: freeing cache tag heads
813141: libblkid:      TAG: [0x30bf7820]: freeing tag LABEL ((null))
813141: libblkid:      TAG: [0x30bf7910]: freeing tag UUID ((null))
813141: libblkid:      TAG: [0x30bf79f0]: freeing tag TYPE ((null))
813141: libblkid: LOWPROBE: free probe
```
