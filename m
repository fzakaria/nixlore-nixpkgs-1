From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/virtualisation: remove brightbox image builder
Date: Wed, 29 May 2024 09:45:07 +0000
Message-ID: <315576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315576
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be a custom NixOS builder that's not been touched for 6 years and doesn't actually build at all due to seemingly some kind of udev behaviour change. It reimplements a bunch of NixOS reinstallation logic that seems to be quite outdated, and it certainly isn't CI'd.

Ping @rbvermaa as the original author.

Failure log:
```
WARNING: Image format was not specified for '/nix/store/m5y88697kxiqdd4vwa660zlp2m023v3a-brightbox-image/nixos-image-24.05pre-git-x86_64-linux.ra>
         Automatically detecting the format is dangerous for raw images, write operations on block 0 will be restricted.
         Specify the 'raw' format explicitly to remove the restrictions.
SeaBIOS (version rel-1.16.3-0-ga6ed6b701f0a-prebuilt.qemu.org)

iPXE (http://ipxe.org) 00:03.0 CA00 PCI2.10 PnP PMM+1EFD0CF0+1EF30CF0 CA00
Press Ctrl-B to configure iPXE (PCI 00:03.0)...^M

Booting from ROM...
Probing EDD (edd=off to disable)... oloading kernel modules...
mounting Nix store...
mounting host's temporary directory...
starting stage 2 (/nix/store/2y16j5gvy0d552alr25x4pyvqr970abk-vm-run-stage2)
Model: Virtio Block Device (virtblk)
Disk /dev/vda: 21.5GB
Sector size (logical/physical): 512B/512B
Partition Table: msdos
Disk Flags:
^M
Number  Start   End     Size    Type     File system  Flags
 1      1049kB  20.0GB  20.0GB  primary
^M
mknod: /dev/vda1: File exists
[    1.674243] reboot: Power down
```
I considered deleting the mknod thing that is broken, which led to this result on a trivial config that doesn't enable anything in particular:
```
brightbox-image> WARNING: Image format was not specified for '/nix/store/abgv82r78j3paph6ifcxsmshsx9lrfzv-brightbox-image/nixos-image-24.05pre-gi.
brightbox-image>          Automatically detecting the format is dangerous for raw images, write operations on block 0 will be restricted.
brightbox-image>          Specify the 'raw' format explicitly to remove the restrictions.
brightbox-image> cSeaBIOS (version rel-1.16.3-0-ga6ed6b701f0a-prebuilt.qemu.org)
brightbox-image> iPXE (http://ipxe.org) 00:03.0 CA00 PCI2.10 PnP PMM+1EFD0CF0+1EF30CF0 CA00
brightbox-image> Booting from ROM...
brightbox-image> Probing EDD (edd=off to disable)... ocloading kernel modules...
brightbox-image> mounting Nix store...
brightbox-image> mounting host's temporary directory...
brightbox-image> starting stage 2 (/nix/store/2y16j5gvy0d552alr25x4pyvqr970abk-vm-run-stage2)
brightbox-image> Model: Virtio Block Device (virtblk)
brightbox-image> Disk /dev/vda: 21.5GB
brightbox-image> Sector size (logical/physical): 512B/512B
brightbox-image> Partition Table: msdos
brightbox-image> Disk Flags:
brightbox-image> Number  Start   End     Size    Type     File system  Flags
brightbox-image>  1      1049kB  20.0GB  20.0GB  primary
brightbox-image> mke2fs 1.47.0 (5-Feb-2023)
brightbox-image> Discarding device blocks: done
brightbox-image> Creating filesystem with 4882432 4k blocks and 1220608 inodes
brightbox-image> Filesystem UUID: e1072d7b-9ecd-4e29-ab1c-31a03d508711
brightbox-image> Superblock backups stored on blocks:
brightbox-image>        32768, 98304, 163840, 229376, 294912, 819200, 884736, 1605632, 2654208,
brightbox-image>        4096000
brightbox-image> Allocating group tables: done
brightbox-image> Writing inode tables: done
brightbox-image> Creating journal (32768 blocks): done
brightbox-image> Writing superblocks and filesystem accounting information: done
brightbox-image> tune2fs 1.47.0 (5-Feb-2023)
brightbox-image> Setting maximal mount count to -1
brightbox-image> Setting interval between checks to 0 seconds
brightbox-image> copying everything (will take a while)...
brightbox-image> cp: cannot access '/nix/store/fngs03y9m8zh8vfk69ra8qdvaql07hgd-perl-5.38.2/lib/perl5/5.38.2/Unicode/Collate/CJK': Cannot allocaty
brightbox-image> cp: cannot access '/nix/store/fngs03y9m8zh8vfk69ra8qdvaql07hgd-perl-5.38.2/lib/perl5/5.38.2/Unicode/Collate/Locale': Cannot alloy
brightbox-image> cp: cannot access '/nix/store/fngs03y9m8zh8vfk69ra8qdvaql07hgd-perl-5.38.2/lib/perl5/5.38.2/overload': Cannot allocate memory
brightbox-image> cp: cannot access '/nix/store/fngs03y9m8zh8vfk69ra8qdvaql07hgd-perl-5.38.2/lib/perl5/5.38.2/pod': Cannot allocate memory
brightbox-image> cp: cannot access '/nix/store/fngs03y9m8zh8vfk69ra8qdvaql07hgd-perl-5.38.2/lib/perl5/5.38.2/unicore': Cannot allocate memory
brightbox-image> cp: cannot access '/nix/store/fngs03y9m8zh8vfk69ra8qdvaql07hgd-perl-5.38.2/lib/perl5/5.38.2/version': Cannot allocate memory
brightbox-image> cp: cannot access '/nix/store/fngs03y9m8zh8vfk69ra8qdvaql07hgd-perl-5.38.2/lib/perl5/5.38.2/warnings': Cannot allocate memory
brightbox-image> cp: cannot access '/nix/store/fngs03y9m8zh8vfk69ra8qdvaql07hgd-perl-5.38.2/lib/perl5/5.38.2/x86_64-linux-thread-multi': Cannot ay
brightbox-image> cp: cannot access '/nix/store/fngs03y9m8zh8vfk69ra8qdvaql07hgd-perl-5.38.2/lib/perl5/site_perl': Cannot allocate memory
```
After seeing this result, I am just going to remove it since it's bitrotted. Clearly nobody can be relying on it because it doesn't build at all in a way that implies it has probably been broken for years. I am pretty sure another cloud provider's image builder can be used if you want to do brightbox, this one definitely doesn't look at all special.

## Description of changes

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) (or backporting [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) and [24.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/315576
base-commit: 12f94650676ad7ee0a953134edb135a24f20604a
