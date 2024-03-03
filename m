From: "pitkling" <pitkling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vm build via linux-builder vm sometimes fails on macOS when copying files to nix-store-image
Date: Sun, 03 Mar 2024 19:25:05 +0000
Message-ID: <292737.c1975271466@nixpkgs.nixlore.dev>
In-Reply-To: <292737@nixpkgs.nixlore.dev>
References: <292737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292737#issuecomment-1975271466
X-GitHub-Login: pitkling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @roberth for the hint to `nixes/lib/make-disk-image.nix`. Unfortunately, after some investigating it seems that's not the case (if I'm not overlooking something…).

To check whether it's a too small estimate of the disk image, I tried to keep the build product in order to inspect it. However, `--keep-failed` seems [not to work with remote builders](https://github.com/NixOS/nix/issues/9338). Instead, I adapted the flake slightly by exchanging the line `virtualisation.host.pkgs = nixpkgs.legacyPackages."${system}-darwin";` for `virtualisation.host.pkgs = nixpkgs.legacyPackages."${system}-linux";` and copied the flake via ssh onto my remote builder. I then build a vm image directly on the builder via `nix build ./#linux-builder.config.system.build.vm --keep-failed`.

This fails with the same error message (`ERROR: cptofs failed. diskSize might be too small for closure.`). The temporary build directory contains the following:
```
[builder@nixos:/tmp/nix-build-nix-store-image.drv-0]$ ls -lh
total 2.1G
-rw-r--r-- 1 nixbld1 nixbld 4.1K Mar  3 10:53 env-vars
-rw-r--r-- 1 nixbld1 nixbld 3.7G Mar  3 10:57 nixos.raw
drwxr-xr-x 4 nixbld1 nixbld 4.0K Mar  3 10:53 root
drwxr-xr-x 6 nixbld1 nixbld 4.0K Mar  3 10:53 state
```
If I understand the code in [`nixos/lib/make-disk-image.nix`](https://github.com/NixOS/nixpkgs/blob/c981cb00dd1a78970addf91aa8c381a8c45fddb4/nixos/lib/make-disk-image.nix#L517-L521) correctly, the failing call to `cptofs` tries to copy the content of `root/nix/store` onto the disk image `nixos.raw`, which at that moment should be empty and have size roughly 3.5 GB. Checking the size of `root/nix/store` via `du -hs` gives
```
[builder@nixos:/tmp/nix-build-nix-store-image.drv-0]$ du -hs root/nix/store
2.0G	root/nix/store
```
So it should easily fit. Just to be sure I mounted the raw image `nixos.raw` and checked its free capacity via `df -h`:
```
[builder@nixos:/tmp/nix-build-nix-store-image.drv-0]$ df -h
Filesystem                    Size  Used Avail Use% Mounted on
devtmpfs                      149M     0  149M   0% /dev
tmpfs                         1.5G     0  1.5G   0% /dev/shm
tmpfs                         742M  6.4M  736M   1% /run
tmpfs                         1.5G  2.5M  1.5G   1% /run/wrappers
/dev/disk/by-label/nixos       20G  7.8G   11G  42% /
certs                         461G  436G   25G  95% /etc/ssl/certs
/dev/disk/by-label/nix-store  1.3G  917M  247M  79% /nix/.ro-store
shared                        461G  436G   25G  95% /tmp/shared
xchg                          461G  436G   25G  95% /tmp/xchg
keys                          461G  436G   25G  95% /var/keys
overlay                        20G  7.8G   11G  42% /nix/store
tmpfs                         297M  4.0K  297M   1% /run/user/1000
/dev/loop0                    3.5G  2.0G  1.4G  59% /home/builder/mnt-tmp
```
The last entry is for the `nixos.raw` image. So at the moment the build fails, the image has still more than 40% free space. Also, again this shows that the builder's disk image (5th entry, for `/dev/disk/by-label/nixos`) itself also still has plenty of capacity left.

Am I overlooking something? What else could cause the failure? Not sure whether it helps, but here's also the output of `tune2fs -l` for the `nixos.raw` image:
```
[builder@nixos:/tmp/nix-build-nix-store-image.drv-0]$ tune2fs -l nixos.raw 
tune2fs 1.47.0 (5-Feb-2023)
Filesystem volume name:   nix-store
Last mounted on:          /mnt/0000fe00
Filesystem UUID:          287cfdab-a4fe-48fb-9e77-d9dd303c6c37
Filesystem magic number:  0xEF53
Filesystem revision #:    1 (dynamic)
Filesystem features:      has_journal ext_attr resize_inode dir_index filetype needs_recovery extent 64bit flex_bg sparse_super large_file huge_file dir_nlink extra_isize metadata_csum
Filesystem flags:         unsigned_directory_hash 
Default mount options:    user_xattr acl
Filesystem state:         clean
Errors behavior:          Continue
Filesystem OS type:       Linux
Inode count:              238560
Block count:              952576
Reserved block count:     47628
Overhead clusters:        35090
Free blocks:              412136
Free inodes:              0
First block:              0
Block size:               4096
Fragment size:            4096
Group descriptor size:    64
Reserved GDT blocks:      465
Blocks per group:         32768
Fragments per group:      32768
Inodes per group:         7952
Inode blocks per group:   497
Flex block group size:    16
Filesystem created:       Sun Mar  3 10:53:31 2024
Last mount time:          Sun Mar  3 10:57:11 2024
Last write time:          Sun Mar  3 10:57:11 2024
Mount count:              2
Maximum mount count:      -1
Last checked:             Sun Mar  3 10:53:31 2024
Check interval:           0 (<none>)
Lifetime writes:          2465 MB
Reserved blocks uid:      0 (user root)
Reserved blocks gid:      0 (group root)
First inode:              11
Inode size:	        256
Required extra isize:     32
Desired extra isize:      32
Journal inode:            8
Default directory hash:   half_md4
Directory Hash Seed:      4b5b9340-0387-45d4-a359-1ee21fc7afb1
Journal backup:           inode blocks
Checksum type:            crc32c
Checksum:                 0x716951f8
```
