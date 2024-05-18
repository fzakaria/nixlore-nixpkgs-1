From: "luftmensch-luftmensch" <luftmensch-luftmensch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_dwarfs:_0.7.5_=E2=86=92_0.9.9?=
Date: Sat, 18 May 2024 13:11:02 +0000
Message-ID: <312656.c2118821865@nixpkgs.nixlore.dev>
In-Reply-To: <312656@nixpkgs.nixlore.dev>
References: <312656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312656#issuecomment-2118821865
X-GitHub-Login: luftmensch-luftmensch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
> nix build .#dwarfs
> tree result/
 result
├──  bin
│  ├──  dwarfs
│  ├──  dwarfsbench
│  ├──  dwarfsck
│  ├──  dwarfsextract
│  ├──  mkdwarfs
│  └──  mount.dwarfs -> dwarfs
├──  sbin -> bin
└──  share
   └──  man
      ├──  man1
      │  ├──  dwarfs.1.gz
      │  ├──  dwarfsck.1.gz
      │  ├──  dwarfsextract.1.gz
      │  └──  mkdwarfs.1.gz
      └──  man5
         └──  dwarfs-format.5.gz
```
```
./result/bin/dwarfs --help                                                                                                                                       0.015s 
     ___                  ___ ___
    |   \__ __ ____ _ _ _| __/ __|         Deduplicating Warp-speed
    | |) \ V  V / _` | '_| _|\__ \      Advanced Read-only File System
    |___/ \_/\_/\__,_|_| |_| |___/         by Marcus Holland-Moritz

dwarfs (v0.9.9, fuse version 35)
built on x86_64, Linux-6.1.90, GNU 13.2.0

usage: dwarfs <image> <mountpoint> [options]

DWARFS options:
    -o cachesize=SIZE      set size of block cache (512M)
    -o workers=NUM         number of worker threads (2)
    -o mlock=NAME          mlock mode: (none), try, must
    -o decratio=NUM        ratio for full decompression (0.8)
    -o offset=NUM|auto     filesystem image offset in bytes (0)
    -o enable_nlink        show correct hardlink numbers
    -o readonly            show read-only file system
    -o (no_)cache_image    (don't) keep image in kernel cache
    -o (no_)cache_files    (don't) keep files in kernel cache
    -o debuglevel=NAME     error, warn, info, debug, trace
    -o tidy_strategy=NAME  (none)|time|swap
    -o tidy_interval=TIME  interval for cache tidying (5m)
    -o tidy_max_age=TIME   tidy blocks after this time (10m)
    -o perfmon=name[,...]  enable performance monitor

FUSE options:
    -h   --help            print help
    -V   --version         print version
    -d   -o debug          enable debug output (implies -f)
    -f                     foreground operation
    -s                     disable multi-threaded operation
    -o clone_fd            use separate fuse device fd for each thread
                           (may improve performance)
    -o max_idle_threads    the maximum number of idle worker threads
                           allowed (default: -1)
    -o max_threads         the maximum number of worker threads
                           allowed (default: 10)
```
