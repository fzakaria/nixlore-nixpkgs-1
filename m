From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] smartmontools: build with systemdLibs on linux
Date: Mon, 16 Sep 2024 21:36:27 +0000
Message-ID: <342407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342407
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Enables better integration with systemd on linux.

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  11 packages marked as broken and skipped:

- linuxKernel.packages.linux_6_10.zfs_2_1
- linuxKernel.packages.linux_6_11.zfs
- linuxKernel.packages.linux_6_11.zfs_2_1
- linuxKernel.packages.linux_6_11.zfs_unstable
- linuxKernel.packages.linux_latest_libre.zfs
- linuxKernel.packages.linux_latest_libre.zfs_2_1
- linuxKernel.packages.linux_latest_libre.zfs_unstable
- linuxKernel.packages.linux_lqx.zfs_2_1
- linuxKernel.packages.linux_xanmod_latest.zfs_2_1
- linuxKernel.packages.linux_xanmod_stable.zfs_2_1
- linuxKernel.packages.linux_zen.zfs_2_1

  1 package blacklisted:

- nixos-install-tools

  3 packages failed to build:

- quickgui
- quickgui.debug
- quickgui.pubcache

  138 packages built:

- appvm
- booster
- ceph
- ceph-client
- ceph-csi
- ceph.dev
- ceph.doc
- libceph (ceph.lib ,libceph.dev ,libceph.doc ,libceph.lib ,libceph.man)
- ceph.man
- check_smartmon
- check_zfs
- collectd
- diffoscope
- diffoscope.dist
- diffoscope.man
- disko
- docker-machine-kvm2
- easysnap
- facter
- gnome-boxes
- gnomeExtensions.freon
- gsmartcontrol
- guestfs-tools
- hddfancontrol
- hddfancontrol.dist
- htcondor
- hw-probe
- kdePackages.kpmcore
- kdePackages.kpmcore.debug
- kdePackages.kpmcore.dev
- kdePackages.kpmcore.devtools
- kdePackages.partitionmanager
- kdePackages.partitionmanager.debug
- kdePackages.partitionmanager.dev
- kdePackages.partitionmanager.devtools
- kdePackages.plasma-disks
- kdePackages.plasma-disks.debug
- kdePackages.plasma-disks.dev
- kdePackages.plasma-disks.devtools
- libguestfs
- libguestfs-with-appliance
- librenms
- libsForQt5.kinfocenter
- libsForQt5.partitionmanager
- libvirt
- libvirt-glib
- libvirt-glib.dev
- libvirt-glib.devdoc
- libvmi
- libvmi.dev
- libvmi.lib
- linuxKernel.packages.linux_4_19.zfs (linuxKernel.packages.linux_4_19.zfs_unstable)
- linuxKernel.packages.linux_4_19.zfs_2_1
- linuxKernel.packages.linux_4_19_hardened.zfs (linuxKernel.packages.linux_4_19_hardened.zfs_unstable)
- linuxKernel.packages.linux_4_19_hardened.zfs_2_1
- linuxKernel.packages.linux_5_10.zfs (linuxKernel.packages.linux_5_10.zfs_unstable)
- linuxKernel.packages.linux_5_10.zfs_2_1
- linuxKernel.packages.linux_5_10_hardened.zfs (linuxKernel.packages.linux_5_10_hardened.zfs_unstable)
- linuxKernel.packages.linux_5_10_hardened.zfs_2_1
- linuxKernel.packages.linux_5_15.zfs (linuxKernel.packages.linux_5_15.zfs_unstable)
- linuxKernel.packages.linux_5_15.zfs_2_1
- linuxKernel.packages.linux_5_15_hardened.zfs (linuxKernel.packages.linux_5_15_hardened.zfs_unstable)
- linuxKernel.packages.linux_5_15_hardened.zfs_2_1
- linuxKernel.packages.linux_5_4.zfs (linuxKernel.packages.linux_5_4.zfs_unstable)
- linuxKernel.packages.linux_5_4.zfs_2_1
- linuxKernel.packages.linux_5_4_hardened.zfs (linuxKernel.packages.linux_5_4_hardened.zfs_unstable)
- linuxKernel.packages.linux_5_4_hardened.zfs_2_1
- linuxKernel.packages.linux_6_1.zfs (linuxKernel.packages.linux_6_1.zfs_unstable)
- linuxKernel.packages.linux_6_1.zfs_2_1
- linuxKernel.packages.linux_6_10.zfs (linuxKernel.packages.linux_6_10.zfs_unstable)
- linuxKernel.packages.linux_6_1_hardened.zfs (linuxKernel.packages.linux_6_1_hardened.zfs_unstable)
- linuxKernel.packages.linux_6_1_hardened.zfs_2_1
- linuxKernel.packages.linux_6_6.zfs (linuxKernel.packages.linux_6_6.zfs_unstable)
- linuxKernel.packages.linux_6_6.zfs_2_1
- linuxKernel.packages.linux_hardened.zfs (linuxKernel.packages.linux_6_6_hardened.zfs ,linuxKernel.packages.linux_hardened.zfs_unstable)
- linuxKernel.packages.linux_hardened.zfs_2_1 (linuxKernel.packages.linux_6_6_hardened.zfs_2_1)
- linuxKernel.packages.linux_libre.zfs (linuxKernel.packages.linux_libre.zfs_unstable)
- linuxKernel.packages.linux_libre.zfs_2_1
- linuxKernel.packages.linux_lqx.zfs (linuxKernel.packages.linux_lqx.zfs_unstable)
- linuxKernel.packages.linux_xanmod.zfs (linuxKernel.packages.linux_xanmod.zfs_unstable)
- linuxKernel.packages.linux_xanmod.zfs_2_1
- linuxKernel.packages.linux_xanmod_latest.zfs (linuxKernel.packages.linux_xanmod_latest.zfs_unstable ,linuxKernel.packages.linux_xanmod_stable.zfs ,linuxKernel.packages.linux_xanmod_stable.zfs_unstable)
- linuxKernel.packages.linux_zen.zfs (linuxKernel.packages.linux_zen.zfs_unstable)
- mgmt
- minikube
- multipass
- nwipe
- ocamlPackages.ocaml_libvirt
- perl536Packages.SysVirt
- perl536Packages.SysVirt.devdoc
- perl538Packages.SysVirt
- perl538Packages.SysVirt.devdoc
- prometheus-smartctl-exporter
- python311Packages.guestfs
- python311Packages.guestfs.dist
- python311Packages.libvirt
- python311Packages.libvirt.dist
- python311Packages.py-libzfs
- python311Packages.py-libzfs.dist
- python311Packages.pysmart
- python311Packages.pysmart.dist
- python312Packages.guestfs
- python312Packages.guestfs.dist
- python312Packages.libvirt
- python312Packages.libvirt.dist
- python312Packages.py-libzfs
- python312Packages.py-libzfs.dist
- python312Packages.pysmart
- python312Packages.pysmart.dist
- qdiskinfo
- qemu_full
- qemu_full.debug
- qemu_full.ga
- quickemu
- rubyPackages.ruby-libvirt
- rubyPackages_3_1.ruby-libvirt
- rubyPackages_3_2.ruby-libvirt
- samba4Full
- samba4Full.dev
- samba4Full.man
- sanoid
- scrutiny-collector
- smartmontools
- snapraid
- tlp
- vagrant
- virt-manager
- virt-manager-qt
- virt-manager.dist
- virt-top
- virt-viewer
- zfs (zfs_unstable)
- zfs.dev (zfs_unstable.dev)
- zfs_2_1
- zfs_2_1.dev
- zfstools
- zpool-auto-expand-partitions
- zxfer

## Things done

- Built on platform(s)
  - [X] x86_64-linux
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
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [X] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) (or backporting [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) and [24.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/342407
base-commit: d43d78b0b0fe6124c8ac77ee515cff54118cb0bf
