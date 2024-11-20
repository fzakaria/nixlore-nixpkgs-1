From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] gcc: remove GCC < 7 detritus
Date: Wed, 20 Nov 2024 20:39:55 +0000
Message-ID: <357657.patch.ac283f30a585@nixpkgs.nixlore.dev>
In-Reply-To: <357657@nixpkgs.nixlore.dev>
References: <357657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357657/commits/ac283f30a58539980a5c6ee71a78c96f391f1741
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gcc/patches/4.9/darwin-clang-as.patch     |  16 -
 .../6/0001-Fix-build-for-glibc-2.31.patch     |  62 ----
 ...thread-model-support-from-mcfgthread.patch | 285 ------------------
 .../AvailabilityInternal.h-fixincludes.patch  | 105 -------
 .../gcc/patches/6/gnat-glibc234.patch         |  30 --
 .../6/gogcc-workaround-glibc-2.36.patch       |  14 -
 .../6/libstdc++-disable-flat_namespace.patch  |  26 --
 pkgs/development/compilers/gcc/versions.nix   |   2 -
 8 files changed, 540 deletions(-)
 delete mode 100644 pkgs/development/compilers/gcc/patches/4.9/darwin-clang-as.patch
 delete mode 100644 pkgs/development/compilers/gcc/patches/6/0001-Fix-build-for-glibc-2.31.patch
 delete mode 100644 pkgs/development/compilers/gcc/patches/6/Added-mcf-thread-model-support-from-mcfgthread.patch
 delete mode 100644 pkgs/development/compilers/gcc/patches/6/AvailabilityInternal.h-fixincludes.patch
 delete mode 100644 pkgs/development/compilers/gcc/patches/6/gnat-glibc234.patch
 delete mode 100644 pkgs/development/compilers/gcc/patches/6/gogcc-workaround-glibc-2.36.patch
 delete mode 100644 pkgs/development/compilers/gcc/patches/6/libstdc++-disable-flat_namespace.patch

diff --git a/pkgs/development/compilers/gcc/patches/4.9/darwin-clang-as.patch b/pkgs/development/compilers/gcc/patches/4.9/darwin-clang-as.patch
deleted file mode 100644
index 095713eb6c8c..000000000000
--- a/pkgs/development/compilers/gcc/patches/4.9/darwin-clang-as.patch
+++ /dev/null
@@ -1,16 +0,0 @@
-diff -ur a/libgcc/config/t-darwin b/libgcc/config/t-darwin
---- a/libgcc/config/t-darwin	2012-07-14 09:50:59.000000000 -0400
-+++ b/libgcc/config/t-darwin	2023-11-05 21:26:11.696825584 -0500
-@@ -7,12 +7,6 @@
- crttme.o: $(srcdir)/config/darwin-crt-tm.c
- 	$(crt_compile) $(DARWIN_EXTRA_CRT_BUILD_CFLAGS) -DEND -c $<
- 
--# -pipe because there's an assembler bug, 4077127, which causes
--# it to not properly process the first # directive, causing temporary
--# file names to appear in stabs, causing the bootstrap to fail.  Using -pipe
--# works around this by not having any temporary file names.
--HOST_LIBGCC2_CFLAGS += -pipe
--
- # Use unwind-dw2-fde-darwin
- LIB2ADDEH = $(srcdir)/unwind-dw2.c $(srcdir)/config/unwind-dw2-fde-darwin.c \
-   $(srcdir)/unwind-sjlj.c $(srcdir)/unwind-c.c
diff --git a/pkgs/development/compilers/gcc/patches/6/0001-Fix-build-for-glibc-2.31.patch b/pkgs/development/compilers/gcc/patches/6/0001-Fix-build-for-glibc-2.31.patch
deleted file mode 100644
index 0cd04e218caf..000000000000
--- a/pkgs/development/compilers/gcc/patches/6/0001-Fix-build-for-glibc-2.31.patch
+++ /dev/null
@@ -1,62 +0,0 @@
-From 8b55f1047cf3491429c1af607e5dac08a81db6e1 Mon Sep 17 00:00:00 2001
-From: Maximilian Bosch <maximilian@mbosch.me>
-Date: Thu, 20 Feb 2020 15:08:36 +0100
-Subject: [PATCH] Fix build for glibc 2.31
-
----
- .../sanitizer_platform_limits_posix.cc            |  5 +++--
- .../sanitizer_platform_limits_posix.h             | 15 +--------------
- 2 files changed, 4 insertions(+), 16 deletions(-)
-
-diff --git a/libsanitizer/sanitizer_common/sanitizer_platform_limits_posix.cc b/libsanitizer/sanitizer_common/sanitizer_platform_limits_posix.cc
-index 069d8d557..c49c28c6e 100644
---- a/libsanitizer/sanitizer_common/sanitizer_platform_limits_posix.cc
-+++ b/libsanitizer/sanitizer_common/sanitizer_platform_limits_posix.cc
-@@ -1130,8 +1130,9 @@ CHECK_SIZE_AND_OFFSET(ipc_perm, cgid);
- #ifndef __GLIBC_PREREQ
- #define __GLIBC_PREREQ(x, y) 0
- #endif
--#if !defined(__aarch64__) || !SANITIZER_LINUX || __GLIBC_PREREQ (2, 21)
--/* On aarch64 glibc 2.20 and earlier provided incorrect mode field.  */
-+#if !SANITIZER_LINUX || __GLIBC_PREREQ (2, 31)
-+/* glibc 2.30 and earlier provided 16-bit mode field instead of 32-bit
-+   on many architectures.  */
- CHECK_SIZE_AND_OFFSET(ipc_perm, mode);
- #endif
- 
-diff --git a/libsanitizer/sanitizer_common/sanitizer_platform_limits_posix.h b/libsanitizer/sanitizer_common/sanitizer_platform_limits_posix.h
-index 304d04e39..568081a79 100644
---- a/libsanitizer/sanitizer_common/sanitizer_platform_limits_posix.h
-+++ b/libsanitizer/sanitizer_common/sanitizer_platform_limits_posix.h
-@@ -200,27 +200,14 @@ namespace __sanitizer {
-     unsigned __seq;
-     u64 __unused1;
-     u64 __unused2;
--#elif defined(__mips__) || defined(__aarch64__)
--    unsigned int mode;
--    unsigned short __seq;
--    unsigned short __pad1;
--    unsigned long __unused1;
--    unsigned long __unused2;
- #elif defined(__sparc__)
--# if defined(__arch64__)
-     unsigned mode;
--    unsigned short __pad1;
--# else
--    unsigned short __pad1;
--    unsigned short mode;
-     unsigned short __pad2;
--# endif
-     unsigned short __seq;
-     unsigned long long __unused1;
-     unsigned long long __unused2;
- #else
--    unsigned short mode;
--    unsigned short __pad1;
-+    unsigned int mode;
-     unsigned short __seq;
-     unsigned short __pad2;
- #if defined(__x86_64__) && !defined(_LP64)
--- 
-2.25.0
-
diff --git a/pkgs/development/compilers/gcc/patches/6/Added-mcf-thread-model-support-from-mcfgthread.patch b/pkgs/development/compilers/gcc/patches/6/Added-mcf-thread-model-support-from-mcfgthread.patch
deleted file mode 100644
index 25e3a902cbf2..000000000000
--- a/pkgs/development/compilers/gcc/patches/6/Added-mcf-thread-model-support-from-mcfgthread.patch
+++ /dev/null
@@ -1,285 +0,0 @@
-From 30534f48c6ede142dad0008d1641392d82b8a137 Mon Sep 17 00:00:00 2001
-From: Liu Hao <lh_mouse@126.com>
-Date: Mon, 18 Apr 2016 11:50:55 +0800
-Subject: [PATCH] Added 'mcf' thread model support from mcfgthread.
-
-Signed-off-by: Liu Hao <lh_mouse@126.com>
----
- config/gthr.m4                          |  1 +
- gcc/config.gcc                          |  3 +++
- gcc/config/i386/mingw-mcfgthread.h      |  1 +
- gcc/config/i386/mingw-w64.h             |  2 +-
- gcc/config/i386/mingw32.h               | 11 ++++++++++-
- gcc/configure                           |  2 +-
- gcc/configure.ac                        |  2 +-
- libatomic/configure.tgt                 |  2 +-
- libgcc/config.host                      |  6 ++++++
- libgcc/config/i386/gthr-mcf.h           |  1 +
- libgcc/config/i386/t-mingw-mcfgthread   |  2 ++
- libgcc/configure                        |  1 +
- libstdc++-v3/configure                  |  1 +
- libstdc++-v3/libsupc++/atexit_thread.cc | 18 ++++++++++++++++++
- libstdc++-v3/libsupc++/guard.cc         | 23 +++++++++++++++++++++++
- 15 files changed, 71 insertions(+), 5 deletions(-)
- create mode 100644 gcc/config/i386/mingw-mcfgthread.h
- create mode 100644 libgcc/config/i386/gthr-mcf.h
- create mode 100644 libgcc/config/i386/t-mingw-mcfgthread
-
-diff --git a/config/gthr.m4 b/config/gthr.m4
-index 7b29f1f3327..82e21fe1709 100644
---- a/config/gthr.m4
-+++ b/config/gthr.m4
-@@ -21,6 +21,7 @@ case $1 in
-     tpf)	thread_header=config/s390/gthr-tpf.h ;;
-     vxworks)	thread_header=config/gthr-vxworks.h ;;
-     win32)	thread_header=config/i386/gthr-win32.h ;;
-+    mcf)	thread_header=config/i386/gthr-mcf.h ;;
- esac
- AC_SUBST(thread_header)
- ])
-diff --git a/gcc/config.gcc b/gcc/config.gcc
-index 858b878d4b3..6f745790d64 100644
---- a/gcc/config.gcc
-+++ b/gcc/config.gcc
-@@ -1722,6 +1722,9 @@ i[34567]86-*-mingw* | x86_64-*-mingw*)
- 	if test x$enable_threads = xposix ; then
- 		tm_file="${tm_file} i386/mingw-pthread.h"
- 	fi
-+	if test x$enable_threads = xmcf ; then
-+		tm_file="${tm_file} i386/mingw-mcfgthread.h"
-+	fi
- 	tm_file="${tm_file} i386/mingw32.h"
- 	# This makes the logic if mingw's or the w64 feature set has to be used
- 	case ${target} in
-diff --git a/gcc/config/i386/mingw-mcfgthread.h b/gcc/config/i386/mingw-mcfgthread.h
-new file mode 100644
-index 00000000000..ec381a7798f
---- /dev/null
-+++ b/gcc/config/i386/mingw-mcfgthread.h
-@@ -0,0 +1 @@
-+#define TARGET_USE_MCFGTHREAD 1
-diff --git a/gcc/config/i386/mingw-w64.h b/gcc/config/i386/mingw-w64.h
-index fe11333a2d1..cac85802f38 100644
---- a/gcc/config/i386/mingw-w64.h
-+++ b/gcc/config/i386/mingw-w64.h
-@@ -48,7 +48,7 @@ along with GCC; see the file COPYING3.  If not see
- 		 "%{mwindows:-lgdi32 -lcomdlg32} " \
-      "%{fvtable-verify=preinit:-lvtv -lpsapi; \
-         fvtable-verify=std:-lvtv -lpsapi} " \
--		 "-ladvapi32 -lshell32 -luser32 -lkernel32"
-+		 LIB_MCFGTHREAD "-ladvapi32 -lshell32 -luser32 -lkernel32"
- 
- #undef SPEC_32
- #undef SPEC_64
-diff --git a/gcc/config/i386/mingw32.h b/gcc/config/i386/mingw32.h
-index e04818966fa..7b75a372506 100644
---- a/gcc/config/i386/mingw32.h
-+++ b/gcc/config/i386/mingw32.h
-@@ -32,6 +32,14 @@ along with GCC; see the file COPYING3.  If not see
- 	 | MASK_STACK_PROBE | MASK_ALIGN_DOUBLE \
- 	 | MASK_MS_BITFIELD_LAYOUT)
- 
-+#ifndef TARGET_USE_MCFGTHREAD
-+#define CPP_MCFGTHREAD()  ((void)0)
-+#define LIB_MCFGTHREAD     ""
-+#else
-+#define CPP_MCFGTHREAD()  (builtin_define("__USING_MCFGTHREAD__"))
-+#define LIB_MCFGTHREAD     " -lmcfgthread "
-+#endif
-+
- /* See i386/crtdll.h for an alternative definition. _INTEGRAL_MAX_BITS
-    is for compatibility with native compiler.  */
- #define EXTRA_OS_CPP_BUILTINS()					\
-@@ -50,6 +58,7 @@ along with GCC; see the file COPYING3.  If not see
- 	  builtin_define_std ("WIN64");				\
- 	  builtin_define ("_WIN64");				\
- 	}							\
-+	CPP_MCFGTHREAD();	\
-     }								\
-   while (0)
- 
-@@ -93,7 +102,7 @@ along with GCC; see the file COPYING3.  If not see
- 		 "%{mwindows:-lgdi32 -lcomdlg32} " \
-      "%{fvtable-verify=preinit:-lvtv -lpsapi; \
-         fvtable-verify=std:-lvtv -lpsapi} " \
--                 "-ladvapi32 -lshell32 -luser32 -lkernel32"
-+                 LIB_MCFGTHREAD "-ladvapi32 -lshell32 -luser32 -lkernel32"
- 
- /* Weak symbols do not get resolved if using a Windows dll import lib.
-    Make the unwind registration references strong undefs.  */
-diff --git a/gcc/configure b/gcc/configure
-index 954673c1c43..6b5667f1c70 100755
---- a/gcc/configure
-+++ b/gcc/configure
-@@ -11702,7 +11702,7 @@ case ${enable_threads} in
-     target_thread_file='single'
-     ;;
-   aix | dce | lynx | mipssde | posix | rtems | \
--  single | tpf | vxworks | win32)
-+  single | tpf | vxworks | win32 | mcf)
-     target_thread_file=${enable_threads}
-     ;;
-   *)
-diff --git a/gcc/configure.ac b/gcc/configure.ac
-index 4c65d441e72..e6fa04ada4f 100644
---- a/gcc/configure.ac
-+++ b/gcc/configure.ac
-@@ -1593,7 +1593,7 @@ case ${enable_threads} in
-     target_thread_file='single'
-     ;;
-   aix | dce | lynx | mipssde | posix | rtems | \
--  single | tpf | vxworks | win32)
-+  single | tpf | vxworks | win32 | mcf)
-     target_thread_file=${enable_threads}
-     ;;
-   *)
-diff --git a/libatomic/configure.tgt b/libatomic/configure.tgt
-index eab2765d7fd..f4058b6f4a2 100644
---- a/libatomic/configure.tgt
-+++ b/libatomic/configure.tgt
-@@ -124,7 +124,7 @@ case "${target}" in
-   *-*-mingw*)
- 	# OS support for atomic primitives.
-         case ${target_thread_file} in
--          win32)
-+          win32 | mcf)
-             config_path="${config_path} mingw"
-             ;;
-           posix)
-diff --git a/libgcc/config.host b/libgcc/config.host
-index 2b139b8befc..fb18d2a042e 100644
---- a/libgcc/config.host
-+++ b/libgcc/config.host
-@@ -712,6 +712,9 @@ i[34567]86-*-mingw*)
- 	  posix)
- 	    tmake_file="i386/t-mingw-pthread $tmake_file"
- 	    ;;
-+	  mcf)
-+	    tmake_file="i386/t-mingw-mcfgthread $tmake_file"
-+	    ;;
- 	esac
- 	# This has to match the logic for DWARF2_UNWIND_INFO in gcc/config/i386/cygming.h
- 	if test x$ac_cv_sjlj_exceptions = xyes; then
-@@ -736,6 +739,9 @@ x86_64-*-mingw*)
- 	  posix)
- 	    tmake_file="i386/t-mingw-pthread $tmake_file"
- 	    ;;
-+	  mcf)
-+	    tmake_file="i386/t-mingw-mcfgthread $tmake_file"
-+	    ;;
- 	esac
- 	# This has to match the logic for DWARF2_UNWIND_INFO in gcc/config/i386/cygming.h
- 	if test x$ac_cv_sjlj_exceptions = xyes; then
-diff --git a/libgcc/config/i386/gthr-mcf.h b/libgcc/config/i386/gthr-mcf.h
-new file mode 100644
-index 00000000000..5ea2908361f
---- /dev/null
-+++ b/libgcc/config/i386/gthr-mcf.h
-@@ -0,0 +1 @@
-+#include <mcfgthread/gthread.h>
-diff --git a/libgcc/config/i386/t-mingw-mcfgthread b/libgcc/config/i386/t-mingw-mcfgthread
-new file mode 100644
-index 00000000000..4b9b10e32d6
---- /dev/null
-+++ b/libgcc/config/i386/t-mingw-mcfgthread
-@@ -0,0 +1,2 @@
-+SHLIB_PTHREAD_CFLAG =
-+SHLIB_PTHREAD_LDFLAG = -lmcfgthread
-diff --git a/libgcc/configure b/libgcc/configure
-index e7d6c75a6f7..664d0f852c4 100644
---- a/libgcc/configure
-+++ b/libgcc/configure
-@@ -5077,6 +5077,7 @@ case $target_thread_file in
-     tpf)	thread_header=config/s390/gthr-tpf.h ;;
-     vxworks)	thread_header=config/gthr-vxworks.h ;;
-     win32)	thread_header=config/i386/gthr-win32.h ;;
-+    mcf)	thread_header=config/i386/gthr-mcf.h ;;
- esac
- 
- 
-diff --git a/libstdc++-v3/configure b/libstdc++-v3/configure
-index b5ae4213f94..c484d3aee5f 100755
---- a/libstdc++-v3/configure
-+++ b/libstdc++-v3/configure
-@@ -15177,6 +15177,7 @@ case $target_thread_file in
-     tpf)	thread_header=config/s390/gthr-tpf.h ;;
-     vxworks)	thread_header=config/gthr-vxworks.h ;;
-     win32)	thread_header=config/i386/gthr-win32.h ;;
-+    mcf)	thread_header=config/i386/gthr-mcf.h ;;
- esac
- 
- 
-diff --git a/libstdc++-v3/libsupc++/atexit_thread.cc b/libstdc++-v3/libsupc++/atexit_thread.cc
-index e6520c1094f..3d6907796dd 100644
---- a/libstdc++-v3/libsupc++/atexit_thread.cc
-+++ b/libstdc++-v3/libsupc++/atexit_thread.cc
-@@ -25,6 +25,22 @@
- #include <cstdlib>
- #include <new>
- #include "bits/gthr.h"
-+
-+#ifdef __USING_MCFGTHREAD__
-+
-+#include <mcfgthread/gthread.h>
-+
-+extern "C" int
-+__cxxabiv1::__cxa_thread_atexit (void (*dtor)(void *),
-+				 void *obj, void *dso_handle)
-+  _GLIBCXX_NOTHROW
-+{
-+  return ::_MCFCRT_AtThreadExit((void (*)(_MCFCRT_STD intptr_t))dtor, (_MCFCRT_STD intptr_t)obj) ? 0 : -1;
-+  (void)dso_handle;
-+}
-+
-+#else // __USING_MCFGTHREAD__
-+
- #ifdef _GLIBCXX_THREAD_ATEXIT_WIN32
- #define WIN32_LEAN_AND_MEAN
- #include <windows.h>
-@@ -163,3 +179,5 @@ __cxxabiv1::__cxa_thread_atexit (void (*dtor)(void *), void *obj, void */*dso_ha
- }
- 
- #endif /* _GLIBCXX_HAVE___CXA_THREAD_ATEXIT_IMPL */
-+
-+#endif // __USING_MCFGTHREAD__
-diff --git a/libstdc++-v3/libsupc++/guard.cc b/libstdc++-v3/libsupc++/guard.cc
-index 9b617998ffe..a441fdbb616 100644
---- a/libstdc++-v3/libsupc++/guard.cc
-+++ b/libstdc++-v3/libsupc++/guard.cc
-@@ -28,6 +28,27 @@
- #include <cxxabi.h>
- #include <exception>
- #include <new>
-+
-+#ifdef __USING_MCFGTHREAD__
-+
-+#include <mcfgthread/gthread.h>
-+
-+namespace __cxxabiv1 {
-+
-+extern "C" int __cxa_guard_acquire(__guard *g){
-+	return ::_MCFCRT_WaitForOnceFlagForever((::_MCFCRT_OnceFlag *)g) == ::_MCFCRT_kOnceResultInitial;
-+}
-+extern "C" void __cxa_guard_abort(__guard *g) throw() {
-+	::_MCFCRT_SignalOnceFlagAsAborted((::_MCFCRT_OnceFlag *)g);
-+}
-+extern "C" void __cxa_guard_release(__guard *g) throw() {
-+	::_MCFCRT_SignalOnceFlagAsFinished((::_MCFCRT_OnceFlag *)g);
-+}
-+
-+}
-+
-+#else // __USING_MCFGTHREAD__
-+
- #include <ext/atomicity.h>
- #include <ext/concurrence.h>
- #if defined(__GTHREADS) && defined(__GTHREAD_HAS_COND) \
-@@ -424,3 +445,5 @@ namespace __cxxabiv1
- #endif
-   }
- }
-+
-+#endif
--- 
-2.12.1
-
diff --git a/pkgs/development/compilers/gcc/patches/6/AvailabilityInternal.h-fixincludes.patch b/pkgs/development/compilers/gcc/patches/6/AvailabilityInternal.h-fixincludes.patch
deleted file mode 100644
index a29bb5eba98c..000000000000
--- a/pkgs/development/compilers/gcc/patches/6/AvailabilityInternal.h-fixincludes.patch
+++ /dev/null
@@ -1,105 +0,0 @@
-diff --git a/fixincludes/fixincl.x b/fixincludes/fixincl.x
-index 662dc97762c..5140a04f9dd 100644
---- a/fixincludes/fixincl.x
-+++ b/fixincludes/fixincl.x
-@@ -3053,6 +3053,43 @@ static const char* apzDarwin_Stdint_7Patch[] = {
- #endif",
-     (char*)NULL };
- 
-+/* * * * * * * * * * * * * * * * * * * * * * * * * *
-+ *
-+ *  Description of Darwin_Nix_Sdk_Availabilityinternal fix
-+ */
-+tSCC zDarwin_Nix_Sdk_AvailabilityinternalName[] =
-+     "darwin_nix_sdk_availabilityinternal";
-+
-+/*
-+ *  File name selection pattern
-+ */
-+tSCC zDarwin_Nix_Sdk_AvailabilityinternalList[] =
-+  "AvailabilityInternal.h\0";
-+/*
-+ *  Machine/OS name selection pattern
-+ */
-+tSCC* apzDarwin_Nix_Sdk_AvailabilityinternalMachs[] = {
-+        "*-*-darwin*",
-+        (const char*)NULL };
-+
-+/*
-+ *  content selection pattern - do fix if pattern found
-+ */
-+tSCC zDarwin_Nix_Sdk_AvailabilityinternalSelect0[] =
-+       "(.*)__has_builtin\\(__is_target_os\\)(.*)";
-+
-+#define    DARWIN_NIX_SDK_AVAILABILITYINTERNAL_TEST_CT  1
-+static tTestDesc aDarwin_Nix_Sdk_AvailabilityinternalTests[] = {
-+  { TT_EGREP,    zDarwin_Nix_Sdk_AvailabilityinternalSelect0, (regex_t*)NULL }, };
-+
-+/*
-+ *  Fix Command Arguments for Darwin_Nix_Sdk_Availabilityinternal
-+ */
-+static const char* apzDarwin_Nix_Sdk_AvailabilityinternalPatch[] = {
-+    "format",
-+    "%10%2",
-+    (char*)NULL };
-+
- /* * * * * * * * * * * * * * * * * * * * * * * * * *
-  *
-  *  Description of Dec_Intern_Asm fix
-@@ -9855,9 +9892,9 @@ static const char* apzX11_SprintfPatch[] = {
-  *
-  *  List of all fixes
-  */
--#define REGEX_COUNT          277
-+#define REGEX_COUNT          278
- #define MACH_LIST_SIZE_LIMIT 187
--#define FIX_COUNT            241
-+#define FIX_COUNT            242
- 
- /*
-  *  Enumerate the fixes
-@@ -9933,6 +9970,7 @@ typedef enum {
-     DARWIN_STDINT_5_FIXIDX,
-     DARWIN_STDINT_6_FIXIDX,
-     DARWIN_STDINT_7_FIXIDX,
-+    DARWIN_NIX_SDK_AVAILABILITYINTERNAL_FIXIDX,
-     DEC_INTERN_ASM_FIXIDX,
-     DJGPP_WCHAR_H_FIXIDX,
-     ECD_CURSOR_FIXIDX,
-@@ -10457,6 +10495,11 @@ tFixDesc fixDescList[ FIX_COUNT ] = {
-      DARWIN_STDINT_7_TEST_CT, FD_MACH_ONLY | FD_SUBROUTINE,
-      aDarwin_Stdint_7Tests,   apzDarwin_Stdint_7Patch, 0 },
- 
-+  {  zDarwin_Nix_Sdk_AvailabilityinternalName,    zDarwin_Nix_Sdk_AvailabilityinternalList,
-+     apzDarwin_Nix_Sdk_AvailabilityinternalMachs,
-+     DARWIN_NIX_SDK_AVAILABILITYINTERNAL_TEST_CT, FD_MACH_ONLY | FD_SUBROUTINE,
-+     aDarwin_Nix_Sdk_AvailabilityinternalTests,   apzDarwin_Nix_Sdk_AvailabilityinternalPatch, 0 },
-+
-   {  zDec_Intern_AsmName,    zDec_Intern_AsmList,
-      apzDec_Intern_AsmMachs,
-      DEC_INTERN_ASM_TEST_CT, FD_MACH_ONLY,
-diff --git a/fixincludes/inclhack.def b/fixincludes/inclhack.def
-index 98fb5b61649..8aad418dff8 100644
---- a/fixincludes/inclhack.def
-+++ b/fixincludes/inclhack.def
-@@ -1591,6 +1591,20 @@ fix = {
- 		"#define UINTMAX_C(v) (v ## ULL)";
- };
- 
-+/*
-+ * Newer versions of AvailabilityInternal.h use `__has_builtin`,
-+ * which is not implemented in or compatible with GCC.
-+ */
-+fix = {
-+    hackname  = darwin_nix_sdk_availabilityinternal;
-+    mach      = "*-*-darwin*";
-+    files     = AvailabilityInternal.h;
-+    c_fix     = format;
-+    c_fix_arg = "%10%2";
-+    select    = "(.*)__has_builtin\\(__is_target_os\\)(.*)";
-+    test_text = "__has_builtin(__is_target_os)";
-+};
-+
- /*
-  *  Fix <c_asm.h> on Digital UNIX V4.0:
-  *  It contains a prototype for a DEC C internal asm() function,
diff --git a/pkgs/development/compilers/gcc/patches/6/gnat-glibc234.patch b/pkgs/development/compilers/gcc/patches/6/gnat-glibc234.patch
deleted file mode 100644
index 2d29cd7fa77f..000000000000
--- a/pkgs/development/compilers/gcc/patches/6/gnat-glibc234.patch
+++ /dev/null
@@ -1,30 +0,0 @@
-Fix build with glibc 2.34.  Adapted from:
-https://github.com/gcc-mirror/gcc/commit/331763de7d4850702a0f67298f36017c73cdb103
---- a/gcc/ada/init.c
-+++ b/gcc/ada/init.c
-@@ -579,12 +579,8 @@
- 
- #ifndef __ia64__
- #define HAVE_GNAT_ALTERNATE_STACK 1
--/* This must be in keeping with System.OS_Interface.Alternate_Stack_Size.
--   It must be larger than MINSIGSTKSZ and hopefully near 2 * SIGSTKSZ.  */
--# if 16 * 1024 < MINSIGSTKSZ
--#  error "__gnat_alternate_stack too small"
--# endif
--char __gnat_alternate_stack[16 * 1024];
-+/* This must be in keeping with System.OS_Interface.Alternate_Stack_Size.  */
-+char __gnat_alternate_stack[32 * 1024];
- #endif
- 
- #ifdef __XENO__
---- a/gcc/ada/s-osinte-linux.ads
-+++ b/gcc/ada/s-osinte-linux.ads
-@@ -328,7 +328,7 @@
-       oss : access stack_t) return int;
-    pragma Import (C, sigaltstack, "sigaltstack");
- 
--   Alternate_Stack_Size : constant := 16 * 1024;
-+   Alternate_Stack_Size : constant := 32 * 1024;
-    --  This must be in keeping with init.c:__gnat_alternate_stack
- 
-    Alternate_Stack : aliased char_array (1 .. Alternate_Stack_Size);
diff --git a/pkgs/development/compilers/gcc/patches/6/gogcc-workaround-glibc-2.36.patch b/pkgs/development/compilers/gcc/patches/6/gogcc-workaround-glibc-2.36.patch
deleted file mode 100644
index bc11f990e5e9..000000000000
--- a/pkgs/development/compilers/gcc/patches/6/gogcc-workaround-glibc-2.36.patch
+++ /dev/null
@@ -1,14 +0,0 @@
-diff --git a/libgo/mksysinfo.sh b/libgo/mksysinfo.sh
-index dd456e907..24e607c7b 100755
---- a/libgo/mksysinfo.sh
-+++ b/libgo/mksysinfo.sh
-@@ -148,9 +148,6 @@ cat > sysinfo.c <<EOF
- #if defined(HAVE_LINUX_ETHER_H)
- #include <linux/ether.h>
- #endif
--#if defined(HAVE_LINUX_FS_H)
--#include <linux/fs.h>
--#endif
- #if defined(HAVE_LINUX_REBOOT_H)
- #include <linux/reboot.h>
- #endif
diff --git a/pkgs/development/compilers/gcc/patches/6/libstdc++-disable-flat_namespace.patch b/pkgs/development/compilers/gcc/patches/6/libstdc++-disable-flat_namespace.patch
deleted file mode 100644
index 571644410def..000000000000
--- a/pkgs/development/compilers/gcc/patches/6/libstdc++-disable-flat_namespace.patch
+++ /dev/null
@@ -1,26 +0,0 @@
-Backported from GCC 7.
-
-diff --git a/libstdc++-v3/configure.host b/libstdc++-v3/configure.host
-index 304a7f5aff6..d1a189d93d0 100644
---- a/libstdc++-v3/configure.host
-+++ b/libstdc++-v3/configure.host
-@@ -234,7 +234,7 @@ case "${host_os}" in
-     os_include_dir="os/newlib"
-     OPT_LDFLAGS="${OPT_LDFLAGS} \$(lt_host_flags)"
-     ;;
--  darwin | darwin[1-7] | darwin[1-7].*)
-+  darwin[1-7] | darwin[1-7].*)
-     # On Darwin, performance is improved if libstdc++ is single-module.
-     # Up to at least 10.3.7, -flat_namespace is required for proper
-     # treatment of coalesced symbols.
-@@ -252,6 +252,10 @@ case "${host_os}" in
-     esac
-     os_include_dir="os/bsd/darwin"
-     ;;
-+  darwin*)
-+    # Post Darwin8, defaults should be sufficient.
-+    os_include_dir="os/bsd/darwin"
-+    ;;
-   *djgpp*)      # leading * picks up "msdosdjgpp"
-     os_include_dir="os/djgpp"
-     error_constants_dir="os/djgpp"
diff --git a/pkgs/development/compilers/gcc/versions.nix b/pkgs/development/compilers/gcc/versions.nix
index 7aa8b558f358..889d6c57d249 100644
--- a/pkgs/development/compilers/gcc/versions.nix
+++ b/pkgs/development/compilers/gcc/versions.nix
@@ -8,7 +8,6 @@ let
     "9"  =  "9.5.0";
     "8"  =  "8.5.0";
     "7"  =  "7.5.0";
-    "6"  =  "6.5.0";
   };
 
   fromMajorMinor = majorMinorVersion:
@@ -24,7 +23,6 @@ let
     "9.5.0"  = "13ygjmd938m0wmy946pxdhz9i1wq7z4w10l6pvidak0xxxj9yxi7";
     "8.5.0"  = "0l7d4m9jx124xsk6xardchgy2k5j5l2b15q322k31f0va4d8826k";
     "7.5.0"  = "0qg6kqc5l72hpnj4vr6l0p69qav0rh4anlkk3y55540zy3klc6dq";
-    "6.5.0"  = "0i89fksfp6wr1xg9l8296aslcymv2idn60ip31wr9s4pwin7kwby";
   }."${version}";
 
 in {
