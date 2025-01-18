From: "Rishik-Y" <Rishik-Y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Showing "No space left on device" even though clearly having enough space
Date: Sat, 18 Jan 2025 11:29:30 +0000
Message-ID: <368739.c2599679513@nixpkgs.nixlore.dev>
In-Reply-To: <368739@nixpkgs.nixlore.dev>
References: <368739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368739#issuecomment-2599679513
X-GitHub-Login: Rishik-Y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi!
It seems i am back to this issue again
`error: filesystem error: cannot create hard link: No space left on device [/nix/store/.links/13xpdyd11hnv5lny975qsa68fxk9h6phgd8fjkr8s0x91srchfkb] [/nix/store/.tmp-link-3253-1442534219]`

or 

`error: opening file '/nix/store/a4hcaixdk3nwjdfxghnx53jhpimxqw08-zig-hook.drv': No space left on device`

even tho here its showing

```
df -h
Filesystem                      Size  Used Avail Use% Mounted on
devtmpfs                        769M     0  769M   0% /dev
tmpfs                           7.6G  332K  7.6G   1% /dev/shm
tmpfs                           3.8G  5.9M  3.8G   1% /run
/dev/dm-1                      1001M   14M  920M   2% /
/dev/mapper/nixos-lv_nixos_nix   18G   16G  2.9G  85% /nix
/dev/dm-2                       4.9G   61M  4.6G   2% /var
efivarfs                        128K   44K   80K  36% /sys/firmware/efi/efivars
tmpfs                           1.0M     0  1.0M   0% /run/credentials/systemd-journald.service
tmpfs                           1.0M     0  1.0M   0% /run/credentials/systemd-tmpfiles-setup-dev-early.service
tmpfs                           1.0M     0  1.0M   0% /run/credentials/systemd-sysctl.service
tmpfs                           1.0M     0  1.0M   0% /run/credentials/systemd-tmpfiles-setup-dev.service
tmpfs                           1.0M     0  1.0M   0% /run/credentials/systemd-vconsole-setup.service
tmpfs                           7.6G  1.2M  7.6G   1% /run/wrappers
/dev/mapper/nixos-lv_nixos_tmp   10G   15M  9.5G   1% /tmp
/dev/nvme0n1p2                  511M   47M  465M  10% /boot
/dev/nvme0n1p5                   60G   54G  4.4G  93% /home
tmpfs                           1.0M     0  1.0M   0% /run/credentials/systemd-tmpfiles-setup.service
tmpfs                           1.0M     0  1.0M   0% /run/credentials/getty@tty1.service
tmpfs                           1.6G   36K  1.6G   1% /run/user/1000
```

I am now genuinely confused
since i clearly have more than 10% and also around 3 Gb left as well in my /nix
and tmp is also almost empty!

Am i doing something wrong again?
this is my lsblk now

```
nvme0n1                   259:0    0 476.9G  0 disk 
├─nvme0n1p1               259:1    0   125G  0 part 
├─nvme0n1p2               259:2    0   512M  0 part /boot
├─nvme0n1p3               259:3    0  79.3G  0 part 
├─nvme0n1p4               259:4    0    22G  0 part 
├─nvme0n1p5               259:5    0  59.2G  0 part /home
├─nvme0n1p6               259:6    0    22G  0 part 
│ ├─nixos-lv_nixos_nix    254:0    0    18G  0 lvm  /nix/store
│ │                                                 /nix
│ └─nixos-lv_nixos_others 254:1    0     1G  0 lvm  /
├─nvme0n1p7               259:7    0  52.3G  0 part 
├─nvme0n1p8               259:8    0  19.9G  0 part 
│ ├─nixos-lv_nixos_var    254:2    0     5G  0 lvm  /var
│ └─nixos-lv_nixos_tmp    254:3    0    10G  0 lvm  /tmp
└─nvme0n1p9               259:9    0  59.6G  0 part 
```

I use btrfs only in /nix and /tmp (also /home)
