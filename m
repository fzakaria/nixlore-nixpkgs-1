From: "tnias" <tnias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nfs-utils,rpcbind: enable PIE hardening
Date: Thu, 29 May 2025 00:51:22 +0000
Message-ID: <411916.c2917931941@nixpkgs.nixlore.dev>
In-Reply-To: <411916@nixpkgs.nixlore.dev>
References: <411916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411916#issuecomment-2917931941
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 411916`
Commit: `a2ae710f93d4afe417b2ad12ca105cfdbeb5dc5b`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- htcondor

  :x: 2 packages failed to build:

- python312Packages.py-libzfs
- python312Packages.py-libzfs.dist

  :white_check_mark: 97 packages built:

- appvm
- autofs5
- booster
- ceph
- ceph-client
- ceph-csi
- ceph.dev
- ceph.doc
- libceph (ceph.lib, libceph.dev, libceph.doc, libceph.lib, libceph.man)
- ceph.man
- collectd
- diffoscope
- diffoscope.dist
- diffoscope.man
- docker-machine-kvm2
- easysnap
- facter
- fdroidserver
- fdroidserver.dist
- freeipa
- gnome-boxes
- guestfs-tools
- kdePackages.kpmcore
- kdePackages.kpmcore.debug
- kdePackages.kpmcore.dev
- kdePackages.kpmcore.devtools
- kdePackages.partitionmanager
- kdePackages.partitionmanager.debug
- kdePackages.partitionmanager.dev
- kdePackages.partitionmanager.devtools
- libguestfs
- libguestfs-with-appliance
- libguestfs-with-appliance.guestfsd
- libguestfs.guestfsd
- librenms
- libsForQt5.partitionmanager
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
- nagiosPlugins.check_zfs
- nfs-ganesha
- nfs-ganesha.man
- nfs-ganesha.tools
- nfs-utils
- nfs-utils.dev
- nfs-utils.lib
- nfs-utils.man
- ocamlPackages.ocaml_libvirt
- perl538Packages.SysVirt
- perl538Packages.SysVirt.devdoc
- perl540Packages.SysVirt
- perl540Packages.SysVirt.devdoc
- podman-bootc
- prometheus-libvirt-exporter
- python312Packages.guestfs
- python312Packages.guestfs.dist
- python312Packages.libvirt
- python312Packages.libvirt.dist
- python313Packages.libvirt
- python313Packages.libvirt.dist
- qemu_full
- qemu_full.debug
- qemu_full.doc
- qemu_full.ga
- rpcbind
- rubyPackages.ruby-libvirt
- rubyPackages_3_1.ruby-libvirt
- rubyPackages_3_2.ruby-libvirt
- rubyPackages_3_4.ruby-libvirt
- samba4Full
- samba4Full.dev
- samba4Full.man
- sanoid
- sssd
- vagrant
- virt-manager
- virt-manager-qt
- virt-top
- virt-v2v
- virt-viewer
- virtnbdbackup
- virtnbdbackup.dist
- ypbind-mt
- zfs (zfs_unstable)
- zfs.dev (zfs_unstable.dev)
- zfs_2_2
- zfs_2_2.dev
- zfstools
- zpool-auto-expand-partitions
- zxfer

---

Error logs: `x86_64-linux`

python312Packages.py-libzfs
<pre>libzfs.c:96707:9: note: in expansion of macro ‘CYTHON_FALLTHROUGH’
96707 |         CYTHON_FALLTHROUGH;
      |         ^~~~~~~~~~~~~~~~~~
<command-line>: warning: statement with no effect [8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value8;;]
libzfs.c:96709:9: note: in expansion of macro ‘CYTHON_FALLTHROUGH’
96709 |         CYTHON_FALLTHROUGH;
      |         ^~~~~~~~~~~~~~~~~~
<command-line>: warning: statement with no effect [8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value8;;]
libzfs.c:96711:9: note: in expansion of macro ‘CYTHON_FALLTHROUGH’
96711 |         CYTHON_FALLTHROUGH;
      |         ^~~~~~~~~~~~~~~~~~
<command-line>: warning: statement with no effect [8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value8;;]
libzfs.c:96720:9: note: in expansion of macro ‘CYTHON_FALLTHROUGH’
96720 |         CYTHON_FALLTHROUGH;
      |         ^~~~~~~~~~~~~~~~~~
<command-line>: warning: statement with no effect [8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value8;;]
libzfs.c:96726:9: note: in expansion of macro ‘CYTHON_FALLTHROUGH’
96726 |         CYTHON_FALLTHROUGH;
      |         ^~~~~~~~~~~~~~~~~~
error: command '/nix/store/0fsnicvfpf55nkza12cjnad0w84d6ba7-gcc-wrapper-14.2.1.20250322/bin/gcc' failed with exit code 1</pre>
**EXTRA NOTE BY AUTHOR**: This is only the last few lines. actual error message:
<pre>
python3.12-py-libzfs> libzfs.c: In function ‘__pyx_f_6libzfs_6NVList___get_value’:
python3.12-py-libzfs> libzfs.c:6455:47: error: passing argument 2 of ‘nvpair_value_string’ from incompatible pointer type [8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wincompatible
-pointer-types-Wincompatible-pointer-types8;;]
python3.12-py-libzfs>  6455 |     (void)(nvpair_value_string(__pyx_v_pair, (&__pyx_v_cstr)));
python3.12-py-libzfs>       |                                              ~^~~~~~~~~~~~~~
python3.12-py-libzfs>       |                                               |
python3.12-py-libzfs>       |                                               char **
python3.12-py-libzfs> In file included from /nix/store/zfl14nv18c3n8ya9f08h4zsqv7dbya80-zfs-user-2.3.2-dev/include/libzfs/libnvpair.h:30,
python3.12-py-libzfs>                  from /nix/store/zfl14nv18c3n8ya9f08h4zsqv7dbya80-zfs-user-2.3.2-dev/include/libzfs/libzfs.h:40,
python3.12-py-libzfs>                  from libzfs.c:750:
python3.12-py-libzfs> /nix/store/zfl14nv18c3n8ya9f08h4zsqv7dbya80-zfs-user-2.3.2-dev/include/libzfs/sys/nvpair.h:292:57: note: expected ‘const char **’ but argument is of type ‘char **’
python3.12-py-libzfs>   292 | _SYS_NVPAIR_H int nvpair_value_string(const nvpair_t *, const char **);
python3.12-py-libzfs>       |                                                         ^~~~~~~~~~~~~
python3.12-py-libzfs> libzfs.c:7428:53: error: passing argument 2 of ‘nvpair_value_string_array’ from incompatible pointer type [8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wincomp
atible-pointer-types-Wincompatible-pointer-types8;;]
python3.12-py-libzfs>  7428 |     (void)(nvpair_value_string_array(__pyx_v_pair, ((char ***)(&__pyx_v_carray)), (&__pyx_v_carraylen)));
python3.12-py-libzfs>       |                                                    ~^~~~~~~~~~~~~~~~~~~~~~~~~~~~
python3.12-py-libzfs>       |                                                     |
python3.12-py-libzfs>       |                                                     char ***
</pre>

UPDATE: I created a seperate PR to fix py-libzfs build. https://github.com/NixOS/nixpkgs/pull/412079
