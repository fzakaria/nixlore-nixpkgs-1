From: "derbetakevin" <derbetakevin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Problem with the "epson-escpr2" package when updating the system
Date: Sat, 16 Dec 2023 22:49:37 +0000
Message-ID: <274840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/274840
X-GitHub-Login: derbetakevin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When updating my NixOS I got the following error because of the printer driver:

```console
 ╭─derbetakevin@AMDNix2312-X in ~ took 34m37s
 ├ 23:11:21
 ╰─λ nix flake update /home/derbetakevin/Development/nixos-flakes && sudo nixos-rebuild switch --flake /home/derbetakevin/Development/nixos-flakes#amdryzen
warning: Git tree '/home/derbetakevin/Development/nixos-flakes' is dirty
[sudo] Passwort für derbetakevin: 
warning: Git tree '/home/derbetakevin/Development/nixos-flakes' is dirty
building the system configuration...
warning: Git tree '/home/derbetakevin/Development/nixos-flakes' is dirty
error: builder for '/nix/store/py4bjmg2v6qx6mj56l2ix8zqzr8a2654-epson-inkjet-printer-escpr2-1.1.49.drv' failed with exit code 1;
       last 10 log lines:
       >  %c Total file nodes
       >  %d   Free file nodes
       >  %f    Free blocks
       >  %i        File System ID in hex
       >  %l      Maximum length of filenames
       >  %n        File name
       >  %s  Block size (for faster transfer)
       >  %S   Fundamental block size (for block counts)
       >  %t  Type in hex
       >  %T        Type in human readable form
       For full logs, run 'nix log /nix/store/py4bjmg2v6qx6mj56l2ix8zqzr8a2654-epson-inkjet-printer-escpr2-1.1.49.drv'.
error: 1 dependencies of derivation '/nix/store/q3d80m7gn6z6z51awpalxwrf7plwbnx6-X-Restart-Triggers-systemd-udevd.drv' failed to build
error: 1 dependencies of derivation '/nix/store/18mz0qqhn5yq8z6jfd32m14hv914kzs9-cups-progs.drv' failed to build
error: 1 dependencies of derivation '/nix/store/vn9c49mwwf82h68qgwlf9zka86rm276w-hwdb.bin.drv' failed to build
error: 1 dependencies of derivation '/nix/store/f5gd60svaz0q24y8bdd2v5zzkwhi5716-etc.drv' failed to build
error (ignored): error: cannot unlink '/tmp/nix-build-glibc-locales-2.38-27.drv-0/glibc-2.38': Directory not empty
error: 1 dependencies of derivation '/nix/store/hp5vdcjqvyrml0njfz24wkq48axwp28d-nixos-system-AMDNix2312-X-24.05.20231211.a9bf124.drv' failed to build
```
```console
 ╭─derbetakevin@AMDNix2312-X in ~ as 🧙 took 15s
 ├ 23:11:40
 × nix log /nix/store/py4bjmg2v6qx6mj56l2ix8zqzr8a2654-epson-inkjet-printer-escpr2-1.1.49.drv
warning: The interpretation of store paths arguments ending in `.drv` recently changed. If this command is now failing try again with '/nix/store/py4bjmg2v6qx6mj56l2ix8zqzr8a2654-epson-inkjet-printer-escpr2-1.1.49.drv^*'
@nix { "action": "setPhase", "phase": "unpackPhase" }
@nix { "action": "setPhase", "phase": "unpackPhase" }
Running phase: unpackPhase
epson-inkjet-printer-escpr2-1.1.49-1lsb3.2.tar.gz
lsb-rpm.spec
9138 blocks
epson-inkjet-printer-escpr2-1.1.49/
epson-inkjet-printer-escpr2-1.1.49/config.h.in
epson-inkjet-printer-escpr2-1.1.49/configure.ac
epson-inkjet-printer-escpr2-1.1.49/README.ja
epson-inkjet-printer-escpr2-1.1.49/src/
epson-inkjet-printer-escpr2-1.1.49/src/str.h
epson-inkjet-printer-escpr2-1.1.49/src/err.c
epson-inkjet-printer-escpr2-1.1.49/src/str.c
epson-inkjet-printer-escpr2-1.1.49/src/linux_cmn.h
epson-inkjet-printer-escpr2-1.1.49/src/mem.h
epson-inkjet-printer-escpr2-1.1.49/src/xfifo.h
epson-inkjet-printer-escpr2-1.1.49/src/linux_cmn.c
epson-inkjet-printer-escpr2-1.1.49/src/err.h
epson-inkjet-printer-escpr2-1.1.49/src/pipsDef.h
epson-inkjet-printer-escpr2-1.1.49/src/debug.c
epson-inkjet-printer-escpr2-1.1.49/src/optBase.h
epson-inkjet-printer-escpr2-1.1.49/src/Makefile.in
epson-inkjet-printer-escpr2-1.1.49/src/Makefile.am
epson-inkjet-printer-escpr2-1.1.49/src/wrapper.c
epson-inkjet-printer-escpr2-1.1.49/src/xfifo.c
epson-inkjet-printer-escpr2-1.1.49/src/libprtX.h
epson-inkjet-printer-escpr2-1.1.49/src/debug.h
epson-inkjet-printer-escpr2-1.1.49/src/mem.c
epson-inkjet-printer-escpr2-1.1.49/src/filter.c
epson-inkjet-printer-escpr2-1.1.49/ltmain.sh
epson-inkjet-printer-escpr2-1.1.49/AUTHORS
epson-inkjet-printer-escpr2-1.1.49/escprlib/
epson-inkjet-printer-escpr2-1.1.49/escprlib/include/
epson-inkjet-printer-escpr2-1.1.49/escprlib/include/epson-escpr-mem.h
epson-inkjet-printer-escpr2-1.1.49/escprlib/include/epson-escpr-services.h
epson-inkjet-printer-escpr2-1.1.49/escprlib/include/epson-escpr-rhv2.h
epson-inkjet-printer-escpr2-1.1.49/escprlib/include/epson-protocol.h
epson-inkjet-printer-escpr2-1.1.49/escprlib/include/epson-escpr-def.h
epson-inkjet-printer-escpr2-1.1.49/escprlib/include/epson-escpr-err.h
epson-inkjet-printer-escpr2-1.1.49/escprlib/include/epson-escpr-media.h
epson-inkjet-printer-escpr2-1.1.49/escprlib/include/epson-escpr-pvt.h
epson-inkjet-printer-escpr2-1.1.49/escprlib/include/Makefile.in
epson-inkjet-printer-escpr2-1.1.49/escprlib/include/epson-typedefs.h
epson-inkjet-printer-escpr2-1.1.49/escprlib/include/epson-escpr-closed.h
epson-inkjet-printer-escpr2-1.1.49/escprlib/include/epson-escpr-api.h
epson-inkjet-printer-escpr2-1.1.49/escprlib/Makefile.in
epson-inkjet-printer-escpr2-1.1.49/escprlib/Makefile.am
epson-inkjet-printer-escpr2-1.1.49/escprlib/lib/
epson-inkjet-printer-escpr2-1.1.49/escprlib/lib/libescpr2_armhf.a
epson-inkjet-printer-escpr2-1.1.49/escprlib/lib/libescpr2_32.a
epson-inkjet-printer-escpr2-1.1.49/escprlib/lib/libescpr2.la
epson-inkjet-printer-escpr2-1.1.49/escprlib/lib/libescpr2_aarch64.a
epson-inkjet-printer-escpr2-1.1.49/escprlib/lib/Makefile.in
epson-inkjet-printer-escpr2-1.1.49/escprlib/lib/Makefile.am
epson-inkjet-printer-escpr2-1.1.49/escprlib/lib/libescpr2_64.a
epson-inkjet-printer-escpr2-1.1.49/config.sub
epson-inkjet-printer-escpr2-1.1.49/COPYING
epson-inkjet-printer-escpr2-1.1.49/config.guess
epson-inkjet-printer-escpr2-1.1.49/NEWS
epson-inkjet-printer-escpr2-1.1.49/aclocal.m4
epson-inkjet-printer-escpr2-1.1.49/README
epson-inkjet-printer-escpr2-1.1.49/configure
epson-inkjet-printer-escpr2-1.1.49/lsb/
epson-inkjet-printer-escpr2-1.1.49/lsb/lsb-rpm.spec
epson-inkjet-printer-escpr2-1.1.49/lsb/lsb-rpm.spec.in
epson-inkjet-printer-escpr2-1.1.49/m4-macros
epson-inkjet-printer-escpr2-1.1.49/COPYING.EPSON
epson-inkjet-printer-escpr2-1.1.49/compile
epson-inkjet-printer-escpr2-1.1.49/INSTALL
epson-inkjet-printer-escpr2-1.1.49/install-sh
epson-inkjet-printer-escpr2-1.1.49/Makefile.in
epson-inkjet-printer-escpr2-1.1.49/epson-inkjet-printer-escpr2.spec
epson-inkjet-printer-escpr2-1.1.49/Makefile.am
epson-inkjet-printer-escpr2-1.1.49/m4/
epson-inkjet-printer-escpr2-1.1.49/m4/ltsugar.m4
epson-inkjet-printer-escpr2-1.1.49/m4/ltversion.m4
epson-inkjet-printer-escpr2-1.1.49/m4/lt~obsolete.m4
epson-inkjet-printer-escpr2-1.1.49/m4/libtool.m4
epson-inkjet-printer-escpr2-1.1.49/m4/ltoptions.m4
epson-inkjet-printer-escpr2-1.1.49/depcomp
epson-inkjet-printer-escpr2-1.1.49/debian/
epson-inkjet-printer-escpr2-1.1.49/debian/compat
epson-inkjet-printer-escpr2-1.1.49/debian/postinst
epson-inkjet-printer-escpr2-1.1.49/debian/rules.in
epson-inkjet-printer-escpr2-1.1.49/debian/control.in
epson-inkjet-printer-escpr2-1.1.49/debian/copyright
epson-inkjet-printer-escpr2-1.1.49/debian/postrm
epson-inkjet-printer-escpr2-1.1.49/debian/docs
epson-inkjet-printer-escpr2-1.1.49/debian/changelog
epson-inkjet-printer-escpr2-1.1.49/debian/control
epson-inkjet-printer-escpr2-1.1.49/debian/rules
epson-inkjet-printer-escpr2-1.1.49/ppd/
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-EW-M634T_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-ET-8500_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-WF-C5290BA-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-PX-M380F-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-ET-4750_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-WF-C8190B-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-EP-982A3_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-L6550_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-ET-5880_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-ET-5850_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-WF-2860_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-ET-5180_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-WF-C8190_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-M15180_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-ET-3850_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-WF-7720_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-ET-3710_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-ET-15000_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-PX-M880FX-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-PX-M6712FT_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-PX-M5080F_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-WF-C8610_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-PX-S7110P-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-XP-8600_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-WF-C878RB-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-PX-S884-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-M2140_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-PX-M7090FX-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-XP-6100_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-EP-883A_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-XP-5200_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-ET-3830_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-WF-7210_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-L6460_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-PX-S5010_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-M1140_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-PX-M6711FT_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-WF-C579RB-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-ET-8550_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-WF-7830_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-WF-4740_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-ET-5150_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-M3140_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-L6160_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-WF-7710_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-EW-M530F_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-ET-16680_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-ET-3800_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-PX-S6710T_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-ET-M2170_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-PX-M7110F-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-ET-4850_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-M3170_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-PX-M7080FX-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-ET-M3180_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-ET-5800_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-WF-C5710_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-WF-C5290BAM-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-PX-S7110-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-EW-M754T_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-WF-M5298_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-ET-3700_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-WF-M5799_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-PX-M381FL-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-XP-6000_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-EW-M973A3T_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-ET-16150_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-ET-3760_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-WF-7820_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-PX-M7110FP-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-L15160_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-PM-520_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-WF-C5790BAM-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-PX-M6011F_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-PX-S7090X-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-ET-M16680_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-PX-M7070FX-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-PX-S5080_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-PX-S6010_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-EC-4030_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-WF-3720_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-WF-C879R_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-ET-3750_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-L6490_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-L15180_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-WF-2880_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-WF-4720_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-XP-8500_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-L15150_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-WF-3820_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-EC-C7000_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-ET-M16600_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-WF-C529RBAM-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-L6270_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-PX-M791FT_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-WF-C5790BA-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-PX-M730F_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-PX-S880X-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-WF-M5799BAM-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-L11160_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-PX-M884F-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-M2170_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-ST-C4100_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-XP-15000_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-WF-C5210_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-ST-C8090_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-L6170_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-ST-C8000_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-WF-C579R_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-WF-C5290_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-ET-M1170_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-PX-M886FL-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-EP-879A_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-PX-S885-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-WF-C579RBAM-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Makefile.in
epson-inkjet-printer-escpr2-1.1.49/ppd/Makefile.am
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-WF-7310_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-WF-C879RBAM-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-PX-M6010F_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-ST-3000_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-WF-C8690B-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-ET-8700_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-PX-M885F-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-WF-M5299_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-EP-882A_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-XP-5150_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-WF-4730_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-WF-2960_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-ST-M1000_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-ST-4000_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-L6190_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-M1170_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-L6290_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-WF-4830_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-PX-M5081F_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-ET-M2140_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-PX-M270FT_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-EW-M5610FT_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-WF-C529R_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-PX-M780F_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-ET-4760_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-WF-4820_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-EP-884A_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-ET-16600_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-XP-970_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-PX-S270T_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-WF-M5299BAM-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-PX-M680F_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-M3180_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-EP-881A_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-ET-M1140_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-EW-M752T_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-EW-M670FT_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-EW-M873T_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-PX-M781F_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-PX-M270T_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-PX-S380-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-ET-3840_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-WF-C869R_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-WF-3730_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-EC-4040_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-M1180_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-ET-M3170_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-L14150_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-PX-S381L-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-ET-M3140_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-WF-C8690_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-L6570_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-WF-C4810_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-EC-4020_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-EW-M630T_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-EP-50V_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-ST-M3000_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-EW-M674FT_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-L8180_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-WF-C879RB-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-L8160_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-L6260_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-ET-16650_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-ST-M3000_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-EW-M674FT_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-L8180_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-WF-C879RB-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-L8160_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-L6260_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-ET-16650_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-EP-880A_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-WF-C5790_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-XP-8700_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-WF-7840_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-M15140_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-WF-C529RB-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-ET-M1180_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-ET-5170_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-WF-C878R_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-XP-5100_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-L6580_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-PX-S7070X-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/COPYING.LIB
epson-inkjet-printer-escpr2-1.1.49/missing
epson-inkjet-printer-escpr2-1.1.49/ChangeLog
epson-inkjet-printer-escpr2-1.1.49/epson-inkjet-printer-escpr2.spec.in
epson-inkjet-printer-escpr2-1.1.49/bootstrap
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: patchPhase
applying patch /nix/store/ljqnzvnhv6v0c4pvwry3617fp8j7q3bv-cups-filter-ppd-dirs.patch
patching file configure
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
Updating Autotools / GNU config script to a newer upstream version: ./config.sub
Updating Autotools / GNU config script to a newer upstream version: ./config.guess
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: configurePhase
fixing libtool script ./ltmain.sh
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-EW-M630T_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-EP-50V_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-ST-M3000_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-EW-M674FT_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-L8180_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-WF-C879RB-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-L8160_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-L6260_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-ET-16650_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-EP-880A_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-WF-C5790_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-XP-8700_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-WF-7840_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-M15140_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-WF-C529RB-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-ET-M1180_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-ET-5170_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-WF-C878R_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-XP-5100_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-L6580_Series-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/ppd/Epson-PX-S7070X-epson-escpr2-en.ppd
epson-inkjet-printer-escpr2-1.1.49/COPYING.LIB
epson-inkjet-printer-escpr2-1.1.49/missing
epson-inkjet-printer-escpr2-1.1.49/ChangeLog
epson-inkjet-printer-escpr2-1.1.49/epson-inkjet-printer-escpr2.spec.in
epson-inkjet-printer-escpr2-1.1.49/bootstrap
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: patchPhase
applying patch /nix/store/ljqnzvnhv6v0c4pvwry3617fp8j7q3bv-cups-filter-ppd-dirs.patch
patching file configure
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
Updating Autotools / GNU config script to a newer upstream version: ./config.sub
Updating Autotools / GNU config script to a newer upstream version: ./config.guess
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: configurePhase
fixing libtool script ./ltmain.sh
./configure
patching script interpreter paths in ./configure
./configure: interpreter directive changed from "#! /bin/sh" to "/nix/store/2ishn1q3c9qk9p5ax4j2y4rk0yqh09gj-busybox-1.36.1/bin/sh"
stat: unrecognized option '--printf'
BusyBox v1.36.1 () multi-call binary.

Usage: stat [-ltf] [-c FMT] FILE...

Display file (default) or filesystem status

        -c FMT  Use the specified format
        -f      Display filesystem status
        -L      Follow links
        -t      Terse display

FMT sequences for files:
 %a     Access rights in octal
 %A     Access rights in human readable form
 %b     Number of blocks allocated (see %B)
error (ignored): error: interrupted by the user
```

### Expected behavior
I expect the problem to be fixed so that I can continue to use my printer.

### Notify maintainers
@ma9e
@ma27

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.4-zen1, NixOS, 24.05 (Uakari), 24.05.20231209.666fc80`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/274840
