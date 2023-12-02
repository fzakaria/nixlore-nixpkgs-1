From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] [DO NOT MERGE/FOR REVIEW/DISCUSSION] zfs_2_1: support Linux 6.7
Date: Sat, 02 Dec 2023 15:55:06 +0000
Message-ID: <271703.patch.88093a0c2817@nixpkgs.nixlore.dev>
In-Reply-To: <271703@nixpkgs.nixlore.dev>
References: <271703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271703/commits/88093a0c2817676c070ad4461c09f235b382b5cf
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds the 6.7 support for ZFS.
---
 ...0001-linux-6.7-use-new-shrinker-APIs.patch |  80 ++++
 ...l-add-shrinker-compatibility-for-6.7.patch | 371 +++++++++++++++++
 .../0001-zfs-tests-enable-NixOS-compat.patch  |  74 ++++
 ...t-new-inode-accessors-for-timestamps.patch | 378 ++++++++++++++++++
 ...e-new-generic_fillattr-with-request-.patch | 125 ++++++
 ...nc_blockdev-instead-of-fsync_bdev-tr.patch |  76 ++++
 pkgs/os-specific/linux/zfs/2_1.nix            |  10 +-
 pkgs/os-specific/linux/zfs/generic.nix        |  21 +-
 8 files changed, 1128 insertions(+), 7 deletions(-)
 create mode 100644 pkgs/os-specific/linux/zfs/0001-linux-6.7-use-new-shrinker-APIs.patch
 create mode 100644 pkgs/os-specific/linux/zfs/0001-spl-add-shrinker-compatibility-for-6.7.patch
 create mode 100644 pkgs/os-specific/linux/zfs/0001-zfs-tests-enable-NixOS-compat.patch
 create mode 100644 pkgs/os-specific/linux/zfs/0002-linux-support-new-inode-accessors-for-timestamps.patch
 create mode 100644 pkgs/os-specific/linux/zfs/0003-linux-support-the-new-generic_fillattr-with-request-.patch
 create mode 100644 pkgs/os-specific/linux/zfs/0004-linux-support-sync_blockdev-instead-of-fsync_bdev-tr.patch

diff --git a/pkgs/os-specific/linux/zfs/0001-linux-6.7-use-new-shrinker-APIs.patch b/pkgs/os-specific/linux/zfs/0001-linux-6.7-use-new-shrinker-APIs.patch
new file mode 100644
index 000000000000..05ba04c91add
--- /dev/null
+++ b/pkgs/os-specific/linux/zfs/0001-linux-6.7-use-new-shrinker-APIs.patch
@@ -0,0 +1,80 @@
+From 45b123993c7b3b0f0c23efa53cd54fe796141895 Mon Sep 17 00:00:00 2001
+From: Ryan Lahfa <ryan@lahfa.xyz>
+Date: Sun, 26 Nov 2023 14:17:57 +0100
+Subject: [PATCH] linux 6.7: use new shrinker APIs
+
+since f2383e01507eeee8a1c1283d61a117a97d6c4ebe, some shrinker APIs have been moved.
+---
+ config/kernel-shrink.m4 | 19 ++++++++++++-------
+ 1 file changed, 12 insertions(+), 7 deletions(-)
+
+diff --git a/config/kernel-shrink.m4 b/config/kernel-shrink.m4
+index 0c702153e..4a5824ea4 100644
+--- a/config/kernel-shrink.m4
++++ b/config/kernel-shrink.m4
+@@ -11,10 +11,15 @@ AC_DEFUN([ZFS_AC_KERNEL_SRC_SUPER_BLOCK_S_SHRINK], [
+ 		int shrink(struct shrinker *s, struct shrink_control *sc)
+ 		    { return 0; }
+ 
++		static const struct shrinker
++			shrinker __attribute__ ((unused)) = {
++				.seeks = DEFAULT_SEEKS,
++				.batch = 0
++		};
++
+ 		static const struct super_block
+ 		    sb __attribute__ ((unused)) = {
+-			.s_shrink.seeks = DEFAULT_SEEKS,
+-			.s_shrink.batch = 0,
++			.s_shrink = &shrinker
+ 		};
+ 	],[])
+ ])
+@@ -35,7 +40,7 @@ dnl # NUMA-aware shrinkers.
+ dnl #
+ AC_DEFUN([ZFS_AC_KERNEL_SRC_SHRINK_CONTROL_HAS_NID], [
+ 	ZFS_LINUX_TEST_SRC([shrink_control_nid], [
+-		#include <linux/fs.h>
++		#include <linux/shrinker.h>
+ 	],[
+ 		struct shrink_control sc __attribute__ ((unused));
+ 		unsigned long scnidsize __attribute__ ((unused)) =
+@@ -56,7 +61,7 @@ AC_DEFUN([ZFS_AC_KERNEL_SHRINK_CONTROL_HAS_NID], [
+ 
+ AC_DEFUN([ZFS_AC_KERNEL_SRC_REGISTER_SHRINKER_VARARG], [
+ 	ZFS_LINUX_TEST_SRC([register_shrinker_vararg], [
+-		#include <linux/mm.h>
++		#include <linux/shrinker.h>
+ 		unsigned long shrinker_cb(struct shrinker *shrink,
+ 		    struct shrink_control *sc) { return 0; }
+ 	],[
+@@ -71,7 +76,7 @@ AC_DEFUN([ZFS_AC_KERNEL_SRC_REGISTER_SHRINKER_VARARG], [
+ 
+ AC_DEFUN([ZFS_AC_KERNEL_SRC_SHRINKER_CALLBACK], [
+ 	ZFS_LINUX_TEST_SRC([shrinker_cb_shrink_control], [
+-		#include <linux/mm.h>
++		#include <linux/shrinker.h>
+ 		int shrinker_cb(struct shrinker *shrink,
+ 		    struct shrink_control *sc) { return 0; }
+ 	],[
+@@ -83,7 +88,7 @@ AC_DEFUN([ZFS_AC_KERNEL_SRC_SHRINKER_CALLBACK], [
+ 	])
+ 
+ 	ZFS_LINUX_TEST_SRC([shrinker_cb_shrink_control_split], [
+-		#include <linux/mm.h>
++		#include <linux/shrinker.h>
+ 		unsigned long shrinker_cb(struct shrinker *shrink,
+ 		    struct shrink_control *sc) { return 0; }
+ 	],[
+@@ -152,7 +157,7 @@ dnl # Shrinker adjust to use common shrink_control structure.
+ dnl #
+ AC_DEFUN([ZFS_AC_KERNEL_SRC_SHRINK_CONTROL_STRUCT], [
+ 	ZFS_LINUX_TEST_SRC([shrink_control_struct], [
+-		#include <linux/mm.h>
++		#include <linux/shrinker.h>
+ 	],[
+ 		struct shrink_control sc __attribute__ ((unused));
+ 
+-- 
+2.42.0
+
diff --git a/pkgs/os-specific/linux/zfs/0001-spl-add-shrinker-compatibility-for-6.7.patch b/pkgs/os-specific/linux/zfs/0001-spl-add-shrinker-compatibility-for-6.7.patch
new file mode 100644
index 000000000000..951907950ada
--- /dev/null
+++ b/pkgs/os-specific/linux/zfs/0001-spl-add-shrinker-compatibility-for-6.7.patch
@@ -0,0 +1,371 @@
+From cf469211b3efba9a5b06cd771ad0964b20531561 Mon Sep 17 00:00:00 2001
+From: Ryan Lahfa <ryan@lahfa.xyz>
+Date: Fri, 1 Dec 2023 22:21:05 +0100
+Subject: [PATCH 1/4] spl: add shrinker compatibility for 6.7+
+
+---
+ config/kernel-shrink.m4             | 137 +++++++++++++++++++++-------
+ include/os/linux/spl/sys/shrinker.h |  33 ++++++-
+ module/os/linux/spl/Makefile.in     |   1 +
+ module/os/linux/spl/spl-shrinker.c  |  62 +++++++++++++
+ module/os/linux/zfs/zfs_vfsops.c    |   7 +-
+ 5 files changed, 201 insertions(+), 39 deletions(-)
+ create mode 100644 module/os/linux/spl/spl-shrinker.c
+
+diff --git a/config/kernel-shrink.m4 b/config/kernel-shrink.m4
+index 0c702153e..b6a7700f2 100644
+--- a/config/kernel-shrink.m4
++++ b/config/kernel-shrink.m4
+@@ -11,20 +11,55 @@ AC_DEFUN([ZFS_AC_KERNEL_SRC_SUPER_BLOCK_S_SHRINK], [
+ 		int shrink(struct shrinker *s, struct shrink_control *sc)
+ 		    { return 0; }
+ 
++		static struct shrinker
++			shrinker = {
++				.seeks = DEFAULT_SEEKS,
++				.batch = 0
++		};
++		static const struct super_block
++		    sb __attribute__ ((unused)) = {
++			.s_shrink = shrinker
++		};
++	],[])
++
++dnl #
++dnl # 6.7 API change
++dnl # s_shrink is now a pointer.
++dnl #
++	ZFS_LINUX_TEST_SRC([super_block_s_shrink_ptr], [
++		#include <linux/fs.h>
++
++		int shrink(struct shrinker *s, struct shrink_control *sc)
++		    { return 0; }
++
++		static struct shrinker
++			shrinker = {
++				.seeks = DEFAULT_SEEKS,
++				.batch = 0
++		};
+ 		static const struct super_block
+ 		    sb __attribute__ ((unused)) = {
+-			.s_shrink.seeks = DEFAULT_SEEKS,
+-			.s_shrink.batch = 0,
++			.s_shrink = &shrinker
+ 		};
+ 	],[])
+ ])
+ 
+ AC_DEFUN([ZFS_AC_KERNEL_SUPER_BLOCK_S_SHRINK], [
+-	AC_MSG_CHECKING([whether super_block has s_shrink])
+-	ZFS_LINUX_TEST_RESULT([super_block_s_shrink], [
++	AC_MSG_CHECKING([whether super_block has s_shrink as a pointer])
++	ZFS_LINUX_TEST_RESULT([super_block_s_shrink_ptr], [
+ 		AC_MSG_RESULT(yes)
++		AC_DEFINE(HAVE_SHRINKER_AS_POINTER_IN_SUPER_BLOCK, 1,
++			[sb->s_shrink-> is valid])
+ 	],[
+-		ZFS_LINUX_TEST_ERROR([sb->s_shrink()])
++		AC_MSG_RESULT(no)
++		AC_MSG_CHECKING([whether super_block has s_shrink as a value])
++		ZFS_LINUX_TEST_RESULT([super_block_s_shrink], [
++			AC_MSG_RESULT(yes)
++			AC_DEFINE(HAVE_SHRINKER_AS_VALUE_IN_SUPER_BLOCK, 1,
++			[sb->s_shrink. is valid])
++		], [
++			ZFS_LINUX_TEST_ERROR([sb->s_shrink was not found])
++		])
+ 	])
+ ])
+ 
+@@ -96,51 +131,84 @@ AC_DEFUN([ZFS_AC_KERNEL_SRC_SHRINKER_CALLBACK], [
+ 	])
+ ])
+ 
++dnl #
++dnl # 6.7 API change
++dnl # register_shrinker(), free_shrinker() have disappeared
++dnl # in favor of shrinker_register, shrinker_free, shrinker_alloc.
++dnl #
++AC_DEFUN([ZFS_AC_KERNEL_SRC_DYNAMIC_ALLOC_OF_SHRINKERS], [
++	ZFS_LINUX_TEST_SRC([shrinker_alloc_api], [
++		#include <linux/shrinker.h>
++	],[
++		struct shrinker *shrinker;
++		shrinker = shrinker_alloc(0, "test-shrinker");
++		shrinker_register(shrinker);
++		shrinker_free(shrinker);
++	])
++])
++
+ AC_DEFUN([ZFS_AC_KERNEL_SHRINKER_CALLBACK],[
+ 	dnl #
+-	dnl # 6.0 API change
+-	dnl # register_shrinker() becomes a var-arg function that takes
+-	dnl # a printf-style format string as args > 0
++	dnl # 6.7 API change
++	dnl # register_shrinker(), free_shrinker() have disappeared
++	dnl # in favor of shrinker_register, shrinker_free, shrinker_alloc.
+ 	dnl #
+-	AC_MSG_CHECKING([whether new var-arg register_shrinker() exists])
+-	ZFS_LINUX_TEST_RESULT([register_shrinker_vararg], [
++	AC_MSG_CHECKING([whether the new shrinker API (dynamic allocations) exists])
++	ZFS_LINUX_TEST_RESULT([shrinker_alloc_api], [
+ 		AC_MSG_RESULT(yes)
+-		AC_DEFINE(HAVE_REGISTER_SHRINKER_VARARG, 1,
+-		    [register_shrinker is vararg])
+-
++		AC_DEFINE(HAVE_DYNAMIC_ALLOCATED_SHRINKER, 1, [shrinkers are dynamically allocated])
+ 		dnl # We assume that the split shrinker callback exists if the
+-		dnl # vararg register_shrinker() exists, because the latter is
+-		dnl # a much more recent addition, and the macro test for the
+-		dnl # var-arg version only works if the callback is split
++		dnl # dynamic allocation API exists, because the latter is
++		dnl # a much more recent addition.
+ 		AC_DEFINE(HAVE_SPLIT_SHRINKER_CALLBACK, 1,
+ 			[cs->count_objects exists])
+-	],[
++	], [
+ 		AC_MSG_RESULT(no)
+ 		dnl #
+-		dnl # 3.0 - 3.11 API change
+-		dnl # cs->shrink(struct shrinker *, struct shrink_control *sc)
++		dnl # 6.0 API change
++		dnl # register_shrinker() becomes a var-arg function that takes
++		dnl # a printf-style format string as args > 0
+ 		dnl #
+-		AC_MSG_CHECKING([whether new 2-argument shrinker exists])
+-		ZFS_LINUX_TEST_RESULT([shrinker_cb_shrink_control], [
++		AC_MSG_CHECKING([whether new var-arg register_shrinker() exists])
++		ZFS_LINUX_TEST_RESULT([register_shrinker_vararg], [
+ 			AC_MSG_RESULT(yes)
+-			AC_DEFINE(HAVE_SINGLE_SHRINKER_CALLBACK, 1,
+-				[new shrinker callback wants 2 args])
++			AC_DEFINE(HAVE_REGISTER_SHRINKER_VARARG, 1,
++					[register_shrinker is vararg])
++
++			dnl # We assume that the split shrinker callback exists if the
++			dnl # vararg register_shrinker() exists, because the latter is
++			dnl # a much more recent addition, and the macro test for the
++			dnl # var-arg version only works if the callback is split
++			AC_DEFINE(HAVE_SPLIT_SHRINKER_CALLBACK, 1,
++				[cs->count_objects exists])
+ 		],[
+ 			AC_MSG_RESULT(no)
+-
+ 			dnl #
+-			dnl # 3.12 API change,
+-			dnl # cs->shrink() is logically split in to
+-			dnl # cs->count_objects() and cs->scan_objects()
++			dnl # 3.0 - 3.11 API change
++			dnl # cs->shrink(struct shrinker *, struct shrink_control *sc)
+ 			dnl #
+-			AC_MSG_CHECKING([if cs->count_objects callback exists])
+-			ZFS_LINUX_TEST_RESULT(
+-				[shrinker_cb_shrink_control_split],[
+-					AC_MSG_RESULT(yes)
+-					AC_DEFINE(HAVE_SPLIT_SHRINKER_CALLBACK, 1,
+-						[cs->count_objects exists])
++			AC_MSG_CHECKING([whether new 2-argument shrinker exists])
++			ZFS_LINUX_TEST_RESULT([shrinker_cb_shrink_control], [
++				AC_MSG_RESULT(yes)
++				AC_DEFINE(HAVE_SINGLE_SHRINKER_CALLBACK, 1,
++					[new shrinker callback wants 2 args])
+ 			],[
+-					ZFS_LINUX_TEST_ERROR([shrinker])
++				AC_MSG_RESULT(no)
++
++				dnl #
++				dnl # 3.12 API change,
++				dnl # cs->shrink() is logically split in to
++				dnl # cs->count_objects() and cs->scan_objects()
++				dnl #
++				AC_MSG_CHECKING([if cs->count_objects callback exists])
++				ZFS_LINUX_TEST_RESULT(
++					[shrinker_cb_shrink_control_split],[
++						AC_MSG_RESULT(yes)
++						AC_DEFINE(HAVE_SPLIT_SHRINKER_CALLBACK, 1,
++							[cs->count_objects exists])
++				],[
++						ZFS_LINUX_TEST_ERROR([shrinker])
++				])
+ 			])
+ 		])
+ 	])
+@@ -178,6 +246,7 @@ AC_DEFUN([ZFS_AC_KERNEL_SRC_SHRINKER], [
+ 	ZFS_AC_KERNEL_SRC_SHRINKER_CALLBACK
+ 	ZFS_AC_KERNEL_SRC_SHRINK_CONTROL_STRUCT
+ 	ZFS_AC_KERNEL_SRC_REGISTER_SHRINKER_VARARG
++	ZFS_AC_KERNEL_SRC_DYNAMIC_ALLOC_OF_SHRINKERS
+ ])
+ 
+ AC_DEFUN([ZFS_AC_KERNEL_SHRINKER], [
+diff --git a/include/os/linux/spl/sys/shrinker.h b/include/os/linux/spl/sys/shrinker.h
+index d472754be..67b875d9c 100644
+--- a/include/os/linux/spl/sys/shrinker.h
++++ b/include/os/linux/spl/sys/shrinker.h
+@@ -64,12 +64,24 @@
+  * }
+  */
+ 
+-#ifdef HAVE_REGISTER_SHRINKER_VARARG
++#if defined(HAVE_DYNAMIC_ALLOCATED_SHRINKER)
++/* Wrapper functions
++ * for shrinkers
++ */
++
++typedef void (*shrinker_initializer)(struct shrinker *shrink);
++void spl_dynamic_register_shrinker(struct shrinker **s, shrinker_initializer initializer);
++void spl_unregister_shrinker(struct shrinker **s);
++
++#define _spl_register_shrinker(x, initializer)	spl_dynamic_register_shrinker(x, initializer)
++#define spl_register_shrinker(x)		_spl_register_shrinker(x, x ## _initialize_shrinker)
++#elif defined(HAVE_REGISTER_SHRINKER_VARARG)
+ #define	spl_register_shrinker(x)	register_shrinker(x, "zfs-arc-shrinker")
++#define	spl_unregister_shrinker(x)	unregister_shrinker(x)
+ #else
+ #define	spl_register_shrinker(x)	register_shrinker(x)
+-#endif
+ #define	spl_unregister_shrinker(x)	unregister_shrinker(x)
++#endif
+ 
+ /*
+  * Linux 3.0 to 3.11 Shrinker API Compatibility.
+@@ -92,17 +104,30 @@ static struct shrinker varname = {					\
+ 
+ #define	SHRINK_STOP	(-1)
+ 
++/*
++ * Linux 6.7 and later Shrinker API Compatibility.
++ */
++#elif defined(HAVE_DYNAMIC_ALLOCATED_SHRINKER)
++#define SPL_SHRINKER_DECLARE(varname, countfunc, scanfunc, seek_cost)   \
++static void								\
++varname ## _initialize_shrinker(struct shrinker *shrink)		\
++{									\
++	shrink->count_objects = countfunc;				\
++	shrink->scan_objects = scanfunc;				\
++	shrink->seeks = seek_cost;					\
++}									\
++static struct shrinker* varname = NULL				        \
++
+ /*
+  * Linux 3.12 and later Shrinker API Compatibility.
+  */
+-#elif defined(HAVE_SPLIT_SHRINKER_CALLBACK)
++#elif defined(HAVE_SPLIT_SHRINKER_CALLBACK) && !defined(HAVE_DYNAMIC_ALLOCATED_SHRINKER)
+ #define	SPL_SHRINKER_DECLARE(varname, countfunc, scanfunc, seek_cost)	\
+ static struct shrinker varname = {					\
+ 	.count_objects = countfunc,					\
+ 	.scan_objects = scanfunc,					\
+ 	.seeks = seek_cost,						\
+ }
+-
+ #else
+ /*
+  * Linux 2.x to 2.6.22, or a newer shrinker API has been introduced.
+diff --git a/module/os/linux/spl/Makefile.in b/module/os/linux/spl/Makefile.in
+index b2325f91b..b44767cfe 100644
+--- a/module/os/linux/spl/Makefile.in
++++ b/module/os/linux/spl/Makefile.in
+@@ -15,3 +15,4 @@ $(MODULE)-objs += ../os/linux/spl/spl-tsd.o
+ $(MODULE)-objs += ../os/linux/spl/spl-vmem.o
+ $(MODULE)-objs += ../os/linux/spl/spl-xdr.o
+ $(MODULE)-objs += ../os/linux/spl/spl-zlib.o
++$(MODULE)-objs += ../os/linux/spl/spl-shrinker.o
+diff --git a/module/os/linux/spl/spl-shrinker.c b/module/os/linux/spl/spl-shrinker.c
+new file mode 100644
+index 000000000..970a2569f
+--- /dev/null
++++ b/module/os/linux/spl/spl-shrinker.c
+@@ -0,0 +1,62 @@
++/*
++ *  Copyright (C) 2023 Ryan Lahfa
++ *  Written by Ryan Lahfa <ryan@lahfa.xyz>.
++ *  UCRL-CODE-235197
++ *
++ *  This file is part of the SPL, Solaris Porting Layer.
++ *
++ *  The SPL is free software; you can redistribute it and/or modify it
++ *  under the terms of the GNU General Public License as published by the
++ *  Free Software Foundation; either version 2 of the License, or (at your
++ *  option) any later version.
++ *
++ *  The SPL is distributed in the hope that it will be useful, but WITHOUT
++ *  ANY WARRANTY; without even the implied warranty of MERCHANTABILITY or
++ *  FITNESS FOR A PARTICULAR PURPOSE.  See the GNU General Public License
++ *  for more details.
++ *
++ *  You should have received a copy of the GNU General Public License along
++ *  with the SPL.  If not, see <http://www.gnu.org/licenses/>.
++ *
++ *  Solaris Porting Layer (SPL) Atomic Implementation.
++ */
++
++#include <linux/mm.h>
++#include <linux/shrinker.h>
++#include <sys/shrinker.h>
++
++#if defined(HAVE_DYNAMIC_ALLOCATED_SHRINKER)
++
++/* Perform a dynamic allocation to create
++ * the shrinker (assumes it's freed and NULL)
++ * then initialize it according to the initialization function
++ * then register it in the shrinker subsystem.
++ */
++void
++spl_dynamic_register_shrinker(struct shrinker **s, shrinker_initializer initializer)
++{
++	*s = shrinker_alloc(0, "zfs-arc-shrinker");
++	if (!*s)
++	{
++		/* log an error */
++		return;
++	}
++	/*
++	 * We initialize the shrinker functions (seeks, count_objects, scan_objects)
++	 * before registering it.
++	 */
++	initializer(*s);
++	shrinker_register(*s);
++}
++EXPORT_SYMBOL(spl_dynamic_register_shrinker);
++
++void
++spl_unregister_shrinker(struct shrinker **s)
++{
++	if (*s == NULL) return;
++	shrinker_free(*s);
++	*s = NULL;
++}
++EXPORT_SYMBOL(spl_unregister_shrinker);
++
++#endif
+diff --git a/module/os/linux/zfs/zfs_vfsops.c b/module/os/linux/zfs/zfs_vfsops.c
+index e620eb43a..815324636 100644
+--- a/module/os/linux/zfs/zfs_vfsops.c
++++ b/module/os/linux/zfs/zfs_vfsops.c
+@@ -1243,7 +1243,12 @@ zfs_prune(struct super_block *sb, unsigned long nr_to_scan, int *objects)
+ {
+ 	zfsvfs_t *zfsvfs = sb->s_fs_info;
+ 	int error = 0;
++#if defined(HAVE_SHRINKER_AS_POINTER_IN_SUPER_BLOCK)
++	struct shrinker *shrinker = sb->s_shrink;
++#else
+ 	struct shrinker *shrinker = &sb->s_shrink;
++#endif
++
+ 	struct shrink_control sc = {
+ 		.nr_to_scan = nr_to_scan,
+ 		.gfp_mask = GFP_KERNEL,
+@@ -1254,7 +1259,7 @@ zfs_prune(struct super_block *sb, unsigned long nr_to_scan, int *objects)
+ #if defined(HAVE_SPLIT_SHRINKER_CALLBACK) && \
+ 	defined(SHRINK_CONTROL_HAS_NID) && \
+ 	defined(SHRINKER_NUMA_AWARE)
+-	if (sb->s_shrink.flags & SHRINKER_NUMA_AWARE) {
++	if (shrinker->flags & SHRINKER_NUMA_AWARE) {
+ 		*objects = 0;
+ 		for_each_online_node(sc.nid) {
+ 			*objects += (*shrinker->scan_objects)(shrinker, &sc);
+-- 
+2.42.0
+
diff --git a/pkgs/os-specific/linux/zfs/0001-zfs-tests-enable-NixOS-compat.patch b/pkgs/os-specific/linux/zfs/0001-zfs-tests-enable-NixOS-compat.patch
new file mode 100644
index 000000000000..57380cef1fd8
--- /dev/null
+++ b/pkgs/os-specific/linux/zfs/0001-zfs-tests-enable-NixOS-compat.patch
@@ -0,0 +1,74 @@
+From a2021b4d30c7959cea891c7a7c6d1d31442f9cd2 Mon Sep 17 00:00:00 2001
+From: Ryan Lahfa <ryan@lahfa.xyz>
+Date: Sat, 2 Dec 2023 15:29:43 +0100
+Subject: [PATCH] zfs-tests: enable NixOS compat
+
+---
+ scripts/zfs-tests.sh | 27 ++++++++++++++++++++-------
+ 1 file changed, 20 insertions(+), 7 deletions(-)
+
+diff --git a/scripts/zfs-tests.sh b/scripts/zfs-tests.sh
+index 1e0cf66d1..0a3bc4e66 100755
+--- a/scripts/zfs-tests.sh
++++ b/scripts/zfs-tests.sh
+@@ -53,6 +53,11 @@ ITERATIONS=1
+ ZFS_DBGMSG="$STF_SUITE/callbacks/zfs_dbgmsg.ksh"
+ ZFS_DMESG="$STF_SUITE/callbacks/zfs_dmesg.ksh"
+ UNAME=$(uname -s)
++if [ ! -f /etc/NIXOS ]; then
++	IS_NIXOS=0
++else
++	IS_NIXOS=1
++fi
+ RERUN=""
+ KMEMLEAK=""
+ 
+@@ -245,11 +250,15 @@ create_links() {
+ constrain_path() {
+ 	. "$STF_SUITE/include/commands.cfg"
+ 
+-	# On FreeBSD, base system zfs utils are in /sbin and OpenZFS utils
+-	# install to /usr/local/sbin. To avoid testing the wrong utils we
+-	# need /usr/local to come before / in the path search order.
+-	SYSTEM_DIRS="/usr/local/bin /usr/local/sbin"
+-	SYSTEM_DIRS="$SYSTEM_DIRS /usr/bin /usr/sbin /bin /sbin $LIBEXEC_DIR"
++	if [[ "$IS_NIXOS" == 1 ]]; then
++		SYSTEM_DIRS="${PATH//:/ } $LIBEXEC_DIR"
++	else
++		# On FreeBSD, base system zfs utils are in /sbin and OpenZFS utils
++		# install to /usr/local/sbin. To avoid testing the wrong utils we
++		# need /usr/local to come before / in the path search order.
++		SYSTEM_DIRS="/usr/local/bin /usr/local/sbin"
++		SYSTEM_DIRS="$SYSTEM_DIRS /usr/bin /usr/sbin /bin /sbin $LIBEXEC_DIR"
++	fi
+ 
+ 	if [ "$INTREE" = "yes" ]; then
+ 		# Constrained path set to ./zfs/bin/
+@@ -295,11 +304,13 @@ constrain_path() {
+ 	fi
+ 	create_links "$SYSTEM_DIRS" "$SYSTEM_FILES"
+ 
++	echo "$STF_MISSING_BIN"
++
+ 	# Exceptions
+ 	ln -fs "$STF_PATH/awk" "$STF_PATH/nawk"
+ 	if [ "$UNAME" = "Linux" ] ; then
+-		ln -fs /sbin/fsck.ext4 "$STF_PATH/fsck"
+-		ln -fs /sbin/mkfs.ext4 "$STF_PATH/newfs"
++		ln -fs "$(which fsck.ext4)" "$STF_PATH/fsck"
++		ln -fs "$(which mkfs.ext4)" "$STF_PATH/newfs"
+ 		ln -fs "$STF_PATH/gzip" "$STF_PATH/compress"
+ 		ln -fs "$STF_PATH/gunzip" "$STF_PATH/uncompress"
+ 		ln -fs "$STF_PATH/exportfs" "$STF_PATH/share"
+@@ -534,6 +545,8 @@ constrain_path
+ #
+ if [ "$UNAME" = "FreeBSD" ]; then
+ 	sudo ln -fs /usr/local/bin/ksh93 /bin/ksh
++else
++	sudo ln -fs $(which ksh) "$STF_PATH/ksh"
+ fi
+ [ -e "$STF_PATH/ksh" ] || fail "This test suite requires ksh."
+ [ -e "$STF_SUITE/include/default.cfg" ] || fail \
+-- 
+2.42.0
+
diff --git a/pkgs/os-specific/linux/zfs/0002-linux-support-new-inode-accessors-for-timestamps.patch b/pkgs/os-specific/linux/zfs/0002-linux-support-new-inode-accessors-for-timestamps.patch
new file mode 100644
index 000000000000..34a4e27522f2
--- /dev/null
+++ b/pkgs/os-specific/linux/zfs/0002-linux-support-new-inode-accessors-for-timestamps.patch
@@ -0,0 +1,378 @@
+From af5b2f5f7c47d91db107677c98afe7704e27c847 Mon Sep 17 00:00:00 2001
+From: Ryan Lahfa <ryan@lahfa.xyz>
+Date: Fri, 1 Dec 2023 23:02:29 +0100
+Subject: [PATCH 2/4] linux: support new inode accessors for timestamps
+
+---
+ config/kernel-current-time.m4             |  2 +-
+ config/kernel-inode-times.m4              | 36 +++++++++++++++++++----
+ include/os/linux/zfs/sys/zfs_znode_impl.h | 31 +++++++++++++++++++
+ include/os/linux/zfs/sys/zpl.h            | 19 ++++++++++++
+ module/os/linux/zfs/zfs_ctldir.c          |  6 ++--
+ module/os/linux/zfs/zfs_vnops_os.c        | 20 ++++++-------
+ module/os/linux/zfs/zfs_znode.c           | 27 +++++++++--------
+ module/os/linux/zfs/zpl_inode.c           |  4 +--
+ module/os/linux/zfs/zpl_xattr.c           |  6 ++--
+ 9 files changed, 113 insertions(+), 38 deletions(-)
+
+diff --git a/config/kernel-current-time.m4 b/config/kernel-current-time.m4
+index 3ceb5f63e..72b238901 100644
+--- a/config/kernel-current-time.m4
++++ b/config/kernel-current-time.m4
+@@ -7,7 +7,7 @@ AC_DEFUN([ZFS_AC_KERNEL_SRC_CURRENT_TIME], [
+ 		#include <linux/fs.h>
+ 	], [
+ 		struct inode ip __attribute__ ((unused));
+-		ip.i_atime = current_time(&ip);
++		current_time(&ip);
+ 	])
+ ])
+ 
+diff --git a/config/kernel-inode-times.m4 b/config/kernel-inode-times.m4
+index 9c016c790..662ac865d 100644
+--- a/config/kernel-inode-times.m4
++++ b/config/kernel-inode-times.m4
+@@ -27,6 +27,21 @@ AC_DEFUN([ZFS_AC_KERNEL_SRC_INODE_TIMES], [
+ 		memset(&ip, 0, sizeof(ip));
+ 		ts = ip.i_mtime;
+ 	])
++
++	dnl #
++	dnl # 6.7 API change
++	dnl # i_atime, i_mtime, i_ctime are tucked under __i_atime, __i_mtime, __i_ctime.
++	dnl # They have to be accessed via proper accessors and setters now.
++	ZFS_LINUX_TEST_SRC([inode_accessors], [
++		#include <linux/fs.h>
++	],[
++		struct inode ip;
++		struct timespec64 ts;
++
++		memset(&ip, 0, sizeof(ip));
++		ts = inode_get_mtime(&ip);
++		inode_set_mtime_to_ts(&ip, ts);
++	])
+ ])
+ 
+ AC_DEFUN([ZFS_AC_KERNEL_INODE_TIMES], [
+@@ -39,12 +54,21 @@ AC_DEFUN([ZFS_AC_KERNEL_INODE_TIMES], [
+ 		AC_MSG_RESULT(no)
+ 	])
+ 
+-	AC_MSG_CHECKING([whether inode->i_*time's are timespec64])
+-	ZFS_LINUX_TEST_RESULT([inode_times], [
+-		AC_MSG_RESULT(no)
+-	],[
++	AC_MSG_CHECKING([whether inode->i_*time's are to be accessed via accessors])
++	ZFS_LINUX_TEST_RESULT([inode_accessors], [
+ 		AC_MSG_RESULT(yes)
+-		AC_DEFINE(HAVE_INODE_TIMESPEC64_TIMES, 1,
+-		    [inode->i_*time's are timespec64])
++		AC_DEFINE(HAVE_INODE_TIMESTAMP_ACCESSORS, 1,
++			[inode_(get|set)_*time() exists])
++		AC_DEFINE(HAVE_INODE_TIMESPEC64_TIMES, 1, [inode->__i_*time's are timespec64 because of new accessors API])
++	],[
++		AC_MSG_RESULT(no)
++		AC_MSG_CHECKING([whether inode->i_*time's are timespec64])
++		ZFS_LINUX_TEST_RESULT([inode_times], [
++			AC_MSG_RESULT(no)
++		],[
++			AC_MSG_RESULT(yes)
++			AC_DEFINE(HAVE_INODE_TIMESPEC64_TIMES, 1,
++					[inode->i_*time's are timespec64])
++		])
+ 	])
+ ])
+diff --git a/include/os/linux/zfs/sys/zfs_znode_impl.h b/include/os/linux/zfs/sys/zfs_znode_impl.h
+index 9b9ac7a4f..8528a3d74 100644
+--- a/include/os/linux/zfs/sys/zfs_znode_impl.h
++++ b/include/os/linux/zfs/sys/zfs_znode_impl.h
+@@ -141,6 +141,37 @@ do {								\
+ 
+ extern unsigned int zfs_object_mutex_size;
+ 
++/*
++ * Encode ZFS stored time values from struct inode*
++ * for a specific time attribute, e.g. mtime, ctime, atime.
++ */
++#define ZFS_INODE_TIME_ENCODE(inode, stmp, time_type) \
++do {							\
++	inode_timespec_t ts;				\
++	ts = zpl_inode_get_ ## time_type (inode);	\
++	ZFS_TIME_ENCODE(&ts, stmp);			\
++} while (0)						\
++
++#define ZFS_INODE_MTIME_ENCODE(inode, stmp) ZFS_INODE_TIME_ENCODE(inode, stmp, mtime)
++#define ZFS_INODE_CTIME_ENCODE(inode, stmp) ZFS_INODE_TIME_ENCODE(inode, stmp, ctime)
++#define ZFS_INODE_ATIME_ENCODE(inode, stmp) ZFS_INODE_TIME_ENCODE(inode, stmp, atime)
++
++/*
++ * Decode ZFS stored time values into a struct inode*
++ * for a specific time attribute, e.g. mtime, ctime, atime.
++ */
++#define ZFS_INODE_TIME_DECODE(inode, stmp, time_type) \
++do {							\
++	inode_timespec_t ts;				\
++	ts = zpl_inode_get_ ## time_type (inode);	\
++	ZFS_TIME_DECODE(&ts, stmp);			\
++	zpl_inode_set_ ## time_type (inode, ts);	\
++} while (0)						\
++
++#define ZFS_INODE_MTIME_DECODE(inode, stmp) ZFS_INODE_TIME_DECODE(inode, stmp, mtime)
++#define ZFS_INODE_CTIME_DECODE(inode, stmp) ZFS_INODE_TIME_DECODE(inode, stmp, ctime)
++#define ZFS_INODE_ATIME_DECODE(inode, stmp) ZFS_INODE_TIME_DECODE(inode, stmp, atime)
++
+ /*
+  * Encode ZFS stored time values from a struct timespec / struct timespec64.
+  */
+diff --git a/include/os/linux/zfs/sys/zpl.h b/include/os/linux/zfs/sys/zpl.h
+index 4e08470e7..a2c334fda 100644
+--- a/include/os/linux/zfs/sys/zpl.h
++++ b/include/os/linux/zfs/sys/zpl.h
+@@ -20,6 +20,7 @@
+  */
+ /*
+  * Copyright (c) 2011, Lawrence Livermore National Security, LLC.
++ * Copyright (c) 2023, Ryan Lahfa.
+  */
+ 
+ #ifndef	_SYS_ZPL_H
+@@ -177,6 +178,24 @@ zpl_dir_emit_dots(struct file *file, zpl_dir_context_t *ctx)
+ }
+ #endif /* HAVE_VFS_ITERATE */
+ 
++#if defined(HAVE_INODE_TIMESTAMP_ACCESSORS)
++#define zpl_inode_get_mtime(ip)			inode_get_mtime(ip)
++#define zpl_inode_get_atime(ip)			inode_get_atime(ip)
++#define zpl_inode_get_ctime(ip)			inode_get_ctime(ip)
++
++#define zpl_inode_set_mtime(ip, ts)			inode_set_mtime_to_ts(ip, ts)
++#define zpl_inode_set_atime(ip, ts)			inode_set_atime_to_ts(ip, ts)
++#define zpl_inode_set_ctime(ip, ts)			inode_set_ctime_to_ts(ip, ts)
++#else
++#define zpl_inode_get_mtime(ip)			ip->m_time
++#define	zpl_inode_get_atime(ip)			ip->a_time
++#define	zpl_inode_get_ctime(ip)			ip->c_time
++
++#define zpl_inode_set_mtime(ip, ts)			ip->i_mtime = ts
++#define zpl_inode_set_atime(ip, ts)			ip->i_atime = ts
++#define zpl_inode_set_ctime(ip, ts)			ip->i_ctime = ts
++#endif
++
+ #if defined(HAVE_INODE_TIMESTAMP_TRUNCATE)
+ #define	zpl_inode_timestamp_truncate(ts, ip)	timestamp_truncate(ts, ip)
+ #elif defined(HAVE_INODE_TIMESPEC64_TIMES)
+diff --git a/module/os/linux/zfs/zfs_ctldir.c b/module/os/linux/zfs/zfs_ctldir.c
+index 0a3069210..fa1155d43 100644
+--- a/module/os/linux/zfs/zfs_ctldir.c
++++ b/module/os/linux/zfs/zfs_ctldir.c
+@@ -518,9 +518,9 @@ zfsctl_inode_alloc(zfsvfs_t *zfsvfs, uint64_t id,
+ 	ip->i_uid = SUID_TO_KUID(0);
+ 	ip->i_gid = SGID_TO_KGID(0);
+ 	ip->i_blkbits = SPA_MINBLOCKSHIFT;
+-	ip->i_atime = now;
+-	ip->i_mtime = now;
+-	ip->i_ctime = now;
++	zpl_inode_set_atime(ip, now);
++	zpl_inode_set_mtime(ip, now);
++	zpl_inode_set_ctime(ip, now);
+ 	ip->i_fop = fops;
+ 	ip->i_op = ops;
+ #if defined(IOP_XATTR)
+diff --git a/module/os/linux/zfs/zfs_vnops_os.c b/module/os/linux/zfs/zfs_vnops_os.c
+index 9c87a0d8c..56d998255 100644
+--- a/module/os/linux/zfs/zfs_vnops_os.c
++++ b/module/os/linux/zfs/zfs_vnops_os.c
+@@ -2441,15 +2441,14 @@ top:
+ 
+ 	if ((mask & ATTR_ATIME) || zp->z_atime_dirty) {
+ 		zp->z_atime_dirty = B_FALSE;
+-		ZFS_TIME_ENCODE(&ip->i_atime, atime);
++		ZFS_INODE_ATIME_ENCODE(ip, atime);
+ 		SA_ADD_BULK_ATTR(bulk, count, SA_ZPL_ATIME(zfsvfs), NULL,
+ 		    &atime, sizeof (atime));
+ 	}
+ 
+ 	if (mask & (ATTR_MTIME | ATTR_SIZE)) {
+ 		ZFS_TIME_ENCODE(&vap->va_mtime, mtime);
+-		ZTOI(zp)->i_mtime = zpl_inode_timestamp_truncate(
+-		    vap->va_mtime, ZTOI(zp));
++		zpl_inode_set_mtime(ZTOI(zp), zpl_inode_timestamp_truncate(vap->va_mtime, ZTOI(zp)));
+ 
+ 		SA_ADD_BULK_ATTR(bulk, count, SA_ZPL_MTIME(zfsvfs), NULL,
+ 		    mtime, sizeof (mtime));
+@@ -2457,8 +2456,7 @@ top:
+ 
+ 	if (mask & (ATTR_CTIME | ATTR_SIZE)) {
+ 		ZFS_TIME_ENCODE(&vap->va_ctime, ctime);
+-		ZTOI(zp)->i_ctime = zpl_inode_timestamp_truncate(vap->va_ctime,
+-		    ZTOI(zp));
++		zpl_inode_set_ctime(ZTOI(zp), zpl_inode_timestamp_truncate(vap->va_ctime, ZTOI(zp)));
+ 		SA_ADD_BULK_ATTR(bulk, count, SA_ZPL_CTIME(zfsvfs), NULL,
+ 		    ctime, sizeof (ctime));
+ 	}
+@@ -3657,8 +3655,8 @@ zfs_putpage(struct inode *ip, struct page *pp, struct writeback_control *wbc,
+ 	    &zp->z_pflags, 8);
+ 
+ 	/* Preserve the mtime and ctime provided by the inode */
+-	ZFS_TIME_ENCODE(&ip->i_mtime, mtime);
+-	ZFS_TIME_ENCODE(&ip->i_ctime, ctime);
++	ZFS_INODE_MTIME_ENCODE(ip, mtime);
++	ZFS_INODE_CTIME_ENCODE(ip, ctime);
+ 	zp->z_atime_dirty = B_FALSE;
+ 	zp->z_seq++;
+ 
+@@ -3752,9 +3750,9 @@ zfs_dirty_inode(struct inode *ip, int flags)
+ 	SA_ADD_BULK_ATTR(bulk, cnt, SA_ZPL_CTIME(zfsvfs), NULL, &ctime, 16);
+ 
+ 	/* Preserve the mode, mtime and ctime provided by the inode */
+-	ZFS_TIME_ENCODE(&ip->i_atime, atime);
+-	ZFS_TIME_ENCODE(&ip->i_mtime, mtime);
+-	ZFS_TIME_ENCODE(&ip->i_ctime, ctime);
++	ZFS_INODE_ATIME_ENCODE(ip, atime);
++	ZFS_INODE_MTIME_ENCODE(ip, mtime);
++	ZFS_INODE_CTIME_ENCODE(ip, ctime);
+ 	mode = ip->i_mode;
+ 
+ 	zp->z_mode = mode;
+@@ -3798,7 +3796,7 @@ zfs_inactive(struct inode *ip)
+ 		if (error) {
+ 			dmu_tx_abort(tx);
+ 		} else {
+-			ZFS_TIME_ENCODE(&ip->i_atime, atime);
++			ZFS_INODE_ATIME_ENCODE(ip, atime);
+ 			mutex_enter(&zp->z_lock);
+ 			(void) sa_update(zp->z_sa_hdl, SA_ZPL_ATIME(zfsvfs),
+ 			    (void *)&atime, sizeof (atime), tx);
+diff --git a/module/os/linux/zfs/zfs_znode.c b/module/os/linux/zfs/zfs_znode.c
+index 0236b3216..5c2805e2a 100644
+--- a/module/os/linux/zfs/zfs_znode.c
++++ b/module/os/linux/zfs/zfs_znode.c
+@@ -601,9 +601,9 @@ zfs_znode_alloc(zfsvfs_t *zfsvfs, dmu_buf_t *db, int blksz,
+ 	if (zp->z_pflags & ZFS_XATTR)
+ 		zp->z_xattr_parent = parent;
+ 
+-	ZFS_TIME_DECODE(&ip->i_atime, atime);
+-	ZFS_TIME_DECODE(&ip->i_mtime, mtime);
+-	ZFS_TIME_DECODE(&ip->i_ctime, ctime);
++	ZFS_INODE_ATIME_DECODE(ip, atime);
++	ZFS_INODE_MTIME_DECODE(ip, mtime);
++	ZFS_INODE_CTIME_DECODE(ip, ctime);
+ 	ZFS_TIME_DECODE(&zp->z_btime, btime);
+ 
+ 	ip->i_ino = zp->z_id;
+@@ -1276,9 +1276,9 @@ zfs_rezget(znode_t *zp)
+ 	zfs_uid_write(ZTOI(zp), z_uid);
+ 	zfs_gid_write(ZTOI(zp), z_gid);
+ 
+-	ZFS_TIME_DECODE(&ZTOI(zp)->i_atime, atime);
+-	ZFS_TIME_DECODE(&ZTOI(zp)->i_mtime, mtime);
+-	ZFS_TIME_DECODE(&ZTOI(zp)->i_ctime, ctime);
++	ZFS_INODE_ATIME_DECODE(ZTOI(zp), atime);
++	ZFS_INODE_MTIME_DECODE(ZTOI(zp), mtime);
++	ZFS_INODE_CTIME_DECODE(ZTOI(zp), ctime);
+ 	ZFS_TIME_DECODE(&zp->z_btime, btime);
+ 
+ 	if ((uint32_t)gen != ZTOI(zp)->i_generation) {
+@@ -1386,21 +1386,24 @@ zfs_zinactive(znode_t *zp)
+ boolean_t
+ zfs_relatime_need_update(const struct inode *ip)
+ {
+-	inode_timespec_t now;
++	inode_timespec_t now, atime, mtime, ctime;
+ 
+ 	gethrestime(&now);
++	atime = zpl_inode_get_atime(ip);
++	mtime = zpl_inode_get_mtime(ip);
++	ctime = zpl_inode_get_ctime(ip);
+ 	/*
+ 	 * In relatime mode, only update the atime if the previous atime
+ 	 * is earlier than either the ctime or mtime or if at least a day
+ 	 * has passed since the last update of atime.
+ 	 */
+-	if (zfs_compare_timespec(&ip->i_mtime, &ip->i_atime) >= 0)
++	if (zfs_compare_timespec(&mtime, &atime) >= 0)
+ 		return (B_TRUE);
+ 
+-	if (zfs_compare_timespec(&ip->i_ctime, &ip->i_atime) >= 0)
++	if (zfs_compare_timespec(&ctime, &atime) >= 0)
+ 		return (B_TRUE);
+ 
+-	if ((hrtime_t)now.tv_sec - (hrtime_t)ip->i_atime.tv_sec >= 24*60*60)
++	if ((hrtime_t)now.tv_sec - (hrtime_t)atime.tv_sec >= 24*60*60)
+ 		return (B_TRUE);
+ 
+ 	return (B_FALSE);
+@@ -1431,7 +1434,7 @@ zfs_tstamp_update_setup(znode_t *zp, uint_t flag, uint64_t mtime[2],
+ 
+ 	if (flag & ATTR_MTIME) {
+ 		ZFS_TIME_ENCODE(&now, mtime);
+-		ZFS_TIME_DECODE(&(ZTOI(zp)->i_mtime), mtime);
++		ZFS_INODE_MTIME_DECODE(ZTOI(zp), mtime);
+ 		if (ZTOZSB(zp)->z_use_fuids) {
+ 			zp->z_pflags |= (ZFS_ARCHIVE |
+ 			    ZFS_AV_MODIFIED);
+@@ -1440,7 +1443,7 @@ zfs_tstamp_update_setup(znode_t *zp, uint_t flag, uint64_t mtime[2],
+ 
+ 	if (flag & ATTR_CTIME) {
+ 		ZFS_TIME_ENCODE(&now, ctime);
+-		ZFS_TIME_DECODE(&(ZTOI(zp)->i_ctime), ctime);
++		ZFS_INODE_CTIME_DECODE(ZTOI(zp), ctime);
+ 		if (ZTOZSB(zp)->z_use_fuids)
+ 			zp->z_pflags |= ZFS_ARCHIVE;
+ 	}
+diff --git a/module/os/linux/zfs/zpl_inode.c b/module/os/linux/zfs/zpl_inode.c
+index 6efaaf438..866a5bda5 100644
+--- a/module/os/linux/zfs/zpl_inode.c
++++ b/module/os/linux/zfs/zpl_inode.c
+@@ -495,7 +495,7 @@ zpl_setattr(struct dentry *dentry, struct iattr *ia)
+ 	vap->va_ctime = ia->ia_ctime;
+ 
+ 	if (vap->va_mask & ATTR_ATIME)
+-		ip->i_atime = zpl_inode_timestamp_truncate(ia->ia_atime, ip);
++		zpl_inode_set_atime(ip, zpl_inode_timestamp_truncate(ia->ia_atime, ip));
+ 
+ 	cookie = spl_fstrans_mark();
+ 	error = -zfs_setattr(ITOZ(ip), vap, 0, cr);
+@@ -727,7 +727,7 @@ zpl_link(struct dentry *old_dentry, struct inode *dir, struct dentry *dentry)
+ 		return (-EMLINK);
+ 
+ 	crhold(cr);
+-	ip->i_ctime = current_time(ip);
++	zpl_inode_set_ctime(ip, current_time(ip));
+ 	/* Must have an existing ref, so igrab() cannot return NULL */
+ 	VERIFY3P(igrab(ip), !=, NULL);
+ 
+diff --git a/module/os/linux/zfs/zpl_xattr.c b/module/os/linux/zfs/zpl_xattr.c
+index 084817609..be2763fe5 100644
+--- a/module/os/linux/zfs/zpl_xattr.c
++++ b/module/os/linux/zfs/zpl_xattr.c
+@@ -510,7 +510,7 @@ zpl_xattr_set_dir(struct inode *ip, const char *name, const void *value,
+ 	error = -zfs_write_simple(xzp, value, size, pos, NULL);
+ out:
+ 	if (error == 0) {
+-		ip->i_ctime = current_time(ip);
++		zpl_inode_set_ctime(ip, current_time(ip));
+ 		zfs_mark_inode_dirty(ip);
+ 	}
+ 
+@@ -960,7 +960,7 @@ zpl_set_acl_impl(struct inode *ip, struct posix_acl *acl, int type)
+ 				 */
+ 				if (ip->i_mode != mode) {
+ 					ip->i_mode = mode;
+-					ip->i_ctime = current_time(ip);
++					zpl_inode_set_ctime(ip, current_time(ip));
+ 					zfs_mark_inode_dirty(ip);
+ 				}
+ 
+@@ -1119,7 +1119,7 @@ zpl_init_acl(struct inode *ip, struct inode *dir)
+ 			return (PTR_ERR(acl));
+ 		if (!acl) {
+ 			ip->i_mode &= ~current_umask();
+-			ip->i_ctime = current_time(ip);
++			zpl_inode_set_ctime(ip, current_time(ip));
+ 			zfs_mark_inode_dirty(ip);
+ 			return (0);
+ 		}
+-- 
+2.42.0
+
diff --git a/pkgs/os-specific/linux/zfs/0003-linux-support-the-new-generic_fillattr-with-request-.patch b/pkgs/os-specific/linux/zfs/0003-linux-support-the-new-generic_fillattr-with-request-.patch
new file mode 100644
index 000000000000..5ff9ab021e2c
--- /dev/null
+++ b/pkgs/os-specific/linux/zfs/0003-linux-support-the-new-generic_fillattr-with-request-.patch
@@ -0,0 +1,125 @@
+From 9ca49b56a8954ab72f9805828545f4bdfecbef68 Mon Sep 17 00:00:00 2001
+From: Ryan Lahfa <ryan@lahfa.xyz>
+Date: Sat, 2 Dec 2023 13:30:32 +0100
+Subject: [PATCH 3/4] linux: support the new generic_fillattr with request
+ masks
+
+---
+ config/kernel-generic_fillattr.m4          | 40 ++++++++++++++++------
+ include/os/linux/kernel/linux/vfs_compat.h | 17 ++++++---
+ module/os/linux/zfs/zfs_vnops_os.c         |  2 +-
+ 3 files changed, 44 insertions(+), 15 deletions(-)
+
+diff --git a/config/kernel-generic_fillattr.m4 b/config/kernel-generic_fillattr.m4
+index 02dee4d4c..272eae1f0 100644
+--- a/config/kernel-generic_fillattr.m4
++++ b/config/kernel-generic_fillattr.m4
+@@ -7,6 +7,9 @@ dnl #
+ dnl # 6.3 API
+ dnl # generic_fillattr() now takes struct mnt_idmap* as the first argument
+ dnl #
++dnl # 6.7 API
++dnl # generic_fillattr() now takes a u32 request mask as the second argument
++dnl #
+ AC_DEFUN([ZFS_AC_KERNEL_SRC_GENERIC_FILLATTR], [
+ 	ZFS_LINUX_TEST_SRC([generic_fillattr_userns], [
+ 		#include <linux/fs.h>
+@@ -25,22 +28,39 @@ AC_DEFUN([ZFS_AC_KERNEL_SRC_GENERIC_FILLATTR], [
+ 		struct kstat *k = NULL;
+ 		generic_fillattr(idmap, in, k);
+ 	])
++
++	ZFS_LINUX_TEST_SRC([generic_fillattr_mnt_idmap_with_mask], [
++		#include <linux/fs.h>
++	],[
++		struct mnt_idmap *idmap = NULL;
++		struct inode *in = NULL;
++		struct kstat *k = NULL;
++		generic_fillattr(idmap, 0x0, in, k);
++	])
+ ])
+ 
+ AC_DEFUN([ZFS_AC_KERNEL_GENERIC_FILLATTR], [
+-	AC_MSG_CHECKING([whether generic_fillattr requires struct mnt_idmap*])
+-	ZFS_LINUX_TEST_RESULT([generic_fillattr_mnt_idmap], [
++	AC_MSG_CHECKING([whether generic_fillattr requires a request mask and a struct mnt_idmap*])
++	ZFS_LINUX_TEST_RESULT([generic_fillattr_mnt_idmap_with_mask], [
+ 		AC_MSG_RESULT([yes])
+-		AC_DEFINE(HAVE_GENERIC_FILLATTR_IDMAP, 1,
+-		    [generic_fillattr requires struct mnt_idmap*])
+-	],[
+-		AC_MSG_CHECKING([whether generic_fillattr requires struct user_namespace*])
+-		ZFS_LINUX_TEST_RESULT([generic_fillattr_userns], [
++		AC_DEFINE(HAVE_GENERIC_FILLATTR_IDMAP_WITH_MASK, 1,
++			[generic_fillattr requires struct mnt_idmap* and a u32 request mask])
++	], [
++		AC_MSG_RESULT([no])
++		AC_MSG_CHECKING([whether generic_fillattr requires only struct mnt_idmap*])
++		ZFS_LINUX_TEST_RESULT([generic_fillattr_mnt_idmap], [
+ 			AC_MSG_RESULT([yes])
+-			AC_DEFINE(HAVE_GENERIC_FILLATTR_USERNS, 1,
+-			    [generic_fillattr requires struct user_namespace*])
++			AC_DEFINE(HAVE_GENERIC_FILLATTR_IDMAP, 1,
++					[generic_fillattr requires only struct mnt_idmap*])
+ 		],[
+-			AC_MSG_RESULT([no])
++			AC_MSG_CHECKING([whether generic_fillattr requires struct user_namespace*])
++			ZFS_LINUX_TEST_RESULT([generic_fillattr_userns], [
++				AC_MSG_RESULT([yes])
++				AC_DEFINE(HAVE_GENERIC_FILLATTR_USERNS, 1,
++						[generic_fillattr requires struct user_namespace*])
++			],[
++				AC_MSG_RESULT([no])
++			])
+ 		])
+ 	])
+ ])
+diff --git a/include/os/linux/kernel/linux/vfs_compat.h b/include/os/linux/kernel/linux/vfs_compat.h
+index e82bbf755..d278d3b75 100644
+--- a/include/os/linux/kernel/linux/vfs_compat.h
++++ b/include/os/linux/kernel/linux/vfs_compat.h
+@@ -464,15 +464,24 @@ zpl_is_32bit_api(void)
+  * 6.3 API change
+  * generic_fillattr() first arg is changed to struct mnt_idmap *
+  *
++ * 6.7 API change
++ * generic_fillattr() second arg is now a u32 request mask to filter
++ * the attributes to fill.
++ *
+  */
+-#ifdef HAVE_GENERIC_FILLATTR_IDMAP
+-#define	zpl_generic_fillattr(idmap, ip, sp)	\
++#if defined(HAVE_GENERIC_FILLATTR_IDMAP_WITH_MASK)
++#define zpl_generic_fillattr(idmap, request_mask, ip, sp) \
++	generic_fillattr(idmap, request_mask, ip, sp)
++#elif defined(HAVE_GENERIC_FILLATTR_IDMAP)
++#define	zpl_generic_fillattr(idmap, request_mask, ip, sp)	\
+     generic_fillattr(idmap, ip, sp)
+ #elif defined(HAVE_GENERIC_FILLATTR_USERNS)
+-#define	zpl_generic_fillattr(user_ns, ip, sp)	\
++#define	zpl_generic_fillattr(user_ns, request_mask, ip, sp)	\
+     generic_fillattr(user_ns, ip, sp)
+ #else
+-#define	zpl_generic_fillattr(user_ns, ip, sp)	generic_fillattr(ip, sp)
++#define	zpl_generic_fillattr(user_ns, request_mask, ip, sp)	generic_fillattr(ip, sp)
++/* Introduced in 4.11 with the statx system call */
++#define STATX_BASIC_STATS        0x000007ffU
+ #endif
+ 
+ #endif /* _ZFS_VFS_H */
+diff --git a/module/os/linux/zfs/zfs_vnops_os.c b/module/os/linux/zfs/zfs_vnops_os.c
+index 56d998255..2363ee691 100644
+--- a/module/os/linux/zfs/zfs_vnops_os.c
++++ b/module/os/linux/zfs/zfs_vnops_os.c
+@@ -1687,7 +1687,7 @@ zfs_getattr_fast(zidmap_t *user_ns, struct inode *ip, struct kstat *sp)
+ 
+ 	mutex_enter(&zp->z_lock);
+ 
+-	zpl_generic_fillattr(user_ns, ip, sp);
++	zpl_generic_fillattr(user_ns, STATX_BASIC_STATS, ip, sp);
+ 	/*
+ 	 * +1 link count for root inode with visible '.zfs' directory.
+ 	 */
+-- 
+2.42.0
+
diff --git a/pkgs/os-specific/linux/zfs/0004-linux-support-sync_blockdev-instead-of-fsync_bdev-tr.patch b/pkgs/os-specific/linux/zfs/0004-linux-support-sync_blockdev-instead-of-fsync_bdev-tr.patch
new file mode 100644
index 000000000000..d290f4c937b1
--- /dev/null
+++ b/pkgs/os-specific/linux/zfs/0004-linux-support-sync_blockdev-instead-of-fsync_bdev-tr.patch
@@ -0,0 +1,76 @@
+From 1a402403448a4f164d9686cd951a067abc3d541c Mon Sep 17 00:00:00 2001
+From: Ryan Lahfa <ryan@lahfa.xyz>
+Date: Sat, 2 Dec 2023 14:21:04 +0100
+Subject: [PATCH 4/4] linux: support `sync_blockdev` instead of `fsync_bdev`
+ transparently
+
+---
+ config/kernel-block-device-operations.m4 | 38 ++++++++++++++++++++++++
+ module/os/linux/zfs/zvol_os.c            |  2 +-
+ 2 files changed, 39 insertions(+), 1 deletion(-)
+
+diff --git a/config/kernel-block-device-operations.m4 b/config/kernel-block-device-operations.m4
+index d13c1337b..5b46ae95e 100644
+--- a/config/kernel-block-device-operations.m4
++++ b/config/kernel-block-device-operations.m4
+@@ -108,6 +108,44 @@ AC_DEFUN([ZFS_AC_KERNEL_SRC_BLOCK_DEVICE_OPERATIONS_REVALIDATE_DISK], [
+ 	], [], [])
+ ])
+ 
++dnl #
++dnl # 6.7 API change
++dnl # fsync_bdev was removed
++dnl #
++AC_DEFUN([ZFS_AC_KERNEL_SRC_FSYNC_BDEV], [
++	ZFS_LINUX_TEST_SRC([fsync_bdev], [
++		#include <linux/blk.h>
++
++		struct block_device *bdev = NULL;
++		fsync_bdev(bdev);
++	], [], [])
++])
++AC_DEFUN([ZFS_AC_KERNEL_SRC_sync_blockdev], [
++	ZFS_LINUX_TEST_SRC([sync_blockdev], [
++		#include <linux/blk.h>
++
++		struct block_device *bdev = NULL;
++		sync_blockdev(bdev);
++	], [], [])
++])
++
++
++AC_DEFUN([ZFS_AC_KERNEL_FSYNC_BDEV], [
++	AC_MSG_CHECKING([whether sync_blockdev() exists])
++	ZFS_LINUX_TEST_RESULT([sync_blockdev], [
++		AC_MSG_RESULT(yes)
++	], [
++		AC_MSG_RESULT(no)
++		AC_MSG_CHECKING([whether fsync_bdev() exists])
++		ZFS_LINUX_TEST_RESULT([fsync_bdev], [
++			AC_MSG_RESULT(yes)
++			AC_DEFINE([sync_blockdev], [fsync_bdev], [Define sync_blockdev as fsync_bdev])
++		], [
++			ZFS_LINUX_TEST_ERROR([fsync_bdev()])
++		])
++	])
++])
++
+ AC_DEFUN([ZFS_AC_KERNEL_BLOCK_DEVICE_OPERATIONS_REVALIDATE_DISK], [
+ 	AC_MSG_CHECKING([whether bops->revalidate_disk() exists])
+ 	ZFS_LINUX_TEST_RESULT([block_device_operations_revalidate_disk], [
+diff --git a/module/os/linux/zfs/zvol_os.c b/module/os/linux/zfs/zvol_os.c
+index 36f40ba57..cabb7db81 100644
+--- a/module/os/linux/zfs/zvol_os.c
++++ b/module/os/linux/zfs/zvol_os.c
+@@ -694,7 +694,7 @@ zvol_ioctl(struct block_device *bdev, fmode_t mode,
+ 
+ 	switch (cmd) {
+ 	case BLKFLSBUF:
+-		fsync_bdev(bdev);
++		sync_blockdev(bdev);
+ 		invalidate_bdev(bdev);
+ 		rw_enter(&zv->zv_suspend_lock, RW_READER);
+ 
+-- 
+2.42.0
+
diff --git a/pkgs/os-specific/linux/zfs/2_1.nix b/pkgs/os-specific/linux/zfs/2_1.nix
index 4642bc20f6fc..79f599fd5cca 100644
--- a/pkgs/os-specific/linux/zfs/2_1.nix
+++ b/pkgs/os-specific/linux/zfs/2_1.nix
@@ -18,16 +18,22 @@ callPackage ./generic.nix args {
   # check the release notes for compatible kernels
   kernelCompatible =
     if stdenv'.isx86_64 || removeLinuxDRM
-    then kernel.kernelOlder "6.6"
+    then kernel.kernelOlder "6.8"
     else kernel.kernelOlder "6.2";
 
   latestCompatibleLinuxPackages = if stdenv'.isx86_64 || removeLinuxDRM
-    then linuxKernel.packages.linux_6_5
+    then linuxKernel.packages.linux_6_7
     else linuxKernel.packages.linux_6_1;
 
   # This is a fixed version to the 2.1.x series, move only
   # if the 2.1.x series moves.
   version = "2.1.14";
+  extraPatches = [
+    ./0001-spl-add-shrinker-compatibility-for-6.7.patch
+    ./0002-linux-support-new-inode-accessors-for-timestamps.patch
+    ./0003-linux-support-the-new-generic_fillattr-with-request-.patch
+    ./0004-linux-support-sync_blockdev-instead-of-fsync_bdev-tr.patch
+  ];
 
   hash = "sha256-RVAoZbV9yclGuN+D37SB6UCRFbbLEpBoyrQOQCVsQwE=";
 
diff --git a/pkgs/os-specific/linux/zfs/generic.nix b/pkgs/os-specific/linux/zfs/generic.nix
index 566af6950d48..58965eed682b 100644
--- a/pkgs/os-specific/linux/zfs/generic.nix
+++ b/pkgs/os-specific/linux/zfs/generic.nix
@@ -4,6 +4,7 @@ let
   , autoreconfHook269, util-linux, nukeReferences, coreutils
   , perl
   , configFile ? "all"
+  , withTestSuite ? false
 
   # Userspace dependencies
   , zlib, libuuid, python3, attr, openssl
@@ -14,6 +15,7 @@ let
   , sysstat, pkg-config
   , curl
   , pam
+  , ksh
 
   # Kernel dependencies
   , kernel ? null
@@ -63,7 +65,7 @@ let
       inherit rev hash;
     };
 
-    patches = extraPatches;
+    patches = (lib.optional (!isAtLeast22Series) ./0001-zfs-tests-enable-NixOS-compat.patch) ++ extraPatches;
 
     postPatch = optionalString buildKernel ''
       patchShebangs scripts
@@ -111,7 +113,8 @@ let
     buildInputs = optionals buildUser [ zlib libuuid attr libtirpc pam ]
       ++ optional buildUser openssl
       ++ optional buildUser curl
-      ++ optional (buildUser && enablePython) python3;
+      ++ optional (buildUser && enablePython) python3
+      ++ optional (buildUser && withTestSuite) ksh;
 
     # for zdb to get the rpath to libgcc_s, needed for pthread_cancel to work
     NIX_CFLAGS_LINK = "-lgcc_s";
@@ -179,9 +182,13 @@ let
          sed -i '/zfs-import-scan.service/d' $i
          substituteInPlace $i --replace "zfs-import-cache.service" "zfs-import.target"
       done
-
-      # Remove tests because they add a runtime dependency on gcc
-      rm -rf $out/share/zfs/zfs-tests
+      ${if withTestSuite then ''
+        # Patch with ksh interpreter.
+        patchShebangs tests
+      '' else ''
+        # Remove tests because they add a runtime dependency on gcc
+        rm -rf $out/share/zfs/zfs-tests
+      ''}
 
       # Add Bash completions.
       install -v -m444 -D -t $out/share/bash-completion/completions contrib/bash_completion.d/zfs
@@ -205,6 +212,10 @@ let
       userspaceTools = genericBuild (outerArgs // {
         configFile = "user";
       }) innerArgs;
+      testsuiteTools = genericBuild (outerArgs // {
+        configFile = "user";
+        withTestSuite = true;
+      }) innerArgs;
 
       inherit tests;
     };
