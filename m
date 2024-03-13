From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apptainer: 1.2.5 -> 1.3.0
Date: Wed, 13 Mar 2024 15:52:04 +0000
Message-ID: <295632.c1994750886@nixpkgs.nixlore.dev>
In-Reply-To: <295632@nixpkgs.nixlore.dev>
References: <295632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295632#issuecomment-1994750886
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`apptainer.tests` builds fine on `x86_64-linux` but fails on `aarch64-linux` with:
```
Formatting '/nix/store/8n13anj6czhs9z4lkrmnymg7alb7fvyp-apptainer-image-hello-cowsay.img/disk-image.qcow2', fmt=qcow2 cluster_size=65536 extended_l2=off compression_type=zlib size=1>
loading kernel modules...
cat: can't open '/nix/store/jfhgjmjql2c583xrfifk3iidklbiapbl-linux-6.6.21-shrunk/insmod-list': No such file or directory
mounting Nix store...
mounting host's temporary directory...
starting stage 2 (/nix/store/fr2j5z16r322fgp4m43lvbfrsn2ajy1z-vm-run-stage2)
mke2fs 1.47.0 (5-Feb-2023)
Discarding device blocks: done
Creating filesystem with 262144 4k blocks and 65536 inodes
Filesystem UUID: 24e59101-451b-4655-9da0-b9104c691ff7
Superblock backups stored on blocks:
        32768, 98304, 163840, 229376

Allocating group tables: done
Writing inode tables: done
Creating journal (8192 blocks): done
Writing superblocks and filesystem accounting information: done

cp: cannot access '/nix/store/pd4vh1jf8yqmb4gpxynjg28phc1h918i-hello-2.12.1': Cannot allocate memory
[    5.107127] reboot: Power down
```
