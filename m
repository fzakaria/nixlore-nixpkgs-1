From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freebsd: 14.0 -> 14.1
Date: Fri, 26 Jul 2024 05:14:50 +0000
Message-ID: <330069.patch.43fb06aa9299@nixpkgs.nixlore.dev>
In-Reply-To: <330069@nixpkgs.nixlore.dev>
References: <330069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330069/commits/43fb06aa929990e6e6d44a13ba35cc28d4c91384
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/bsd/freebsd/default.nix      |   2 +-
 .../patches/14.0/bmake-no-compiler-rt.patch   |  11 --
 .../14.0/compat-fix-typedefs-locations.patch  |  32 ----
 .../patches/14.0/compat-install-dirs.patch    |  40 -----
 .../14.0/install-bootstrap-Makefile.patch     |  11 --
 .../patches/14.0/libc-msun-arch-subdir.patch  |  11 --
 .../14.0/libc-no-force--lcompiler-rt.patch    |  10 --
 .../patches/14.0/libcxxrt-headers.patch       |  11 --
 .../14.0/libifconfig-no-internal.patch        |  36 ----
 .../patches/14.0/libnetbsd-do-install.patch   |  32 ----
 .../14.0/librpcsvc-include-subdir.patch       |  11 --
 .../bsd/freebsd/patches/14.0/localedef.patch  | 158 ------------------
 .../freebsd/patches/14.0/mount-use-path.patch |  18 --
 .../freebsd/patches/14.0/mtree-Makefile.patch |  13 --
 .../14.0/no-perms-BSD.include.dist.patch      |  11 --
 .../bsd/freebsd/patches/14.0/rc-user.patch    |  17 --
 .../14.0/rtld-no-force--lcompiler-rt.patch    |  10 --
 .../freebsd/patches/14.0/sys-gnu-date.patch   |  13 --
 .../14.0/sys-no-explicit-intrinsics-dep.patch |  42 -----
 .../freebsd/patches/14.0/tinfo-host-cc.patch  |  15 --
 .../patches/14.1/bmake-no-compiler-rt.patch   |  11 ++
 .../14.1/compat-fix-typedefs-locations.patch  |  32 ++++
 .../patches/14.1/compat-install-dirs.patch    |  40 +++++
 .../bsd/freebsd/patches/14.1/fsck-path.patch  |  18 ++
 .../14.1/install-bootstrap-Makefile.patch     |  11 ++
 .../patches/14.1/libc-msun-arch-subdir.patch  |  11 ++
 .../14.1/libc-no-force--lcompiler-rt.patch    |  10 ++
 .../patches/14.1/libcxxrt-headers.patch       |  11 ++
 .../14.1/libifconfig-no-internal.patch        |  36 ++++
 .../patches/14.1/libnetbsd-do-install.patch   |  32 ++++
 .../14.1/librpcsvc-include-subdir.patch       |  11 ++
 .../bsd/freebsd/patches/14.1/localedef.patch  | 158 ++++++++++++++++++
 .../freebsd/patches/14.1/mount-use-path.patch |  18 ++
 .../freebsd/patches/14.1/mtree-Makefile.patch |  13 ++
 .../14.1/no-perms-BSD.include.dist.patch      |  11 ++
 .../bsd/freebsd/patches/14.1/rc-user.patch    |  17 ++
 .../14.1/rtld-no-force--lcompiler-rt.patch    |  10 ++
 .../freebsd/patches/14.1/sys-gnu-date.patch   |  13 ++
 .../14.1/sys-no-explicit-intrinsics-dep.patch |  42 +++++
 .../freebsd/patches/14.1/tinfo-host-cc.patch  |  15 ++
 .../bsd/freebsd/pkgs/compat/package.nix       |   9 +-
 pkgs/os-specific/bsd/freebsd/pkgs/csu.nix     |   3 +-
 pkgs/os-specific/bsd/freebsd/pkgs/fsck.nix    |   4 +-
 .../os-specific/bsd/freebsd/pkgs/fsck_ffs.nix |  13 ++
 .../bsd/freebsd/pkgs/fsck_msdosfs.nix         |  10 ++
 pkgs/os-specific/bsd/freebsd/pkgs/kldxref.nix |  15 ++
 .../bsd/freebsd/pkgs/libc/package.nix         |   4 +-
 pkgs/os-specific/bsd/freebsd/pkgs/libelf.nix  |   5 +-
 pkgs/os-specific/bsd/freebsd/pkgs/mount.nix   |   4 +-
 .../bsd/freebsd/pkgs/mount_msdosfs.nix        |   8 +-
 pkgs/os-specific/bsd/freebsd/pkgs/rc.nix      |  13 +-
 .../bsd/freebsd/pkgs/stand-efi.nix            |   1 +
 .../bsd/freebsd/pkgs/sys/package.nix          |   7 +-
 pkgs/os-specific/bsd/freebsd/versions.json    | 106 ++++++++----
 pkgs/stdenv/freebsd/default.nix               |   5 +-
 pkgs/stdenv/freebsd/make-bootstrap-tools.nix  |   2 +
 pkgs/top-level/all-packages.nix               |   2 +-
 57 files changed, 679 insertions(+), 556 deletions(-)
 delete mode 100644 pkgs/os-specific/bsd/freebsd/patches/14.0/bmake-no-compiler-rt.patch
 delete mode 100644 pkgs/os-specific/bsd/freebsd/patches/14.0/compat-fix-typedefs-locations.patch
 delete mode 100644 pkgs/os-specific/bsd/freebsd/patches/14.0/compat-install-dirs.patch
 delete mode 100644 pkgs/os-specific/bsd/freebsd/patches/14.0/install-bootstrap-Makefile.patch
 delete mode 100644 pkgs/os-specific/bsd/freebsd/patches/14.0/libc-msun-arch-subdir.patch
 delete mode 100644 pkgs/os-specific/bsd/freebsd/patches/14.0/libc-no-force--lcompiler-rt.patch
 delete mode 100644 pkgs/os-specific/bsd/freebsd/patches/14.0/libcxxrt-headers.patch
 delete mode 100644 pkgs/os-specific/bsd/freebsd/patches/14.0/libifconfig-no-internal.patch
 delete mode 100644 pkgs/os-specific/bsd/freebsd/patches/14.0/libnetbsd-do-install.patch
 delete mode 100644 pkgs/os-specific/bsd/freebsd/patches/14.0/librpcsvc-include-subdir.patch
 delete mode 100644 pkgs/os-specific/bsd/freebsd/patches/14.0/localedef.patch
 delete mode 100644 pkgs/os-specific/bsd/freebsd/patches/14.0/mount-use-path.patch
 delete mode 100644 pkgs/os-specific/bsd/freebsd/patches/14.0/mtree-Makefile.patch
 delete mode 100644 pkgs/os-specific/bsd/freebsd/patches/14.0/no-perms-BSD.include.dist.patch
 delete mode 100644 pkgs/os-specific/bsd/freebsd/patches/14.0/rc-user.patch
 delete mode 100644 pkgs/os-specific/bsd/freebsd/patches/14.0/rtld-no-force--lcompiler-rt.patch
 delete mode 100644 pkgs/os-specific/bsd/freebsd/patches/14.0/sys-gnu-date.patch
 delete mode 100644 pkgs/os-specific/bsd/freebsd/patches/14.0/sys-no-explicit-intrinsics-dep.patch
 delete mode 100644 pkgs/os-specific/bsd/freebsd/patches/14.0/tinfo-host-cc.patch
 create mode 100644 pkgs/os-specific/bsd/freebsd/patches/14.1/bmake-no-compiler-rt.patch
 create mode 100644 pkgs/os-specific/bsd/freebsd/patches/14.1/compat-fix-typedefs-locations.patch
 create mode 100644 pkgs/os-specific/bsd/freebsd/patches/14.1/compat-install-dirs.patch
 create mode 100644 pkgs/os-specific/bsd/freebsd/patches/14.1/fsck-path.patch
 create mode 100644 pkgs/os-specific/bsd/freebsd/patches/14.1/install-bootstrap-Makefile.patch
 create mode 100644 pkgs/os-specific/bsd/freebsd/patches/14.1/libc-msun-arch-subdir.patch
 create mode 100644 pkgs/os-specific/bsd/freebsd/patches/14.1/libc-no-force--lcompiler-rt.patch
 create mode 100644 pkgs/os-specific/bsd/freebsd/patches/14.1/libcxxrt-headers.patch
 create mode 100644 pkgs/os-specific/bsd/freebsd/patches/14.1/libifconfig-no-internal.patch
 create mode 100644 pkgs/os-specific/bsd/freebsd/patches/14.1/libnetbsd-do-install.patch
 create mode 100644 pkgs/os-specific/bsd/freebsd/patches/14.1/librpcsvc-include-subdir.patch
 create mode 100644 pkgs/os-specific/bsd/freebsd/patches/14.1/localedef.patch
 create mode 100644 pkgs/os-specific/bsd/freebsd/patches/14.1/mount-use-path.patch
 create mode 100644 pkgs/os-specific/bsd/freebsd/patches/14.1/mtree-Makefile.patch
 create mode 100644 pkgs/os-specific/bsd/freebsd/patches/14.1/no-perms-BSD.include.dist.patch
 create mode 100644 pkgs/os-specific/bsd/freebsd/patches/14.1/rc-user.patch
 create mode 100644 pkgs/os-specific/bsd/freebsd/patches/14.1/rtld-no-force--lcompiler-rt.patch
 create mode 100644 pkgs/os-specific/bsd/freebsd/patches/14.1/sys-gnu-date.patch
 create mode 100644 pkgs/os-specific/bsd/freebsd/patches/14.1/sys-no-explicit-intrinsics-dep.patch
 create mode 100644 pkgs/os-specific/bsd/freebsd/patches/14.1/tinfo-host-cc.patch
 create mode 100644 pkgs/os-specific/bsd/freebsd/pkgs/fsck_ffs.nix
 create mode 100644 pkgs/os-specific/bsd/freebsd/pkgs/fsck_msdosfs.nix
 create mode 100644 pkgs/os-specific/bsd/freebsd/pkgs/kldxref.nix

diff --git a/pkgs/os-specific/bsd/freebsd/default.nix b/pkgs/os-specific/bsd/freebsd/default.nix
index cfe6080b020a..1abd1af71ad2 100644
--- a/pkgs/os-specific/bsd/freebsd/default.nix
+++ b/pkgs/os-specific/bsd/freebsd/default.nix
@@ -4,7 +4,7 @@
   generateSplicesForMkScope,
   callPackage,
   attributePathToSplice ? [ "freebsd" ],
-  branch ? "release/14.0.0",
+  branch ? "release/14.1.0",
 }:
 
 let
diff --git a/pkgs/os-specific/bsd/freebsd/patches/14.0/bmake-no-compiler-rt.patch b/pkgs/os-specific/bsd/freebsd/patches/14.0/bmake-no-compiler-rt.patch
deleted file mode 100644
index f43d87c01e54..000000000000
--- a/pkgs/os-specific/bsd/freebsd/patches/14.0/bmake-no-compiler-rt.patch
+++ /dev/null
@@ -1,11 +0,0 @@
---- a/share/mk/src.libnames.mk	2023-12-21 23:56:50.767042385 -0800
-+++ b/share/mk/src.libnames.mk	2023-12-21 23:56:39.671089506 -0800
-@@ -392,7 +392,7 @@
- _DP_ztest=	geom m nvpair umem zpool pthread avl zfs_core spl zutil zfs uutil icp
- # The libc dependencies are not strictly needed but are defined to make the
- # assert happy.
--_DP_c=		compiler_rt
-+_DP_c=		
- # Use libssp_nonshared only on i386 and power*.  Other archs emit direct calls
- # to __stack_chk_fail, not __stack_chk_fail_local provided by libssp_nonshared.
- .if ${MK_SSP} != "no" && \
diff --git a/pkgs/os-specific/bsd/freebsd/patches/14.0/compat-fix-typedefs-locations.patch b/pkgs/os-specific/bsd/freebsd/patches/14.0/compat-fix-typedefs-locations.patch
deleted file mode 100644
index 3336a2504e58..000000000000
--- a/pkgs/os-specific/bsd/freebsd/patches/14.0/compat-fix-typedefs-locations.patch
+++ /dev/null
@@ -1,32 +0,0 @@
---- a/tools/build/cross-build/include/common/sys/_types.h
-+++ b/tools/build/cross-build/include/common/sys/_types.h
-@@ -47,3 +47,6 @@
-  * Neither GLibc nor macOS define __va_list but many FreeBSD headers require it.
-  */
- typedef __builtin_va_list __va_list;
-+
-+typedef __UINTPTR_TYPE__ __uintptr_t;
-+typedef __INTPTR_TYPE__ __intptr_t;
---- a/tools/build/cross-build/include/common/sys/types.h
-+++ b/tools/build/cross-build/include/common/sys/types.h
-@@ -49,9 +49,6 @@
- #include <sys/sysmacros.h>
- #endif
- 
--typedef __UINTPTR_TYPE__ __uintptr_t;
--typedef __INTPTR_TYPE__ __intptr_t;
--
- /* needed for gencat */
- typedef int __nl_item;
- 
---- a/tools/build/cross-build/include/linux/sys/types.h
-+++ b/tools/build/cross-build/include/linux/sys/types.h
-@@ -39,6 +39,8 @@
- 
- #include_next <sys/types.h>
- 
-+#include <sys/_types.h>
-+
- #ifndef __size_t
- typedef __SIZE_TYPE__ __size_t;
- #endif
diff --git a/pkgs/os-specific/bsd/freebsd/patches/14.0/compat-install-dirs.patch b/pkgs/os-specific/bsd/freebsd/patches/14.0/compat-install-dirs.patch
deleted file mode 100644
index 4bc21cf8eb14..000000000000
--- a/pkgs/os-specific/bsd/freebsd/patches/14.0/compat-install-dirs.patch
+++ /dev/null
@@ -1,40 +0,0 @@
-diff --git a/tools/build/Makefile b/tools/build/Makefile
-index 948a5f9dfdb..592af84eeae 100644
---- a/tools/build/Makefile
-+++ b/tools/build/Makefile
-@@ -327,14 +327,14 @@ host-symlinks:
- # and cross-tools stages. We do this here using mkdir since mtree may not exist
- # yet (this happens if we are crossbuilding from Linux/Mac).
- INSTALLDIR_LIST= \
--	bin \
--	lib/geom \
--	usr/include/casper \
--	usr/include/private/ucl \
--	usr/include/private/zstd \
--	usr/lib \
--	usr/libdata/pkgconfig \
--	usr/libexec
-+	${BINDIR} \
-+	${LIBDIR}/geom \
-+	${INCLUDEDIR}/casper \
-+	${INCLUDEDIR}/private/ucl \
-+	${INCLUDEDIR}/private/zstd \
-+	${LIBDIR} \
-+	${LIBDIR}/libdata/pkgconfig \
-+	${LIBEXECDIR}
- 
- installdirs:
- 	mkdir -p ${INSTALLDIR_LIST:S,^,${DESTDIR}/,}
-@@ -352,9 +352,9 @@ installdirs:
- 	    rm -rf "${DESTDIR}/${_dir}"; \
- 	fi
- .endfor
--	ln -sfn bin ${DESTDIR}/sbin
--	ln -sfn ../bin ${DESTDIR}/usr/bin
--	ln -sfn ../bin ${DESTDIR}/usr/sbin
-+	ln -sfn bin ${DESTDIR}/${SBINDIR}
-+	ln -sfn ../bin ${DESTDIR}/${BINDIR}
-+	ln -sfn ../bin ${DESTDIR}/${SBINDIR}
- .for _group in ${INCSGROUPS:NINCS}
- 	mkdir -p "${DESTDIR}/${${_group}DIR}"
- .endfor
diff --git a/pkgs/os-specific/bsd/freebsd/patches/14.0/install-bootstrap-Makefile.patch b/pkgs/os-specific/bsd/freebsd/patches/14.0/install-bootstrap-Makefile.patch
deleted file mode 100644
index a69c5501ddd1..000000000000
--- a/pkgs/os-specific/bsd/freebsd/patches/14.0/install-bootstrap-Makefile.patch
+++ /dev/null
@@ -1,11 +0,0 @@
---- a/usr.bin/xinstall/Makefile	2023-09-23 19:18:49.165192183 -0700
-+++ b/usr.bin/xinstall/Makefile	2023-12-06 17:06:57.836888028 -0700
-@@ -14,7 +14,7 @@
- CFLAGS+=	-I${SRCTOP}/lib/libnetbsd
- 
- LIBADD=		md
--CFLAGS+=	-DWITH_MD5 -DWITH_RIPEMD160
-+CFLAGS+=		-I${BSDSRCDIR}/contrib/libc-vis -I${BSDSRCDIR}/lib/libnetbsd
- 
- .ifdef BOOTSTRAPPING
- # For the bootstrap we disable copy_file_range()
diff --git a/pkgs/os-specific/bsd/freebsd/patches/14.0/libc-msun-arch-subdir.patch b/pkgs/os-specific/bsd/freebsd/patches/14.0/libc-msun-arch-subdir.patch
deleted file mode 100644
index 4a69e85a986a..000000000000
--- a/pkgs/os-specific/bsd/freebsd/patches/14.0/libc-msun-arch-subdir.patch
+++ /dev/null
@@ -1,11 +0,0 @@
---- a/lib/libc/Makefile
-+++ b/lib/libc/Makefile
-@@ -194,7 +194,7 @@ SUBDIR.${MK_TESTS}+= tests
- # recording a build dependency
- CFLAGS+= -I${SRCTOP}/lib/libutil
- # Same issue with libm
--MSUN_ARCH_SUBDIR != ${MAKE} -B -C ${SRCTOP}/lib/msun -V ARCH_SUBDIR
-+MSUN_ARCH_SUBDIR = ${MACHINE_CPUARCH:S/i386/i387/}
- # unfortunately msun/src contains both private and public headers
- CFLAGS+= -I${SRCTOP}/lib/msun/${MSUN_ARCH_SUBDIR}
- .if ${MACHINE_CPUARCH} == "i386" || ${MACHINE_CPUARCH} == "amd64"
diff --git a/pkgs/os-specific/bsd/freebsd/patches/14.0/libc-no-force--lcompiler-rt.patch b/pkgs/os-specific/bsd/freebsd/patches/14.0/libc-no-force--lcompiler-rt.patch
deleted file mode 100644
index 60176fb73cf7..000000000000
--- a/pkgs/os-specific/bsd/freebsd/patches/14.0/libc-no-force--lcompiler-rt.patch
+++ /dev/null
@@ -1,10 +0,0 @@
---- a/lib/libc/Makefile
-+++ b/lib/libc/Makefile
-@@ -58,7 +58,6 @@ CFLAGS+=${CANCELPOINTS_CFLAGS}
- # Link with static libcompiler_rt.a.
- #
- LDFLAGS+= -nodefaultlibs
--LIBADD+=	compiler_rt
- 
- .if ${MK_SSP} != "no" && \
-     (${LIBC_ARCH} == "i386" || ${MACHINE_ARCH:Mpower*} != "")
diff --git a/pkgs/os-specific/bsd/freebsd/patches/14.0/libcxxrt-headers.patch b/pkgs/os-specific/bsd/freebsd/patches/14.0/libcxxrt-headers.patch
deleted file mode 100644
index a1418bd49975..000000000000
--- a/pkgs/os-specific/bsd/freebsd/patches/14.0/libcxxrt-headers.patch
+++ /dev/null
@@ -1,11 +0,0 @@
---- freebsd/lib/libcxxrt/Makefile	2024-05-30 14:27:42.328086005 -0700
-+++ freebsd/lib/libcxxrt/Makefile.mod	2024-05-30 14:27:48.048014581 -0700
-@@ -19,6 +19,8 @@
- SRCS+=		terminate.cc
- SRCS+=		typeinfo.cc
- 
-+INCS+=cxxabi.h
-+
- WARNS?=		0
- CFLAGS+=	-isystem ${SRCDIR} -nostdinc++
- CXXSTD?=	c++14
diff --git a/pkgs/os-specific/bsd/freebsd/patches/14.0/libifconfig-no-internal.patch b/pkgs/os-specific/bsd/freebsd/patches/14.0/libifconfig-no-internal.patch
deleted file mode 100644
index a84ca0ff89ff..000000000000
--- a/pkgs/os-specific/bsd/freebsd/patches/14.0/libifconfig-no-internal.patch
+++ /dev/null
@@ -1,36 +0,0 @@
-diff --git a/lib/libifconfig/Makefile b/lib/libifconfig/Makefile
-index 6bdb202bec1d..ebc626901cfc 100644
---- a/lib/libifconfig/Makefile
-+++ b/lib/libifconfig/Makefile
-@@ -1,7 +1,6 @@
- 
- PACKAGE=	lib${LIB}
- LIB=		ifconfig
--INTERNALLIB=	true
- 
- LIBADD=		m
- 
-@@ -36,8 +35,8 @@ SRCS+=	${GEN}
- CLEANFILES+= ${GEN}
- 
- # If libifconfig become public uncomment those two lines
--#INCSDIR=	${INCLUDEDIR}
--#INCS=		libifconfig.h libifconfig_sfp.h libifconfig_sfp_tables.h
-+INCSDIR=	${INCLUDEDIR}
-+INCS=		libifconfig.h libifconfig_sfp.h libifconfig_sfp_tables.h
- 
- #MAN=		libifconfig.3
- 
-diff --git a/lib/libifconfig/Symbol.map b/lib/libifconfig/Symbol.map
-index 2d80fb31652a..8b08947112e5 100644
---- a/lib/libifconfig/Symbol.map
-+++ b/lib/libifconfig/Symbol.map
-@@ -2,6 +2,8 @@ FBSD_1.6 {
- 	ifconfig_bridge_get_bridge_status;
- 	ifconfig_bridge_free_bridge_status;
- 	ifconfig_carp_get_info;
-+	ifconfig_carp_get_vhid;
-+	ifconfig_carp_set_info;
- 	ifconfig_close;
- 	ifconfig_create_interface;
- 	ifconfig_create_interface_vlan;
diff --git a/pkgs/os-specific/bsd/freebsd/patches/14.0/libnetbsd-do-install.patch b/pkgs/os-specific/bsd/freebsd/patches/14.0/libnetbsd-do-install.patch
deleted file mode 100644
index a7bd032d2be5..000000000000
--- a/pkgs/os-specific/bsd/freebsd/patches/14.0/libnetbsd-do-install.patch
+++ /dev/null
@@ -1,32 +0,0 @@
-diff --git a/Makefile b/Makefile
-index 22710f3d933..22effc848cf 100644
---- a/lib/libnetbsd/Makefile
-+++ b/lib/libnetbsd/Makefile
-@@ -9,6 +9,26 @@ CFLAGS+=	-I${.CURDIR}
- 
- SRCS+=	efun.c sockaddr_snprintf.c strsuftoll.c util.c util.h
- 
--INTERNALLIB=
-+INCSGROUPS= INCS SYSINCS NETINETINCS
-+
-+INCS+= \
-+	glob.h \
-+	pthread.h \
-+	rmd160.h \
-+	sha1.h \
-+	sha2.h \
-+	stdlib.h \
-+	util.h
-+
-+SYSINCSDIR= ${INCLUDEDIR}/sys
-+SYSINCS+= \
-+	sys/cdefs.h \
-+	sys/event.h \
-+	sys/types.h \
-+	sys/wait.h
-+
-+NETINETINCSDIR= ${INCLUDEDIR}/netinet
-+NETINETINCS+= \
-+	netinet/in.h
- 
- .include <bsd.lib.mk>
diff --git a/pkgs/os-specific/bsd/freebsd/patches/14.0/librpcsvc-include-subdir.patch b/pkgs/os-specific/bsd/freebsd/patches/14.0/librpcsvc-include-subdir.patch
deleted file mode 100644
index 38e06682869f..000000000000
--- a/pkgs/os-specific/bsd/freebsd/patches/14.0/librpcsvc-include-subdir.patch
+++ /dev/null
@@ -1,11 +0,0 @@
---- a/lib/librpcsvc/Makefile
-+++ b/lib/librpcsvc/Makefile
-@@ -20,7 +20,7 @@ OTHERSRCS+= yp_passwd.c yp_update.c
- 
- RPCCOM=	RPCGEN_CPP=${CPP:Q} rpcgen -C
- 
--INCDIRS= -I${SYSROOT:U${DESTDIR}}/usr/include/rpcsvc
-+INCDIRS= -I${INCLUDEDIR}/rpcsvc
- 
- CFLAGS+= -DYP ${INCDIRS}
- 
diff --git a/pkgs/os-specific/bsd/freebsd/patches/14.0/localedef.patch b/pkgs/os-specific/bsd/freebsd/patches/14.0/localedef.patch
deleted file mode 100644
index 73a0341bd324..000000000000
--- a/pkgs/os-specific/bsd/freebsd/patches/14.0/localedef.patch
+++ /dev/null
@@ -1,158 +0,0 @@
-diff --git a/include/_ctype.h b/include/_ctype.h
-index 91e6b1d14f6b..a6896b598da3 100644
---- a/include/_ctype.h
-+++ b/include/_ctype.h
-@@ -44,7 +44,7 @@
- #define	__CTYPE_H_
- 
- #include <sys/cdefs.h>
--#include <sys/_types.h>
-+#include <sys/types.h>
- 
- #define	_CTYPE_A	0x00000100L		/* Alpha */
- #define	_CTYPE_C	0x00000200L		/* Control */
-diff --git a/lib/libc/locale/collate.h b/lib/libc/locale/collate.h
-index 2d3723b49f5b..6bbff732b9d7 100644
---- a/lib/libc/locale/collate.h
-+++ b/lib/libc/locale/collate.h
-@@ -36,6 +36,7 @@
- #ifndef _COLLATE_H_
- #define	_COLLATE_H_
- 
-+#include <stdint.h>
- #include <sys/cdefs.h>
- #include <sys/types.h>
- #include <limits.h>
-diff --git a/usr.bin/localedef/charmap.c b/usr.bin/localedef/charmap.c
-index 44b7e3292eae..79c30b7cf372 100644
---- a/usr.bin/localedef/charmap.c
-+++ b/usr.bin/localedef/charmap.c
-@@ -31,6 +31,7 @@
- /*
-  * CHARMAP file handling for localedef.
-  */
-+#include <stdint.h>
- #include <sys/cdefs.h>
- #include <sys/types.h>
- #include <sys/tree.h>
-diff --git a/usr.bin/localedef/collate.c b/usr.bin/localedef/collate.c
-index 2a080773a95e..3f0030c638f5 100644
---- a/usr.bin/localedef/collate.c
-+++ b/usr.bin/localedef/collate.c
-@@ -31,6 +31,7 @@
- /*
-  * LC_COLLATE database generation routines for localedef.
-  */
-+#include <stdint.h>
- #include <sys/cdefs.h>
- #include <sys/types.h>
- #include <sys/tree.h>
-diff --git a/usr.bin/localedef/ctype.c b/usr.bin/localedef/ctype.c
-index ab7b76e57b2d..846c6d6480a8 100644
---- a/usr.bin/localedef/ctype.c
-+++ b/usr.bin/localedef/ctype.c
-@@ -32,6 +32,7 @@
- /*
-  * LC_CTYPE database generation routines for localedef.
-  */
-+#include <stdint.h>
- #include <sys/cdefs.h>
- #include <sys/tree.h>
- 
-diff --git a/usr.bin/localedef/localedef.c b/usr.bin/localedef/localedef.c
-index 5ff146d6f655..ed69aa1f0c0e 100644
---- a/usr.bin/localedef/localedef.c
-+++ b/usr.bin/localedef/localedef.c
-@@ -32,7 +32,7 @@
-  * POSIX localedef.
-  */
- #include <sys/cdefs.h>
--#include <sys/endian.h>
-+#include <endian.h>
- #include <sys/stat.h>
- #include <sys/types.h>
- 
-diff --git a/usr.bin/localedef/messages.c b/usr.bin/localedef/messages.c
-index 6b8eb9d684dd..0155821d0e56 100644
---- a/usr.bin/localedef/messages.c
-+++ b/usr.bin/localedef/messages.c
-@@ -31,6 +31,7 @@
- /*
-  * LC_MESSAGES database generation routines for localedef.
-  */
-+#include <stdint.h>
- #include <sys/cdefs.h>
- #include <stdio.h>
- #include <stdlib.h>
-diff --git a/usr.bin/localedef/monetary.c b/usr.bin/localedef/monetary.c
-index 7a77ac7e256c..7636c4deca1f 100644
---- a/usr.bin/localedef/monetary.c
-+++ b/usr.bin/localedef/monetary.c
-@@ -31,6 +31,7 @@
- /*
-  * LC_MONETARY database generation routines for localedef.
-  */
-+#include <stdint.h>
- #include <sys/cdefs.h>
- #include <stdio.h>
- #include <stdlib.h>
-diff --git a/usr.bin/localedef/numeric.c b/usr.bin/localedef/numeric.c
-index 5533b7c10e1a..9c47494f815c 100644
---- a/usr.bin/localedef/numeric.c
-+++ b/usr.bin/localedef/numeric.c
-@@ -31,6 +31,7 @@
- /*
-  * LC_NUMERIC database generation routines for localedef.
-  */
-+#include <stdint.h>
- #include <sys/cdefs.h>
- #include <stdio.h>
- #include <stdlib.h>
-diff --git a/usr.bin/localedef/parser.y b/usr.bin/localedef/parser.y
-index 23b3b54f8a6e..e01330f0152d 100644
---- a/usr.bin/localedef/parser.y
-+++ b/usr.bin/localedef/parser.y
-@@ -33,6 +33,7 @@
-  * POSIX localedef grammar.
-  */
- 
-+#include <stdint.h>
- #include <wchar.h>
- #include <stdio.h>
- #include <limits.h>
-diff --git a/usr.bin/localedef/scanner.c b/usr.bin/localedef/scanner.c
-index c6d45a993f28..b17670ef4b4a 100644
---- a/usr.bin/localedef/scanner.c
-+++ b/usr.bin/localedef/scanner.c
-@@ -32,6 +32,7 @@
-  * This file contains the "scanner", which tokenizes the input files
-  * for localedef for processing by the higher level grammar processor.
-  */
-+#include <stdint.h>
- #include <sys/cdefs.h>
- #include <stdio.h>
- #include <stdlib.h>
-diff --git a/usr.bin/localedef/time.c b/usr.bin/localedef/time.c
-index 7a56e244c921..0e409a742d0a 100644
---- a/usr.bin/localedef/time.c
-+++ b/usr.bin/localedef/time.c
-@@ -31,6 +31,7 @@
- /*
-  * LC_TIME database generation routines for localedef.
-  */
-+#include <stdint.h>
- #include <sys/cdefs.h>
- #include <stdio.h>
- #include <stdlib.h>
-diff --git a/usr.bin/localedef/wide.c b/usr.bin/localedef/wide.c
-index 062e120e6912..a199cddb198d 100644
---- a/usr.bin/localedef/wide.c
-+++ b/usr.bin/localedef/wide.c
-@@ -34,6 +34,7 @@
-  * to the wide character forms used internally by libc.  Unfortunately,
-  * this approach means that we need a method for each and every encoding.
-  */
-+#include <stdint.h>
- #include <sys/cdefs.h>
- #include <ctype.h>
- #include <stdlib.h>
diff --git a/pkgs/os-specific/bsd/freebsd/patches/14.0/mount-use-path.patch b/pkgs/os-specific/bsd/freebsd/patches/14.0/mount-use-path.patch
deleted file mode 100644
index 614c327dda69..000000000000
--- a/pkgs/os-specific/bsd/freebsd/patches/14.0/mount-use-path.patch
+++ /dev/null
@@ -1,18 +0,0 @@
-diff --git a/sbin/mount/mount.c b/sbin/mount/mount.c
-index 2fcc94e40818..7de6da1bb20e 100644
---- a/sbin/mount/mount.c
-+++ b/sbin/mount/mount.c
-@@ -155,12 +155,9 @@ exec_mountprog(const char *name, const char *execname, char *const argv[])
- 		EXIT(1);
- 	case 0:					/* Child. */
- 		/* Go find an executable. */
--		execvP(execname, _PATH_SYSPATH, argv);
-+		execvp(execname, argv);
- 		if (errno == ENOENT) {
- 			xo_warn("exec %s not found", execname);
--			if (execname[0] != '/') {
--				xo_warnx("in path: %s", _PATH_SYSPATH);
--			}
- 		}
- 		EXIT(1);
- 	default:				/* Parent. */
diff --git a/pkgs/os-specific/bsd/freebsd/patches/14.0/mtree-Makefile.patch b/pkgs/os-specific/bsd/freebsd/patches/14.0/mtree-Makefile.patch
deleted file mode 100644
index 2a6e560d1d28..000000000000
--- a/pkgs/os-specific/bsd/freebsd/patches/14.0/mtree-Makefile.patch
+++ /dev/null
@@ -1,13 +0,0 @@
---- a/contrib/mtree/Makefile	2023-12-04 23:02:13.919144141 -0700
-+++ b/contrib/mtree/Makefile		2023-12-04 23:02:58.371810109 -0700
-@@ -10,8 +10,8 @@
- SRCS=  compare.c crc.c create.c excludes.c misc.c mtree.c spec.c specspec.c \
-        verify.c getid.c pack_dev.c only.c
- .if (${HOSTPROG:U} == "")
--DPADD+= ${LIBUTIL}
--LDADD+= -lutil
-+LIBADD+= ${LIBUTIL}
-+#LIBADD+= -lutil
- .endif
-
- CPPFLAGS+=	-I${NETBSDSRCDIR}/sbin/mknod
diff --git a/pkgs/os-specific/bsd/freebsd/patches/14.0/no-perms-BSD.include.dist.patch b/pkgs/os-specific/bsd/freebsd/patches/14.0/no-perms-BSD.include.dist.patch
deleted file mode 100644
index 985617ee0f45..000000000000
--- a/pkgs/os-specific/bsd/freebsd/patches/14.0/no-perms-BSD.include.dist.patch
+++ /dev/null
@@ -1,11 +0,0 @@
---- a/etc/mtree/BSD.include.dist
-+++ b/etc/mtree/BSD.include.dist
-@@ -3,7 +3,7 @@
- # Please see the file src/etc/mtree/README before making changes to this file.
- #
- 
--/set type=dir uname=root gname=wheel mode=0755
-+/set type=dir
- .
-     arpa
-     ..
diff --git a/pkgs/os-specific/bsd/freebsd/patches/14.0/rc-user.patch b/pkgs/os-specific/bsd/freebsd/patches/14.0/rc-user.patch
deleted file mode 100644
index 27e8f9a13f21..000000000000
--- a/pkgs/os-specific/bsd/freebsd/patches/14.0/rc-user.patch
+++ /dev/null
@@ -1,17 +0,0 @@
-diff --git a/libexec/rc/rc b/libexec/rc/rc
-index 0ea61a4b2c0a..d9bfb228224c 100644
---- a/libexec/rc/rc
-+++ b/libexec/rc/rc
-@@ -87,6 +87,12 @@ if ! [ -e ${firstboot_sentinel} ]; then
- 	skip_firstboot="-s firstboot"
- fi
- 
-+if [ -z "$USER_LOGIN" ]; then
-+        skip="$skip -s user"
-+else
-+        skip="$skip -k user"
-+fi
-+
- # Do a first pass to get everything up to $early_late_divider so that
- # we can do a second pass that includes $local_startup directories
- #
diff --git a/pkgs/os-specific/bsd/freebsd/patches/14.0/rtld-no-force--lcompiler-rt.patch b/pkgs/os-specific/bsd/freebsd/patches/14.0/rtld-no-force--lcompiler-rt.patch
deleted file mode 100644
index 45f0d0c51eec..000000000000
--- a/pkgs/os-specific/bsd/freebsd/patches/14.0/rtld-no-force--lcompiler-rt.patch
+++ /dev/null
@@ -1,10 +0,0 @@
---- a/libexec/rtld-elf/Makefile
-+++ b/libexec/rtld-elf/Makefile
-@@ -86,7 +86,6 @@ 
- 
- # Some of the required math functions (div & mod) are implemented in
- # libcompiler_rt on some architectures.
--LIBADD+=	compiler_rt
- 
- .include <bsd.prog.mk>
- ${PROG_FULL}:  ${VERSION_MAP}
diff --git a/pkgs/os-specific/bsd/freebsd/patches/14.0/sys-gnu-date.patch b/pkgs/os-specific/bsd/freebsd/patches/14.0/sys-gnu-date.patch
deleted file mode 100644
index 2356446baf85..000000000000
--- a/pkgs/os-specific/bsd/freebsd/patches/14.0/sys-gnu-date.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/sys/conf/newvers.sh b/sys/conf/newvers.sh
-index c594724d814..d5287c7b992 100644
---- a/sys/conf/newvers.sh
-+++ b/sys/conf/newvers.sh
-@@ -177,7 +177,7 @@ u=${USER:-root}
- d=$(pwd)
- h=${HOSTNAME:-$(hostname)}
- if [ -n "$SOURCE_DATE_EPOCH" ]; then
--	if ! t=$(date -r $SOURCE_DATE_EPOCH 2>/dev/null); then
-+	if ! t=$(date -d @$SOURCE_DATE_EPOCH 2>/dev/null); then
- 		echo "Invalid SOURCE_DATE_EPOCH" >&2
- 		exit 1
- 	fi
diff --git a/pkgs/os-specific/bsd/freebsd/patches/14.0/sys-no-explicit-intrinsics-dep.patch b/pkgs/os-specific/bsd/freebsd/patches/14.0/sys-no-explicit-intrinsics-dep.patch
deleted file mode 100644
index 5cf926d4519b..000000000000
--- a/pkgs/os-specific/bsd/freebsd/patches/14.0/sys-no-explicit-intrinsics-dep.patch
+++ /dev/null
@@ -1,42 +0,0 @@
---- a/sys/modules/aesni/Makefile	2023-12-16 09:19:28.454892154 -0700
-+++ b/sys/Modules/aesni/Makefile	2023-12-16 09:19:41.975047684 -0700
-@@ -1,6 +1,5 @@
- 
- .PATH: ${SRCTOP}/sys/crypto/aesni
--.PATH: ${SRCTOP}/contrib/llvm-project/clang/lib/Headers
- 
- KMOD=	aesni
- SRCS=	aesni.c
-@@ -39,8 +38,8 @@
- aesni_ghash.o: aesni.h
- aesni_wrap.o: aesni.h
- aesni_ccm.o: aesni.h
--intel_sha1.o: sha_sse.h immintrin.h shaintrin.h tmmintrin.h xmmintrin.h
--intel_sha256.o: sha_sse.h immintrin.h shaintrin.h tmmintrin.h xmmintrin.h
-+intel_sha1.o: sha_sse.h
-+intel_sha256.o: sha_sse.h
- 
- .include <bsd.kmod.mk>
- 
-diff --git a/sys/modules/blake2/Makefile b/sys/modules/blake2/Makefile
-index e4b3fb9f126..5bfd9c2ae02 100644
---- a/sys/modules/blake2/Makefile
-+++ b/sys/modules/blake2/Makefile
-@@ -3,7 +3,6 @@
- .PATH:	${SRCTOP}/sys/contrib/libb2
- .PATH:	${SRCTOP}/sys/crypto/blake2
- .PATH:	${SRCTOP}/sys/opencrypto
--.PATH:	${SRCTOP}/contrib/llvm-project/clang/lib/Headers
- 
- KMOD	= blake2
- 
-@@ -64,8 +63,7 @@ ${src:S/.c/.o/}: ${src}
- 	    -D_MM_MALLOC_H_INCLUDED -Wno-unused-function ${.IMPSRC}
- 	${CTFCONVERT_CMD}
- 
--${src:S/.c/.o/}: intrin.h emmintrin.h tmmintrin.h smmintrin.h immintrin.h \
--    x86intrin.h ${SRCS:M*.h}
-+${src:S/.c/.o/}: ${SRCS:M*.h}
- .endfor
- 
- # FreeBSD-specific sources:
diff --git a/pkgs/os-specific/bsd/freebsd/patches/14.0/tinfo-host-cc.patch b/pkgs/os-specific/bsd/freebsd/patches/14.0/tinfo-host-cc.patch
deleted file mode 100644
index 6446322a8a0a..000000000000
--- a/pkgs/os-specific/bsd/freebsd/patches/14.0/tinfo-host-cc.patch
+++ /dev/null
@@ -1,15 +0,0 @@
---- a/lib/ncurses/tinfo/Makefile	2023-12-26 23:02:07.827892619 -0800
-+++ b/lib/ncurses/tinfo/Makefile	2023-12-26 23:01:24.175546100 -0800
-@@ -282,10 +282,10 @@
- build-tools: make_hash make_keys
- 
- make_keys: make_keys.c names.c ncurses_def.h ${HEADERS} ${BUILD_TOOLS_META}
--	${CC:N${CCACHE_BIN}} -o $@ ${CFLAGS} ${NCURSES_DIR}/ncurses/tinfo/make_keys.c
-+	${CC_HOST:N${CCACHE_BIN}} -o $@ ${CFLAGS} ${NCURSES_DIR}/ncurses/tinfo/make_keys.c
- 
- make_hash: make_hash.c hashsize.h ncurses_def.h ${HEADERS} ${BUILD_TOOLS_META}
--	${CC:N${CCACHE_BIN}} -o $@ ${CFLAGS} -DMAIN_PROGRAM \
-+	${CC_HOST:N${CCACHE_BIN}} -o $@ ${CFLAGS} -DMAIN_PROGRAM \
- 		${NCURSES_DIR}/ncurses/tinfo/make_hash.c
- .endif
- .if ${MK_DIRDEPS_BUILD} == "yes" && ${MACHINE} != "host"
diff --git a/pkgs/os-specific/bsd/freebsd/patches/14.1/bmake-no-compiler-rt.patch b/pkgs/os-specific/bsd/freebsd/patches/14.1/bmake-no-compiler-rt.patch
new file mode 100644
index 000000000000..f43d87c01e54
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/patches/14.1/bmake-no-compiler-rt.patch
@@ -0,0 +1,11 @@
+--- a/share/mk/src.libnames.mk	2023-12-21 23:56:50.767042385 -0800
++++ b/share/mk/src.libnames.mk	2023-12-21 23:56:39.671089506 -0800
+@@ -392,7 +392,7 @@
+ _DP_ztest=	geom m nvpair umem zpool pthread avl zfs_core spl zutil zfs uutil icp
+ # The libc dependencies are not strictly needed but are defined to make the
+ # assert happy.
+-_DP_c=		compiler_rt
++_DP_c=		
+ # Use libssp_nonshared only on i386 and power*.  Other archs emit direct calls
+ # to __stack_chk_fail, not __stack_chk_fail_local provided by libssp_nonshared.
+ .if ${MK_SSP} != "no" && \
diff --git a/pkgs/os-specific/bsd/freebsd/patches/14.1/compat-fix-typedefs-locations.patch b/pkgs/os-specific/bsd/freebsd/patches/14.1/compat-fix-typedefs-locations.patch
new file mode 100644
index 000000000000..3336a2504e58
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/patches/14.1/compat-fix-typedefs-locations.patch
@@ -0,0 +1,32 @@
+--- a/tools/build/cross-build/include/common/sys/_types.h
++++ b/tools/build/cross-build/include/common/sys/_types.h
+@@ -47,3 +47,6 @@
+  * Neither GLibc nor macOS define __va_list but many FreeBSD headers require it.
+  */
+ typedef __builtin_va_list __va_list;
++
++typedef __UINTPTR_TYPE__ __uintptr_t;
++typedef __INTPTR_TYPE__ __intptr_t;
+--- a/tools/build/cross-build/include/common/sys/types.h
++++ b/tools/build/cross-build/include/common/sys/types.h
+@@ -49,9 +49,6 @@
+ #include <sys/sysmacros.h>
+ #endif
+ 
+-typedef __UINTPTR_TYPE__ __uintptr_t;
+-typedef __INTPTR_TYPE__ __intptr_t;
+-
+ /* needed for gencat */
+ typedef int __nl_item;
+ 
+--- a/tools/build/cross-build/include/linux/sys/types.h
++++ b/tools/build/cross-build/include/linux/sys/types.h
+@@ -39,6 +39,8 @@
+ 
+ #include_next <sys/types.h>
+ 
++#include <sys/_types.h>
++
+ #ifndef __size_t
+ typedef __SIZE_TYPE__ __size_t;
+ #endif
diff --git a/pkgs/os-specific/bsd/freebsd/patches/14.1/compat-install-dirs.patch b/pkgs/os-specific/bsd/freebsd/patches/14.1/compat-install-dirs.patch
new file mode 100644
index 000000000000..4bc21cf8eb14
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/patches/14.1/compat-install-dirs.patch
@@ -0,0 +1,40 @@
+diff --git a/tools/build/Makefile b/tools/build/Makefile
+index 948a5f9dfdb..592af84eeae 100644
+--- a/tools/build/Makefile
++++ b/tools/build/Makefile
+@@ -327,14 +327,14 @@ host-symlinks:
+ # and cross-tools stages. We do this here using mkdir since mtree may not exist
+ # yet (this happens if we are crossbuilding from Linux/Mac).
+ INSTALLDIR_LIST= \
+-	bin \
+-	lib/geom \
+-	usr/include/casper \
+-	usr/include/private/ucl \
+-	usr/include/private/zstd \
+-	usr/lib \
+-	usr/libdata/pkgconfig \
+-	usr/libexec
++	${BINDIR} \
++	${LIBDIR}/geom \
++	${INCLUDEDIR}/casper \
++	${INCLUDEDIR}/private/ucl \
++	${INCLUDEDIR}/private/zstd \
++	${LIBDIR} \
++	${LIBDIR}/libdata/pkgconfig \
++	${LIBEXECDIR}
+ 
+ installdirs:
+ 	mkdir -p ${INSTALLDIR_LIST:S,^,${DESTDIR}/,}
+@@ -352,9 +352,9 @@ installdirs:
+ 	    rm -rf "${DESTDIR}/${_dir}"; \
+ 	fi
+ .endfor
+-	ln -sfn bin ${DESTDIR}/sbin
+-	ln -sfn ../bin ${DESTDIR}/usr/bin
+-	ln -sfn ../bin ${DESTDIR}/usr/sbin
++	ln -sfn bin ${DESTDIR}/${SBINDIR}
++	ln -sfn ../bin ${DESTDIR}/${BINDIR}
++	ln -sfn ../bin ${DESTDIR}/${SBINDIR}
+ .for _group in ${INCSGROUPS:NINCS}
+ 	mkdir -p "${DESTDIR}/${${_group}DIR}"
+ .endfor
diff --git a/pkgs/os-specific/bsd/freebsd/patches/14.1/fsck-path.patch b/pkgs/os-specific/bsd/freebsd/patches/14.1/fsck-path.patch
new file mode 100644
index 000000000000..d1e49d20103b
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/patches/14.1/fsck-path.patch
@@ -0,0 +1,18 @@
+diff --git a/sbin/fsck/fsck.c b/sbin/fsck/fsck.c
+index 3757ed062ba5..584ada116386 100644
+--- a/sbin/fsck/fsck.c
++++ b/sbin/fsck/fsck.c
+@@ -375,11 +375,8 @@ checkfs(const char *pvfstype, const char *spec, const char *mntpt,
+ 			_exit(0);
+ 
+ 		/* Go find an executable. */
+-		execvP(execbase, _PATH_SYSPATH, __DECONST(char * const *, argv));
+-		if (spec)
+-			warn("exec %s for %s in %s", execbase, spec, _PATH_SYSPATH);
+-		else
+-			warn("exec %s in %s", execbase, _PATH_SYSPATH);
++		execvp(execbase, __DECONST(char * const *, argv));
++		warn("exec %s not found", execbase);
+ 		_exit(1);
+ 		/* NOTREACHED */
+ 
diff --git a/pkgs/os-specific/bsd/freebsd/patches/14.1/install-bootstrap-Makefile.patch b/pkgs/os-specific/bsd/freebsd/patches/14.1/install-bootstrap-Makefile.patch
new file mode 100644
index 000000000000..a69c5501ddd1
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/patches/14.1/install-bootstrap-Makefile.patch
@@ -0,0 +1,11 @@
+--- a/usr.bin/xinstall/Makefile	2023-09-23 19:18:49.165192183 -0700
++++ b/usr.bin/xinstall/Makefile	2023-12-06 17:06:57.836888028 -0700
+@@ -14,7 +14,7 @@
+ CFLAGS+=	-I${SRCTOP}/lib/libnetbsd
+ 
+ LIBADD=		md
+-CFLAGS+=	-DWITH_MD5 -DWITH_RIPEMD160
++CFLAGS+=		-I${BSDSRCDIR}/contrib/libc-vis -I${BSDSRCDIR}/lib/libnetbsd
+ 
+ .ifdef BOOTSTRAPPING
+ # For the bootstrap we disable copy_file_range()
diff --git a/pkgs/os-specific/bsd/freebsd/patches/14.1/libc-msun-arch-subdir.patch b/pkgs/os-specific/bsd/freebsd/patches/14.1/libc-msun-arch-subdir.patch
new file mode 100644
index 000000000000..4a69e85a986a
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/patches/14.1/libc-msun-arch-subdir.patch
@@ -0,0 +1,11 @@
+--- a/lib/libc/Makefile
++++ b/lib/libc/Makefile
+@@ -194,7 +194,7 @@ SUBDIR.${MK_TESTS}+= tests
+ # recording a build dependency
+ CFLAGS+= -I${SRCTOP}/lib/libutil
+ # Same issue with libm
+-MSUN_ARCH_SUBDIR != ${MAKE} -B -C ${SRCTOP}/lib/msun -V ARCH_SUBDIR
++MSUN_ARCH_SUBDIR = ${MACHINE_CPUARCH:S/i386/i387/}
+ # unfortunately msun/src contains both private and public headers
+ CFLAGS+= -I${SRCTOP}/lib/msun/${MSUN_ARCH_SUBDIR}
+ .if ${MACHINE_CPUARCH} == "i386" || ${MACHINE_CPUARCH} == "amd64"
diff --git a/pkgs/os-specific/bsd/freebsd/patches/14.1/libc-no-force--lcompiler-rt.patch b/pkgs/os-specific/bsd/freebsd/patches/14.1/libc-no-force--lcompiler-rt.patch
new file mode 100644
index 000000000000..60176fb73cf7
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/patches/14.1/libc-no-force--lcompiler-rt.patch
@@ -0,0 +1,10 @@
+--- a/lib/libc/Makefile
++++ b/lib/libc/Makefile
+@@ -58,7 +58,6 @@ CFLAGS+=${CANCELPOINTS_CFLAGS}
+ # Link with static libcompiler_rt.a.
+ #
+ LDFLAGS+= -nodefaultlibs
+-LIBADD+=	compiler_rt
+ 
+ .if ${MK_SSP} != "no" && \
+     (${LIBC_ARCH} == "i386" || ${MACHINE_ARCH:Mpower*} != "")
diff --git a/pkgs/os-specific/bsd/freebsd/patches/14.1/libcxxrt-headers.patch b/pkgs/os-specific/bsd/freebsd/patches/14.1/libcxxrt-headers.patch
new file mode 100644
index 000000000000..a1418bd49975
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/patches/14.1/libcxxrt-headers.patch
@@ -0,0 +1,11 @@
+--- freebsd/lib/libcxxrt/Makefile	2024-05-30 14:27:42.328086005 -0700
++++ freebsd/lib/libcxxrt/Makefile.mod	2024-05-30 14:27:48.048014581 -0700
+@@ -19,6 +19,8 @@
+ SRCS+=		terminate.cc
+ SRCS+=		typeinfo.cc
+ 
++INCS+=cxxabi.h
++
+ WARNS?=		0
+ CFLAGS+=	-isystem ${SRCDIR} -nostdinc++
+ CXXSTD?=	c++14
diff --git a/pkgs/os-specific/bsd/freebsd/patches/14.1/libifconfig-no-internal.patch b/pkgs/os-specific/bsd/freebsd/patches/14.1/libifconfig-no-internal.patch
new file mode 100644
index 000000000000..a84ca0ff89ff
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/patches/14.1/libifconfig-no-internal.patch
@@ -0,0 +1,36 @@
+diff --git a/lib/libifconfig/Makefile b/lib/libifconfig/Makefile
+index 6bdb202bec1d..ebc626901cfc 100644
+--- a/lib/libifconfig/Makefile
++++ b/lib/libifconfig/Makefile
+@@ -1,7 +1,6 @@
+ 
+ PACKAGE=	lib${LIB}
+ LIB=		ifconfig
+-INTERNALLIB=	true
+ 
+ LIBADD=		m
+ 
+@@ -36,8 +35,8 @@ SRCS+=	${GEN}
+ CLEANFILES+= ${GEN}
+ 
+ # If libifconfig become public uncomment those two lines
+-#INCSDIR=	${INCLUDEDIR}
+-#INCS=		libifconfig.h libifconfig_sfp.h libifconfig_sfp_tables.h
++INCSDIR=	${INCLUDEDIR}
++INCS=		libifconfig.h libifconfig_sfp.h libifconfig_sfp_tables.h
+ 
+ #MAN=		libifconfig.3
+ 
+diff --git a/lib/libifconfig/Symbol.map b/lib/libifconfig/Symbol.map
+index 2d80fb31652a..8b08947112e5 100644
+--- a/lib/libifconfig/Symbol.map
++++ b/lib/libifconfig/Symbol.map
+@@ -2,6 +2,8 @@ FBSD_1.6 {
+ 	ifconfig_bridge_get_bridge_status;
+ 	ifconfig_bridge_free_bridge_status;
+ 	ifconfig_carp_get_info;
++	ifconfig_carp_get_vhid;
++	ifconfig_carp_set_info;
+ 	ifconfig_close;
+ 	ifconfig_create_interface;
+ 	ifconfig_create_interface_vlan;
diff --git a/pkgs/os-specific/bsd/freebsd/patches/14.1/libnetbsd-do-install.patch b/pkgs/os-specific/bsd/freebsd/patches/14.1/libnetbsd-do-install.patch
new file mode 100644
index 000000000000..a7bd032d2be5
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/patches/14.1/libnetbsd-do-install.patch
@@ -0,0 +1,32 @@
+diff --git a/Makefile b/Makefile
+index 22710f3d933..22effc848cf 100644
+--- a/lib/libnetbsd/Makefile
++++ b/lib/libnetbsd/Makefile
+@@ -9,6 +9,26 @@ CFLAGS+=	-I${.CURDIR}
+ 
+ SRCS+=	efun.c sockaddr_snprintf.c strsuftoll.c util.c util.h
+ 
+-INTERNALLIB=
++INCSGROUPS= INCS SYSINCS NETINETINCS
++
++INCS+= \
++	glob.h \
++	pthread.h \
++	rmd160.h \
++	sha1.h \
++	sha2.h \
++	stdlib.h \
++	util.h
++
++SYSINCSDIR= ${INCLUDEDIR}/sys
++SYSINCS+= \
++	sys/cdefs.h \
++	sys/event.h \
++	sys/types.h \
++	sys/wait.h
++
++NETINETINCSDIR= ${INCLUDEDIR}/netinet
++NETINETINCS+= \
++	netinet/in.h
+ 
+ .include <bsd.lib.mk>
diff --git a/pkgs/os-specific/bsd/freebsd/patches/14.1/librpcsvc-include-subdir.patch b/pkgs/os-specific/bsd/freebsd/patches/14.1/librpcsvc-include-subdir.patch
new file mode 100644
index 000000000000..38e06682869f
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/patches/14.1/librpcsvc-include-subdir.patch
@@ -0,0 +1,11 @@
+--- a/lib/librpcsvc/Makefile
++++ b/lib/librpcsvc/Makefile
+@@ -20,7 +20,7 @@ OTHERSRCS+= yp_passwd.c yp_update.c
+ 
+ RPCCOM=	RPCGEN_CPP=${CPP:Q} rpcgen -C
+ 
+-INCDIRS= -I${SYSROOT:U${DESTDIR}}/usr/include/rpcsvc
++INCDIRS= -I${INCLUDEDIR}/rpcsvc
+ 
+ CFLAGS+= -DYP ${INCDIRS}
+ 
diff --git a/pkgs/os-specific/bsd/freebsd/patches/14.1/localedef.patch b/pkgs/os-specific/bsd/freebsd/patches/14.1/localedef.patch
new file mode 100644
index 000000000000..4800879ab0bd
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/patches/14.1/localedef.patch
@@ -0,0 +1,158 @@
+diff --git a/include/_ctype.h b/include/_ctype.h
+index 91e6b1d14f6b..a6896b598da3 100644
+--- a/include/_ctype.h
++++ b/include/_ctype.h
+@@ -44,7 +44,7 @@
+ #define	__CTYPE_H_
+ 
+ #include <sys/cdefs.h>
+-#include <sys/_types.h>
++#include <sys/types.h>
+ 
+ #define	_CTYPE_A	0x00000100L		/* Alpha */
+ #define	_CTYPE_C	0x00000200L		/* Control */
+diff --git a/lib/libc/locale/collate.h b/lib/libc/locale/collate.h
+index 2d3723b49f5b..6bbff732b9d7 100644
+--- a/lib/libc/locale/collate.h
++++ b/lib/libc/locale/collate.h
+@@ -36,6 +36,7 @@
+ #ifndef _COLLATE_H_
+ #define        _COLLATE_H_
+ 
++#include <stdint.h>
+ #include <sys/types.h>
+ #include <limits.h>
+ #include "xlocale_private.h"
+diff --git a/usr.bin/localedef/charmap.c b/usr.bin/localedef/charmap.c
+index 44b7e3292eae..79c30b7cf372 100644
+--- a/usr.bin/localedef/charmap.c
++++ b/usr.bin/localedef/charmap.c
+@@ -31,6 +31,7 @@
+ /*
+  * CHARMAP file handling for localedef.
+  */
++#include <stdint.h>
+ #include <sys/cdefs.h>
+ #include <sys/types.h>
+ #include <sys/tree.h>
+diff --git a/usr.bin/localedef/collate.c b/usr.bin/localedef/collate.c
+index 2a080773a95e..3f0030c638f5 100644
+--- a/usr.bin/localedef/collate.c
++++ b/usr.bin/localedef/collate.c
+@@ -31,6 +31,7 @@
+ /*
+  * LC_COLLATE database generation routines for localedef.
+  */
++#include <stdint.h>
+ #include <sys/cdefs.h>
+ #include <sys/types.h>
+ #include <sys/tree.h>
+diff --git a/usr.bin/localedef/ctype.c b/usr.bin/localedef/ctype.c
+index ab7b76e57b2d..846c6d6480a8 100644
+--- a/usr.bin/localedef/ctype.c
++++ b/usr.bin/localedef/ctype.c
+@@ -32,6 +32,7 @@
+ /*
+  * LC_CTYPE database generation routines for localedef.
+  */
++#include <stdint.h>
+ #include <sys/cdefs.h>
+ #include <sys/tree.h>
+ 
+diff --git a/usr.bin/localedef/localedef.c b/usr.bin/localedef/localedef.c
+index 5ff146d6f655..ed69aa1f0c0e 100644
+--- a/usr.bin/localedef/localedef.c
++++ b/usr.bin/localedef/localedef.c
+@@ -32,7 +32,7 @@
+  * POSIX localedef.
+  */
+ #include <sys/cdefs.h>
+-#include <sys/endian.h>
++#include <endian.h>
+ #include <sys/stat.h>
+ #include <sys/types.h>
+ 
+diff --git a/usr.bin/localedef/messages.c b/usr.bin/localedef/messages.c
+index 6b8eb9d684dd..0155821d0e56 100644
+--- a/usr.bin/localedef/messages.c
++++ b/usr.bin/localedef/messages.c
+@@ -31,6 +31,7 @@
+ /*
+  * LC_MESSAGES database generation routines for localedef.
+  */
++#include <stdint.h>
+ #include <sys/cdefs.h>
+ #include <stdio.h>
+ #include <stdlib.h>
+diff --git a/usr.bin/localedef/monetary.c b/usr.bin/localedef/monetary.c
+index 7a77ac7e256c..7636c4deca1f 100644
+--- a/usr.bin/localedef/monetary.c
++++ b/usr.bin/localedef/monetary.c
+@@ -31,6 +31,7 @@
+ /*
+  * LC_MONETARY database generation routines for localedef.
+  */
++#include <stdint.h>
+ #include <sys/cdefs.h>
+ #include <stdio.h>
+ #include <stdlib.h>
+diff --git a/usr.bin/localedef/numeric.c b/usr.bin/localedef/numeric.c
+index 5533b7c10e1a..9c47494f815c 100644
+--- a/usr.bin/localedef/numeric.c
++++ b/usr.bin/localedef/numeric.c
+@@ -31,6 +31,7 @@
+ /*
+  * LC_NUMERIC database generation routines for localedef.
+  */
++#include <stdint.h>
+ #include <sys/cdefs.h>
+ #include <stdio.h>
+ #include <stdlib.h>
+diff --git a/usr.bin/localedef/parser.y b/usr.bin/localedef/parser.y
+index 23b3b54f8a6e..e01330f0152d 100644
+--- a/usr.bin/localedef/parser.y
++++ b/usr.bin/localedef/parser.y
+@@ -33,6 +33,7 @@
+  * POSIX localedef grammar.
+  */
+ 
++#include <stdint.h>
+ #include <wchar.h>
+ #include <stdio.h>
+ #include <limits.h>
+diff --git a/usr.bin/localedef/scanner.c b/usr.bin/localedef/scanner.c
+index c6d45a993f28..b17670ef4b4a 100644
+--- a/usr.bin/localedef/scanner.c
++++ b/usr.bin/localedef/scanner.c
+@@ -32,6 +32,7 @@
+  * This file contains the "scanner", which tokenizes the input files
+  * for localedef for processing by the higher level grammar processor.
+  */
++#include <stdint.h>
+ #include <sys/cdefs.h>
+ #include <stdio.h>
+ #include <stdlib.h>
+diff --git a/usr.bin/localedef/time.c b/usr.bin/localedef/time.c
+index 7a56e244c921..0e409a742d0a 100644
+--- a/usr.bin/localedef/time.c
++++ b/usr.bin/localedef/time.c
+@@ -31,6 +31,7 @@
+ /*
+  * LC_TIME database generation routines for localedef.
+  */
++#include <stdint.h>
+ #include <sys/cdefs.h>
+ #include <stdio.h>
+ #include <stdlib.h>
+diff --git a/usr.bin/localedef/wide.c b/usr.bin/localedef/wide.c
+index 062e120e6912..a199cddb198d 100644
+--- a/usr.bin/localedef/wide.c
++++ b/usr.bin/localedef/wide.c
+@@ -34,6 +34,7 @@
+  * to the wide character forms used internally by libc.  Unfortunately,
+  * this approach means that we need a method for each and every encoding.
+  */
++#include <stdint.h>
+ #include <sys/cdefs.h>
+ #include <ctype.h>
+ #include <stdlib.h>
diff --git a/pkgs/os-specific/bsd/freebsd/patches/14.1/mount-use-path.patch b/pkgs/os-specific/bsd/freebsd/patches/14.1/mount-use-path.patch
new file mode 100644
index 000000000000..614c327dda69
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/patches/14.1/mount-use-path.patch
@@ -0,0 +1,18 @@
+diff --git a/sbin/mount/mount.c b/sbin/mount/mount.c
+index 2fcc94e40818..7de6da1bb20e 100644
+--- a/sbin/mount/mount.c
++++ b/sbin/mount/mount.c
+@@ -155,12 +155,9 @@ exec_mountprog(const char *name, const char *execname, char *const argv[])
+ 		EXIT(1);
+ 	case 0:					/* Child. */
+ 		/* Go find an executable. */
+-		execvP(execname, _PATH_SYSPATH, argv);
++		execvp(execname, argv);
+ 		if (errno == ENOENT) {
+ 			xo_warn("exec %s not found", execname);
+-			if (execname[0] != '/') {
+-				xo_warnx("in path: %s", _PATH_SYSPATH);
+-			}
+ 		}
+ 		EXIT(1);
+ 	default:				/* Parent. */
diff --git a/pkgs/os-specific/bsd/freebsd/patches/14.1/mtree-Makefile.patch b/pkgs/os-specific/bsd/freebsd/patches/14.1/mtree-Makefile.patch
new file mode 100644
index 000000000000..2a6e560d1d28
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/patches/14.1/mtree-Makefile.patch
@@ -0,0 +1,13 @@
+--- a/contrib/mtree/Makefile	2023-12-04 23:02:13.919144141 -0700
++++ b/contrib/mtree/Makefile		2023-12-04 23:02:58.371810109 -0700
+@@ -10,8 +10,8 @@
+ SRCS=  compare.c crc.c create.c excludes.c misc.c mtree.c spec.c specspec.c \
+        verify.c getid.c pack_dev.c only.c
+ .if (${HOSTPROG:U} == "")
+-DPADD+= ${LIBUTIL}
+-LDADD+= -lutil
++LIBADD+= ${LIBUTIL}
++#LIBADD+= -lutil
+ .endif
+
+ CPPFLAGS+=	-I${NETBSDSRCDIR}/sbin/mknod
diff --git a/pkgs/os-specific/bsd/freebsd/patches/14.1/no-perms-BSD.include.dist.patch b/pkgs/os-specific/bsd/freebsd/patches/14.1/no-perms-BSD.include.dist.patch
new file mode 100644
index 000000000000..985617ee0f45
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/patches/14.1/no-perms-BSD.include.dist.patch
@@ -0,0 +1,11 @@
+--- a/etc/mtree/BSD.include.dist
++++ b/etc/mtree/BSD.include.dist
+@@ -3,7 +3,7 @@
+ # Please see the file src/etc/mtree/README before making changes to this file.
+ #
+ 
+-/set type=dir uname=root gname=wheel mode=0755
++/set type=dir
+ .
+     arpa
+     ..
diff --git a/pkgs/os-specific/bsd/freebsd/patches/14.1/rc-user.patch b/pkgs/os-specific/bsd/freebsd/patches/14.1/rc-user.patch
new file mode 100644
index 000000000000..27e8f9a13f21
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/patches/14.1/rc-user.patch
@@ -0,0 +1,17 @@
+diff --git a/libexec/rc/rc b/libexec/rc/rc
+index 0ea61a4b2c0a..d9bfb228224c 100644
+--- a/libexec/rc/rc
++++ b/libexec/rc/rc
+@@ -87,6 +87,12 @@ if ! [ -e ${firstboot_sentinel} ]; then
+ 	skip_firstboot="-s firstboot"
+ fi
+ 
++if [ -z "$USER_LOGIN" ]; then
++        skip="$skip -s user"
++else
++        skip="$skip -k user"
++fi
++
+ # Do a first pass to get everything up to $early_late_divider so that
+ # we can do a second pass that includes $local_startup directories
+ #
diff --git a/pkgs/os-specific/bsd/freebsd/patches/14.1/rtld-no-force--lcompiler-rt.patch b/pkgs/os-specific/bsd/freebsd/patches/14.1/rtld-no-force--lcompiler-rt.patch
new file mode 100644
index 000000000000..45f0d0c51eec
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/patches/14.1/rtld-no-force--lcompiler-rt.patch
@@ -0,0 +1,10 @@
+--- a/libexec/rtld-elf/Makefile
++++ b/libexec/rtld-elf/Makefile
+@@ -86,7 +86,6 @@ 
+ 
+ # Some of the required math functions (div & mod) are implemented in
+ # libcompiler_rt on some architectures.
+-LIBADD+=	compiler_rt
+ 
+ .include <bsd.prog.mk>
+ ${PROG_FULL}:  ${VERSION_MAP}
diff --git a/pkgs/os-specific/bsd/freebsd/patches/14.1/sys-gnu-date.patch b/pkgs/os-specific/bsd/freebsd/patches/14.1/sys-gnu-date.patch
new file mode 100644
index 000000000000..2356446baf85
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/patches/14.1/sys-gnu-date.patch
@@ -0,0 +1,13 @@
+diff --git a/sys/conf/newvers.sh b/sys/conf/newvers.sh
+index c594724d814..d5287c7b992 100644
+--- a/sys/conf/newvers.sh
++++ b/sys/conf/newvers.sh
+@@ -177,7 +177,7 @@ u=${USER:-root}
+ d=$(pwd)
+ h=${HOSTNAME:-$(hostname)}
+ if [ -n "$SOURCE_DATE_EPOCH" ]; then
+-	if ! t=$(date -r $SOURCE_DATE_EPOCH 2>/dev/null); then
++	if ! t=$(date -d @$SOURCE_DATE_EPOCH 2>/dev/null); then
+ 		echo "Invalid SOURCE_DATE_EPOCH" >&2
+ 		exit 1
+ 	fi
diff --git a/pkgs/os-specific/bsd/freebsd/patches/14.1/sys-no-explicit-intrinsics-dep.patch b/pkgs/os-specific/bsd/freebsd/patches/14.1/sys-no-explicit-intrinsics-dep.patch
new file mode 100644
index 000000000000..5cf926d4519b
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/patches/14.1/sys-no-explicit-intrinsics-dep.patch
@@ -0,0 +1,42 @@
+--- a/sys/modules/aesni/Makefile	2023-12-16 09:19:28.454892154 -0700
++++ b/sys/Modules/aesni/Makefile	2023-12-16 09:19:41.975047684 -0700
+@@ -1,6 +1,5 @@
+ 
+ .PATH: ${SRCTOP}/sys/crypto/aesni
+-.PATH: ${SRCTOP}/contrib/llvm-project/clang/lib/Headers
+ 
+ KMOD=	aesni
+ SRCS=	aesni.c
+@@ -39,8 +38,8 @@
+ aesni_ghash.o: aesni.h
+ aesni_wrap.o: aesni.h
+ aesni_ccm.o: aesni.h
+-intel_sha1.o: sha_sse.h immintrin.h shaintrin.h tmmintrin.h xmmintrin.h
+-intel_sha256.o: sha_sse.h immintrin.h shaintrin.h tmmintrin.h xmmintrin.h
++intel_sha1.o: sha_sse.h
++intel_sha256.o: sha_sse.h
+ 
+ .include <bsd.kmod.mk>
+ 
+diff --git a/sys/modules/blake2/Makefile b/sys/modules/blake2/Makefile
+index e4b3fb9f126..5bfd9c2ae02 100644
+--- a/sys/modules/blake2/Makefile
++++ b/sys/modules/blake2/Makefile
+@@ -3,7 +3,6 @@
+ .PATH:	${SRCTOP}/sys/contrib/libb2
+ .PATH:	${SRCTOP}/sys/crypto/blake2
+ .PATH:	${SRCTOP}/sys/opencrypto
+-.PATH:	${SRCTOP}/contrib/llvm-project/clang/lib/Headers
+ 
+ KMOD	= blake2
+ 
+@@ -64,8 +63,7 @@ ${src:S/.c/.o/}: ${src}
+ 	    -D_MM_MALLOC_H_INCLUDED -Wno-unused-function ${.IMPSRC}
+ 	${CTFCONVERT_CMD}
+ 
+-${src:S/.c/.o/}: intrin.h emmintrin.h tmmintrin.h smmintrin.h immintrin.h \
+-    x86intrin.h ${SRCS:M*.h}
++${src:S/.c/.o/}: ${SRCS:M*.h}
+ .endfor
+ 
+ # FreeBSD-specific sources:
diff --git a/pkgs/os-specific/bsd/freebsd/patches/14.1/tinfo-host-cc.patch b/pkgs/os-specific/bsd/freebsd/patches/14.1/tinfo-host-cc.patch
new file mode 100644
index 000000000000..6446322a8a0a
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/patches/14.1/tinfo-host-cc.patch
@@ -0,0 +1,15 @@
+--- a/lib/ncurses/tinfo/Makefile	2023-12-26 23:02:07.827892619 -0800
++++ b/lib/ncurses/tinfo/Makefile	2023-12-26 23:01:24.175546100 -0800
+@@ -282,10 +282,10 @@
+ build-tools: make_hash make_keys
+ 
+ make_keys: make_keys.c names.c ncurses_def.h ${HEADERS} ${BUILD_TOOLS_META}
+-	${CC:N${CCACHE_BIN}} -o $@ ${CFLAGS} ${NCURSES_DIR}/ncurses/tinfo/make_keys.c
++	${CC_HOST:N${CCACHE_BIN}} -o $@ ${CFLAGS} ${NCURSES_DIR}/ncurses/tinfo/make_keys.c
+ 
+ make_hash: make_hash.c hashsize.h ncurses_def.h ${HEADERS} ${BUILD_TOOLS_META}
+-	${CC:N${CCACHE_BIN}} -o $@ ${CFLAGS} -DMAIN_PROGRAM \
++	${CC_HOST:N${CCACHE_BIN}} -o $@ ${CFLAGS} -DMAIN_PROGRAM \
+ 		${NCURSES_DIR}/ncurses/tinfo/make_hash.c
+ .endif
+ .if ${MK_DIRDEPS_BUILD} == "yes" && ${MACHINE} != "host"
diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/compat/package.nix b/pkgs/os-specific/bsd/freebsd/pkgs/compat/package.nix
index f597d6e3705b..5865f93674e1 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/compat/package.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/compat/package.nix
@@ -41,9 +41,12 @@ mkDerivation {
 
       "sys/rpc/types.h"
     ]
-    ++ lib.optionals (versionData.major == 14) [ "sys/sys/bitcount.h" ]
+    ++ lib.optionals (versionData.major == 14) [
+      "sys/sys/bitcount.h"
+      "sys/sys/linker_set.h"
+      "sys/sys/module.h"
+    ]
     ++ [
-
       # Listed in Makekfile as INC
       "include/mpool.h"
       "include/ndbm.h"
@@ -64,7 +67,7 @@ mkDerivation {
     ]
     ++ [
 
-      # Listed in Makekfile as SYSINC
+      # Listed in Makefile as SYSINCS
 
       "sys/sys/capsicum.h"
       "sys/sys/caprights.h"
diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/csu.nix b/pkgs/os-specific/bsd/freebsd/pkgs/csu.nix
index 020a08c1d01e..5d4bad19ad1d 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/csu.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/csu.nix
@@ -1,6 +1,7 @@
 {
   lib,
   mkDerivation,
+  versionData,
   bsdSetupHook,
   freebsdSetupHook,
   makeMinimal,
@@ -17,7 +18,7 @@ mkDerivation {
   extraPaths = [
     "lib/Makefile.inc"
     "lib/libc/include/libc_private.h"
-  ];
+  ] ++ lib.optionals (versionData.major == 14) [ "sys/sys/param.h" ];
   nativeBuildInputs = [
     bsdSetupHook
     freebsdSetupHook
diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/fsck.nix b/pkgs/os-specific/bsd/freebsd/pkgs/fsck.nix
index ba55a5f651ed..e6febd1ee225 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/fsck.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/fsck.nix
@@ -1,5 +1,7 @@
-{ mkDerivation }:
+{ lib, mkDerivation }:
 mkDerivation {
   path = "sbin/fsck";
   extraPaths = [ "sbin/mount" ];
+
+  meta.platforms = lib.platforms.freebsd;
 }
diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/fsck_ffs.nix b/pkgs/os-specific/bsd/freebsd/pkgs/fsck_ffs.nix
new file mode 100644
index 000000000000..a6082d569b5e
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/fsck_ffs.nix
@@ -0,0 +1,13 @@
+{
+  lib,
+  mkDerivation,
+  libufs,
+}:
+mkDerivation {
+  path = "sbin/fsck_ffs";
+  extraPaths = [ "sbin/mount" ];
+
+  buildInputs = [ libufs ];
+
+  meta.platforms = lib.platforms.freebsd;
+}
diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/fsck_msdosfs.nix b/pkgs/os-specific/bsd/freebsd/pkgs/fsck_msdosfs.nix
new file mode 100644
index 000000000000..99b8d74ec4ed
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/fsck_msdosfs.nix
@@ -0,0 +1,10 @@
+{ lib, mkDerivation }:
+mkDerivation {
+  path = "sbin/fsck_msdosfs";
+  extraPaths = [
+    "sbin/mount"
+    "sbin/fsck"
+  ];
+
+  meta.platforms = lib.platforms.freebsd;
+}
diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/kldxref.nix b/pkgs/os-specific/bsd/freebsd/pkgs/kldxref.nix
new file mode 100644
index 000000000000..6c930a51db88
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/kldxref.nix
@@ -0,0 +1,15 @@
+{
+  mkDerivation,
+  libelf,
+  compatIfNeeded,
+}:
+mkDerivation {
+  path = "usr.sbin/kldxref";
+
+  buildInputs = [ libelf ] ++ compatIfNeeded;
+
+  # We symlink in our modules, make it follow symlinks
+  postPatch = ''
+    sed -i 's/FTS_PHYSICAL/FTS_LOGICAL/' $BSDSRCDIR/usr.sbin/kldxref/kldxref.c
+  '';
+}
diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/libc/package.nix b/pkgs/os-specific/bsd/freebsd/pkgs/libc/package.nix
index a991e6926582..6d31b1fc49e3 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/libc/package.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/libc/package.nix
@@ -187,7 +187,7 @@ mkDerivation {
       find . \( -type f -o -type l \) -exec cp -pr \{} $out/\{} \;
       popd
 
-      mkdir $BSDSRCDIR/lib/libcompiler_rt/i386
+      mkdir $BSDSRCDIR/lib/libcompiler_rt/i386 $BSDSRCDIR/lib/libcompiler_rt/cpu_model
       make -C $BSDSRCDIR/lib/libcompiler_rt $makeFlags
       make -C $BSDSRCDIR/lib/libcompiler_rt $makeFlags install
 
@@ -195,7 +195,7 @@ mkDerivation {
       make -C $BSDSRCDIR/lib/libgcc_eh $makeFlags install
 
       ln -s $BSDSRCDIR/lib/libc/libc.so.7 $BSDSRCDIR/lib/libc/libc.so  # not sure
-      mkdir $BSDSRCDIR/lib/libgcc_s/i386
+      mkdir $BSDSRCDIR/lib/libgcc_s/i386 $BSDSRCDIR/lib/libgcc_s/cpu_model
       make -C $BSDSRCDIR/lib/libgcc_s $makeFlags
       make -C $BSDSRCDIR/lib/libgcc_s $makeFlags install
 
diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/libelf.nix b/pkgs/os-specific/bsd/freebsd/pkgs/libelf.nix
index a116aff81f39..0a077e5aee1c 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/libelf.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/libelf.nix
@@ -1,6 +1,6 @@
 {
+  stdenv,
   mkDerivation,
-  lib,
   bsdSetupHook,
   freebsdSetupHook,
   makeMinimal,
@@ -16,7 +16,6 @@ mkDerivation {
     "sys/sys/elf64.h"
     "sys/sys/elf_common.h"
   ];
-  buildInputs = [ ];
   nativeBuildInputs = [
     bsdSetupHook
     freebsdSetupHook
@@ -25,5 +24,5 @@ mkDerivation {
     m4
   ];
 
-  meta.platforms = lib.platforms.freebsd;
+  BOOTSTRAPPING = !stdenv.hostPlatform.isFreeBSD;
 }
diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/mount.nix b/pkgs/os-specific/bsd/freebsd/pkgs/mount.nix
index a4885871ad1c..69ce44762ee1 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/mount.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/mount.nix
@@ -1,8 +1,8 @@
 {
+  lib,
   mkDerivation,
   libutil,
   libxo,
-  ...
 }:
 mkDerivation {
   path = "sbin/mount";
@@ -10,4 +10,6 @@ mkDerivation {
     libutil
     libxo
   ];
+
+  meta.platforms = lib.platforms.freebsd;
 }
diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/mount_msdosfs.nix b/pkgs/os-specific/bsd/freebsd/pkgs/mount_msdosfs.nix
index da42260ffbad..60e03134d36d 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/mount_msdosfs.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/mount_msdosfs.nix
@@ -1,6 +1,12 @@
-{ mkDerivation, libkiconv }:
+{
+  lib,
+  mkDerivation,
+  libkiconv,
+}:
 mkDerivation {
   path = "sbin/mount_msdosfs";
   extraPaths = [ "sbin/mount" ];
   buildInputs = [ libkiconv ];
+
+  meta.platforms = lib.platforms.freebsd;
 }
diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/rc.nix b/pkgs/os-specific/bsd/freebsd/pkgs/rc.nix
index 92b645851b9c..352d0e238de5 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/rc.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/rc.nix
@@ -9,6 +9,7 @@
   id,
   protect,
   mount,
+  fsck,
 }:
 let
   rcDepsPath = lib.makeBinPath [
@@ -20,16 +21,24 @@ let
     id
     mount
     protect
+    fsck
   ];
 in
 mkDerivation {
   path = "libexec/rc";
   MK_TESTS = "no";
 
+  outputs = [
+    "out"
+    "services"
+  ];
+
   postPatch =
     ''
-      substituteInPlace "$BSDSRCDIR/libexec/rc/rc.d/Makefile" "$BSDSRCDIR/libexec/rc/Makefile" --replace-fail /etc $out/etc
-      substituteInPlace "$BSDSRCDIR/libexec/rc/rc.d/Makefile" --replace-fail /var $out/var
+      substituteInPlace "$BSDSRCDIR/libexec/rc/Makefile" --replace-fail /etc $out/etc
+      substituteInPlace "$BSDSRCDIR/libexec/rc/rc.d/Makefile" \
+        --replace-fail /etc $services/etc \
+        --replace-fail /var $services/var
     ''
     + (
       let
diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/stand-efi.nix b/pkgs/os-specific/bsd/freebsd/pkgs/stand-efi.nix
index c2d42af7814a..1bb3926f2a23 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/stand-efi.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/stand-efi.nix
@@ -21,6 +21,7 @@ mkDerivation {
     "lib/libc"
     "lib/liblua"
     "libexec/flua"
+    "lib/flua"
     "stand"
     "sys"
   ];
diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/sys/package.nix b/pkgs/os-specific/bsd/freebsd/pkgs/sys/package.nix
index 5bca92269212..62a78dcded91 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/sys/package.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/sys/package.nix
@@ -21,6 +21,7 @@
   file2c,
   bintrans,
   xargs-j,
+  kldxref,
 }:
 let
   hostArchBsd = freebsd-lib.mkBsdArch stdenv;
@@ -83,6 +84,7 @@ mkDerivation rec {
     file2c
     bintrans
     xargs-j
+    kldxref
   ];
 
   # --dynamic-linker /red/herring is used when building the kernel.
@@ -98,7 +100,10 @@ mkDerivation rec {
   ];
 
   # hardeningDisable = stackprotector doesn't seem to be enough, put it in cflags too
-  NIX_CFLAGS_COMPILE = "-fno-stack-protector";
+  NIX_CFLAGS_COMPILE = [
+    "-fno-stack-protector"
+    "-Wno-unneeded-internal-declaration" # some openzfs code trips this
+  ];
 
   inherit env;
   passthru.env = env;
diff --git a/pkgs/os-specific/bsd/freebsd/versions.json b/pkgs/os-specific/bsd/freebsd/versions.json
index 3f781b4eeaf2..198b99957864 100644
--- a/pkgs/os-specific/bsd/freebsd/versions.json
+++ b/pkgs/os-specific/bsd/freebsd/versions.json
@@ -1,15 +1,15 @@
 {
   "main": {
-    "hash": "sha256-3aUsD2yRqVvb12z2XPmhE5/u4d9bqyD2ZHH3xNmwYwU=",
+    "hash": "sha256-jQpuNjo7n5b4yXGgXR9ggTkrb4r4pFPXdunBipetw+c=",
     "ref": "main",
     "refType": "branch",
-    "rev": "aa34b1d20e44141749ffdecf16908fc1e5db4db6",
+    "rev": "82283cad12a417abfb1469d899b2d7cfb1d38f77",
     "supported": false,
     "version": {
       "branch": "CURRENT",
       "major": 15,
       "minor": 0,
-      "reldate": "1500018",
+      "reldate": "1500021",
       "release": "15.0-CURRENT",
       "revision": "15.0",
       "type": "FreeBSD",
@@ -106,6 +106,24 @@
       "version": "FreeBSD 14.0-RELEASE"
     }
   },
+  "release/14.1.0": {
+    "hash": "sha256-k4Bs5zR17wHPYrL04aUyPswYGdCWVcRYZOTCDp2VTfk=",
+    "ref": "release/14.1.0",
+    "refType": "tag",
+    "rev": "10e31f0946d820d53adc58b7d013b969e4a9a8ed",
+    "supported": false,
+    "version": {
+      "branch": "RELEASE",
+      "major": 14,
+      "minor": 1,
+      "patch": 0,
+      "reldate": "1401000",
+      "release": "14.1-RELEASE",
+      "revision": "14.1",
+      "type": "FreeBSD",
+      "version": "FreeBSD 14.1-RELEASE"
+    }
+  },
   "releng/13.0": {
     "hash": "sha256-7PrqTb2o21IQgQ2N+zjavlzX/ju60Rw+MXjMRICmQi0=",
     "ref": "releng/13.0",
@@ -143,91 +161,109 @@
     }
   },
   "releng/13.2": {
-    "hash": "sha256-KN508aIe02Ue4TjlonO6TmAQ7DmiOOSOYrZfg5HP9AM=",
+    "hash": "sha256-1awVV7Zm3GfgZvefoLKrKhIOu1559mBCakmRo+oVAGA=",
     "ref": "releng/13.2",
     "refType": "branch",
-    "rev": "f5ac4e174fdd3497749e351c27aafb34171c5730",
-    "supported": true,
+    "rev": "f0cf0b8266eef39b13917f7bed808daf6d6a2d3e",
+    "supported": false,
     "version": {
-      "branch": "RELEASE-p11",
+      "branch": "RELEASE-p12",
       "major": 13,
       "minor": 2,
-      "patch": "11",
+      "patch": "12",
       "reldate": "1302001",
-      "release": "13.2-RELEASE-p11",
+      "release": "13.2-RELEASE-p12",
       "revision": "13.2",
       "type": "FreeBSD",
-      "version": "FreeBSD 13.2-RELEASE-p11"
+      "version": "FreeBSD 13.2-RELEASE-p12"
     }
   },
   "releng/13.3": {
-    "hash": "sha256-g3i9q9XihesdfQxGy3oC7IMGtbWaLNwFlNzbdvS/4ng=",
+    "hash": "sha256-jvXIrlNmaGe4gyYCK/3wjm9JWBQOU0sD1LPxWykNddI=",
     "ref": "releng/13.3",
     "refType": "branch",
-    "rev": "be4f1894ef399f421bab451e8cf8557e27e5a948",
+    "rev": "deb948cd8dc2efb341ce96e1b7a56c9fbc662ba1",
     "supported": true,
     "version": {
-      "branch": "RELEASE-p2",
+      "branch": "RELEASE-p4",
       "major": 13,
       "minor": 3,
-      "patch": "2",
+      "patch": "4",
       "reldate": "1303001",
-      "release": "13.3-RELEASE-p2",
+      "release": "13.3-RELEASE-p4",
       "revision": "13.3",
       "type": "FreeBSD",
-      "version": "FreeBSD 13.3-RELEASE-p2"
+      "version": "FreeBSD 13.3-RELEASE-p4"
     }
   },
   "releng/14.0": {
-    "hash": "sha256-15B9Nglshniokju88dEKj3BIffZ6L28L+ZuhAC3UqOI=",
+    "hash": "sha256-kQ3r/bnBiOZ6kpnouFLKWdpSiJe3FGWJ/XA6VRNFzEc=",
     "ref": "releng/14.0",
     "refType": "branch",
-    "rev": "d338712beb16ad7740bbd00bd93299a131a68045",
+    "rev": "5e23806790ef4825ac09b458d3df941748599fbb",
     "supported": true,
     "version": {
-      "branch": "RELEASE-p6",
+      "branch": "RELEASE-p8",
       "major": 14,
       "minor": 0,
-      "patch": "6",
+      "patch": "8",
       "reldate": "1400097",
-      "release": "14.0-RELEASE-p6",
+      "release": "14.0-RELEASE-p8",
       "revision": "14.0",
       "type": "FreeBSD",
-      "version": "FreeBSD 14.0-RELEASE-p6"
+      "version": "FreeBSD 14.0-RELEASE-p8"
+    }
+  },
+  "releng/14.1": {
+    "hash": "sha256-rURDGcnMzUhz2I873d5ro+wGY+i8IOmiPJ5T+w4TcPA=",
+    "ref": "releng/14.1",
+    "refType": "branch",
+    "rev": "dcdea9e8623e83e3aef15fff0d6ead05382ad138",
+    "supported": true,
+    "version": {
+      "branch": "RELEASE-p2",
+      "major": 14,
+      "minor": 1,
+      "patch": "2",
+      "reldate": "1401000",
+      "release": "14.1-RELEASE-p2",
+      "revision": "14.1",
+      "type": "FreeBSD",
+      "version": "FreeBSD 14.1-RELEASE-p2"
     }
   },
   "stable/13": {
-    "hash": "sha256-ItC8haDdxMSZt1thpCrn8p0xxvs7Uqh/uNo1OwMalj8=",
+    "hash": "sha256-kbz6dpkCVYrTcPNJtKvX0TVQ4qULaOJ/WzCeQ4MYrFU=",
     "ref": "stable/13",
     "refType": "branch",
-    "rev": "825cb4c850f2b97cfd1b24ed421d7938bf37eee7",
+    "rev": "8d87e47b8d1093a264ca954620b9e58b81fb9b34",
     "supported": true,
     "version": {
-      "branch": "STABLE",
+      "branch": "PRERELEASE",
       "major": 13,
-      "minor": 3,
+      "minor": 4,
       "reldate": "1303503",
-      "release": "13.3-STABLE",
-      "revision": "13.3",
+      "release": "13.4-PRERELEASE",
+      "revision": "13.4",
       "type": "FreeBSD",
-      "version": "FreeBSD 13.3-STABLE"
+      "version": "FreeBSD 13.4-PRERELEASE"
     }
   },
   "stable/14": {
-    "hash": "sha256-iAj75IXJi4Oium6BqFvsyQipDP2crBZIGg0Dac8Zf1g=",
+    "hash": "sha256-ImSKU2m2Ecss1A4uTGvh0Z4ZyhN2jem0If9jlan9tM0=",
     "ref": "stable/14",
     "refType": "branch",
-    "rev": "a3b8266f5420601e231bc08c5402d9a4929fbdc0",
+    "rev": "2c75d993783ca4b0d1bf8dcdf424643781326e4b",
     "supported": true,
     "version": {
-      "branch": "PRERELEASE",
+      "branch": "STABLE",
       "major": 14,
       "minor": 1,
-      "reldate": "1400511",
-      "release": "14.1-PRERELEASE",
+      "reldate": "1401501",
+      "release": "14.1-STABLE",
       "revision": "14.1",
       "type": "FreeBSD",
-      "version": "FreeBSD 14.1-PRERELEASE"
+      "version": "FreeBSD 14.1-STABLE"
     }
   }
 }
diff --git a/pkgs/stdenv/freebsd/default.nix b/pkgs/stdenv/freebsd/default.nix
index 2a2259e84012..08768e0b9131 100644
--- a/pkgs/stdenv/freebsd/default.nix
+++ b/pkgs/stdenv/freebsd/default.nix
@@ -21,7 +21,7 @@ let
   mkExtraBuildCommands0 = cc: ''
     rsrc="$out/resource-root"
     mkdir "$rsrc"
-    ln -s "${lib.getLib cc}/lib/clang/16/include" "$rsrc"
+    ln -s "${lib.getLib cc}/lib/clang/${lib.versions.major cc.version}/include" "$rsrc"
     echo "-resource-dir=$rsrc" >> $out/nix-support/cc-cflags
   '';
   mkExtraBuildCommands =
@@ -87,7 +87,8 @@ let
           "bin/clang++"
           "bin/cpp"
         ];
-        version = "16";
+        # SYNCME: this version number must be synced with the one in make-bootstrap-tools.nix
+        version = "18";
       };
       libunwind = linkBootstrap {
         name = "libunwind";
diff --git a/pkgs/stdenv/freebsd/make-bootstrap-tools.nix b/pkgs/stdenv/freebsd/make-bootstrap-tools.nix
index d65c420fa1b7..fe133eb72a56 100644
--- a/pkgs/stdenv/freebsd/make-bootstrap-tools.nix
+++ b/pkgs/stdenv/freebsd/make-bootstrap-tools.nix
@@ -48,6 +48,8 @@
   '';
   bootstrap-tools = tar-all "bootstrap-tools.tar.xz" (
     with pkgs;
+    # SYNCME: this version number must be synced with the one in default.nix
+    let llvmPackages = llvmPackages_18; in
     [
       (runCommand "bsdcp" { } "mkdir -p $out/bin; cp ${freebsd.cp}/bin/cp $out/bin/bsdcp")
       coreutils
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7442b5c31d0a..ac517ad4b67c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16031,7 +16031,7 @@ with pkgs;
     # assumption is that or any later version is good.
     choose = platform:
       /**/ if platform.isDarwin then 16
-      else if platform.isFreeBSD then 16
+      else if platform.isFreeBSD then 18
       else if platform.isOpenBSD then 18
       else if platform.isAndroid then 12
       else if platform.isLinux then 17
