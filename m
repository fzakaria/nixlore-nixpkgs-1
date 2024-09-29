From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] xen: nuke, move to by-name.
Date: Sun, 29 Sep 2024 04:17:46 +0000
Message-ID: <345192.c2381100667@nixpkgs.nixlore.dev>
In-Reply-To: <345192@nixpkgs.nixlore.dev>
References: <345192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345192#issuecomment-2381100667
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Got an OCaml-related build failure with 4.18. Looks like we'll still have to pin it after all.
```console
File "disk.ml", line 33, characters 10-24:
33 |   let c = Char.lowercase c in
               ^^^^^^^^^^^^^^
Error: Unbound value Char.lowercase
make[6]: *** [/build/xen-bd51e57/tools/ocaml/xenstored/../Makefile.rules:31: disk.cmx] Error 2
make[6]: Leaving directory '/build/xen-bd51e57/tools/ocaml/xenstored'
make[5]: *** [/build/xen-bd51e57/tools/ocaml/../../tools/Rules.mk:204: subdir-install-xenstored] Error 2
make[5]: Leaving directory '/build/xen-bd51e57/tools/ocaml'
make[4]: *** [/build/xen-bd51e57/tools/ocaml/../../tools/Rules.mk:199: subdirs-install] Error 2
make[4]: Leaving directory '/build/xen-bd51e57/tools/ocaml'
make[3]: *** [/build/xen-bd51e57/tools/../tools/Rules.mk:204: subdir-install-ocaml] Error 2
make[3]: Leaving directory '/build/xen-bd51e57/tools'
make[2]: *** [/build/xen-bd51e57/tools/../tools/Rules.mk:199: subdirs-install] Error 2
make[2]: Leaving directory '/build/xen-bd51e57/tools'
make[1]: *** [Makefile:64: install] Error 2
make[1]: Leaving directory '/build/xen-bd51e57/tools'
make: *** [Makefile:147: install-tools] Error 2
```
---

Result of `nixpkgs-review pr 345192` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- qubes-core-vchan-xen

  1 package blacklisted:

- nixos-install-tools

  13 packages failed to build:

- qemu_xen_4_18
- qemu_xen_4_18.debug
- qemu_xen_4_18.ga
- xen_4_18
- xen_4_18-slim
- xen_4_18-slim.boot
- xen_4_18-slim.dev
- xen_4_18-slim.doc
- xen_4_18-slim.man
- xen_4_18.boot
- xen_4_18.dev
- xen_4_18.doc
- xen_4_18.man

  58 packages built:

- appvm
- collectd
- diffoscope
- diffoscope.dist
- diffoscope.man
- docker-machine-kvm2
- gnome-boxes
- guestfs-tools
- htcondor
- libguestfs
- libguestfs-with-appliance
- librenms
- libvirt
- libvirt-glib
- libvirt-glib.dev
- libvirt-glib.devdoc
- libvmi
- libvmi.dev
- libvmi.lib
- mgmt
- minikube
- multipass
- ocamlPackages.ocaml_libvirt
- perl536Packages.SysVirt
- perl536Packages.SysVirt.devdoc
- perl538Packages.SysVirt
- perl538Packages.SysVirt.devdoc
- python311Packages.guestfs
- python311Packages.guestfs.dist
- python311Packages.libvirt
- python311Packages.libvirt.dist
- python312Packages.guestfs
- python312Packages.guestfs.dist
- python312Packages.libvirt
- python312Packages.libvirt.dist
- qemu_xen
- qemu_xen.debug
- qemu_xen.ga
- rubyPackages.ruby-libvirt
- rubyPackages_3_1.ruby-libvirt
- rubyPackages_3_2.ruby-libvirt
- vagrant
- virt-manager
- virt-manager-qt
- virt-manager.dist
- virt-top
- virt-viewer
- xen (xen_4_19)
- xen-guest-agent
- xen-slim (xen_4_19-slim)
- xen-slim.boot (xen_4_19-slim.boot)
- xen-slim.dev (xen_4_19-slim.dev)
- xen-slim.doc (xen_4_19-slim.doc)
- xen-slim.man (xen_4_19-slim.man)
- xen.boot (xen_4_19.boot)
- xen.dev (xen_4_19.dev)
- xen.doc (xen_4_19.doc)
- xen.man (xen_4_19.man)
