From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] singularity: 4.1.1 -> 4.1.2
Date: Wed, 06 Mar 2024 20:53:43 +0000
Message-ID: <293787.c1981762229@nixpkgs.nixlore.dev>
In-Reply-To: <293787@nixpkgs.nixlore.dev>
References: <293787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293787#issuecomment-1981762229
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `singularity.tests` builds fine on `x86_64-linux` and fails on `aarch64-linux` with:
> 
> ```
> copying path '/nix/store/hs7qmvrbc3ss24n72iff88lks0m8hhaw-singularity-ce-4.1.1' from 'https://cache.nixos.org'...
> Formatting '/nix/store/h7drmdg3xi4ghi8fb59nfkwcvlsrfksd-singularity-image-hello-cowsay.img/disk-image.qcow2', fmt=qcow2 cluster_size=65536 extended_l2=off compression_type=zlib size>
> loading kernel modules...
> cat: can't open '/nix/store/fa19n6l32ig6bfpbawkjifpavhx8qlbx-linux-6.6.19-shrunk/insmod-list': No such file or directory
> mounting Nix store...
> mounting host's temporary directory...
> starting stage 2 (/nix/store/m3rysrzam7kj4ayr47d2p5wvm3w50746-vm-run-stage2)
> mke2fs 1.47.0 (5-Feb-2023)
> Discarding device blocks: done                            
> Creating filesystem with 262144 4k blocks and 65536 inodes
> Filesystem UUID: 18de6b07-a2ec-4e5b-a076-cbc4a2b15717
> Superblock backups stored on blocks: 
>         32768, 98304, 163840, 229376
> 
> Allocating group tables: done                            
> Writing inode tables: done                            
> Creating journal (8192 blocks): done
> Writing superblocks and filesystem accounting information: done
> 
> cp: cannot access '/nix/store/hr97rbiw87wl5ya46p3h5p1s5rx712bv-gcc-13.2.0-lib/share': Cannot allocate memory
> [    5.081342] reboot: Power down
> ```
> 
> It is not a regression as the same behavior happens on `master`.

Can we mark it as broken for that arch?
