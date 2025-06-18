From: "scarlet-storm" <scarlet-storm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirt: 11.0.0 -> 11.4.0
Date: Wed, 18 Jun 2025 12:39:59 +0000
Message-ID: <417265.c2984037169@nixpkgs.nixlore.dev>
In-Reply-To: <417265@nixpkgs.nixlore.dev>
References: <417265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417265#issuecomment-2984037169
X-GitHub-Login: scarlet-storm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 417265`
Commit: `3addbfc1eb2167e9460177e697a6d701e45f3a94`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- collectd

  :white_check_mark: 42 packages built:

- appvm
- docker-machine-kvm2
- fdroidserver
- fdroidserver.dist
- gnome-boxes
- libguestfs
- libguestfs.guestfsd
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
- rubyPackages.ruby-libvirt (rubyPackages_3_3.ruby-libvirt)
- rubyPackages_3_1.ruby-libvirt
- rubyPackages_3_2.ruby-libvirt
- rubyPackages_3_4.ruby-libvirt
- vagrant
- virt-manager
- virt-manager-qt
- virt-top
- virt-v2v
- virt-viewer
- virtnbdbackup
- virtnbdbackup.dist

---

Error logs: `x86_64-linux`

collectd
<pre>src/write_mongodb.c: In function 'wm_write':
src/write_mongodb.c:137:33: note: format string is defined here
  137 |     snprintf(key, sizeof(key), "%" PRIsz, i);
In function 'wm_create_bson',
    inlined from 'wm_write' at src/write_mongodb.c:229:17:
src/write_mongodb.c:137:32: note: directive argument in the range [0, 18446744073709551614]
  137 |     snprintf(key, sizeof(key), "%" PRIsz, i);
      |                                ^~~
In function 'snprintf',
    inlined from 'wm_create_bson' at src/write_mongodb.c:137:5,
    inlined from 'wm_write' at src/write_mongodb.c:229:17:
/nix/store/x4cz3spvw0bwwz5sjsdn2qm4f89rcryn-glibc-2.40-66-dev/include/bits/stdio2.h:68:10: note: '__builtin___snprintf_chk' output between 2 and 21 bytes into a destination of size 16
   68 |   return __builtin___snprintf_chk (__s, __n, __USE_FORTIFY_LEVEL - 1,
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   69 |                                    __glibc_objsize (__s), __fmt,
      |                                    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   70 |                                    __va_arg_pack ());
      |                                    ~~~~~~~~~~~~~~~~~
make[1]: Leaving directory '/build/collectd-5.12.0'
make: *** [Makefile:5456: all] Error 2</pre>
