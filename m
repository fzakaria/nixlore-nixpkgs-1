From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/35] darwin.file_cmds: remove code for macOS < 11
Date: Tue, 29 Oct 2024 15:25:57 +0000
Message-ID: <352129.patch.ab0a6abbf9b6@nixpkgs.nixlore.dev>
In-Reply-To: <352129@nixpkgs.nixlore.dev>
References: <352129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352129/commits/ab0a6abbf9b66573f1c58104272662b7a4a448e0
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../file_cmds/meson.build.in                  |  66 +---------
 .../file_cmds/package.nix                     |  42 ++-----
 ...tions-of-missing-APIs-for-older-SDKs.patch | 113 ------------------
 3 files changed, 13 insertions(+), 208 deletions(-)
 delete mode 100644 pkgs/os-specific/darwin/apple-source-releases/file_cmds/patches/0003-Add-implementations-of-missing-APIs-for-older-SDKs.patch

diff --git a/pkgs/os-specific/darwin/apple-source-releases/file_cmds/meson.build.in b/pkgs/os-specific/darwin/apple-source-releases/file_cmds/meson.build.in
index 170f9ac24243..7fc7ed7d901f 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/file_cmds/meson.build.in
+++ b/pkgs/os-specific/darwin/apple-source-releases/file_cmds/meson.build.in
@@ -13,7 +13,6 @@ cc = meson.get_compiler('c')
 
 core_foundation = dependency('appleframeworks', modules : 'CoreFoundation')
 
-libbsd = dependency('libbsd-overlay', required : false)
 bzip2 = dependency('bzip2')
 xz = dependency('liblzma')
 libxo = dependency('libxo')
@@ -24,34 +23,6 @@ removefile = cc.find_library('removefile')
 libutil = cc.find_library('util')
 
 
-# Compatibility tests
-utimensat_test = '''
-#include <stdlib.h>
-#include <fcntl.h>
-#include <sys/stat.h>
-int main(int argc, char* argv[]) {
-    return utimensat(AT_FDCWD, NULL, NULL, 0);
-}
-'''
-
-rpmatch_test = '''
-#include <stdlib.h>
-int main(int argc, char* argv[]) {
-    return rpmatch("NO");
-}
-'''
-
-has_utimensat = cc.compiles(utimensat_test, name : 'supports utimensat')
-utimensat_c_args = has_utimensat ? [ ] : [ '-include', 'time_compat.h', '-I' + meson.source_root() + '/compat' ]
-utimensat_sources = has_utimensat ? [ ] : [ 'compat/time_compat.c' ]
-
-has_rpmatch = cc.compiles(rpmatch_test, name : 'supports rpmatch')
-rpmatch_c_args = has_rpmatch ? [ ] : [ '-include', 'rpmatch_compat.h', '-I' + meson.source_root() + '/compat' ]
-rpmatch_sources = has_rpmatch ? [ ] : [ 'compat/rpmatch_compat.c' ]
-
-compat_link_args = not (has_utimensat and has_rpmatch) ? [ '-Wl,-undefined,dynamic_lookup' ] : [ ]
-
-
 # Binaries
 executable(
     'chflags',
@@ -107,14 +78,10 @@ install_man('cksum/sum.1')
 
 executable(
     'compress',
-    c_args : [ utimensat_c_args, rpmatch_c_args ],
     install : true,
-    link_args : compat_link_args,
     sources: [
         'compress/compress.c',
         'compress/zopen.c',
-        utimensat_sources,
-        rpmatch_sources,
     ]
 )
 install_man('compress/compress.1')
@@ -130,18 +97,11 @@ install_man('compress/zopen.3')
 
 executable(
     'cp',
-    c_args : [
-        utimensat_c_args,
-        rpmatch_c_args,
-    ],
     dependencies : [ copyfile ],
     install : true,
-    link_args : compat_link_args,
     sources: [
         'cp/cp.c',
         'cp/utils.c',
-        utimensat_sources,
-        rpmatch_sources,
     ]
 )
 install_man('cp/cp.1')
@@ -213,13 +173,10 @@ install_symlink(
 
 executable(
     'install-bin', # Meson reserves the name “install”, so use a different name and rename in install phase.
-    c_args : utimensat_c_args,
     dependencies : [ copyfile ],
     install : true,
-    link_args : compat_link_args,
     sources: [
         'install/xinstall.c',
-        utimensat_sources,
     ],
 )
 install_man('install/install.1')
@@ -260,7 +217,7 @@ executable(
         # https://github.com/apple-oss-distributions/xnu/blob/94d3b452840153a99b38a3a9659680b2a006908e/bsd/sys/stat.h#L520
         '-DSF_DATALESS=0x40000000',
     ],
-    dependencies : [ libbsd, libutil ],
+    dependencies : [ libutil ],
     install : true,
     sources: [
         'ls/cmp.c',
@@ -297,17 +254,6 @@ install_man('mknod/mknod.8')
 
 executable(
     'mtree',
-    # Define these flags for the 10.12 SDK assuming that users on older systems can’t encounter dataless files.
-    c_args : [
-        # https://github.com/apple-oss-distributions/xnu/blob/94d3b452840153a99b38a3a9659680b2a006908e/bsd/sys/stat.h#L520
-        '-DSF_DATALESS=0x40000000',
-        # https://github.com/apple-oss-distributions/xnu/blob/94d3b452840153a99b38a3a9659680b2a006908e/bsd/sys/resource.h#L598
-        '-DIOPOL_TYPE_VFS_MATERIALIZE_DATALESS_FILES=3',
-        # https://github.com/apple-oss-distributions/xnu/blob/94d3b452840153a99b38a3a9659680b2a006908e/bsd/sys/resource.h#L640
-        '-DIOPOL_MATERIALIZE_DATALESS_FILES_OFF=1',
-        # https://github.com/apple-oss-distributions/xnu/blob/94d3b452840153a99b38a3a9659680b2a006908e/bsd/sys/attr.h#L562
-        '-DATTR_CMNEXT_LINKID=0x00000010',
-    ],
     dependencies : [ core_foundation, removefile ],
     install : true,
     sources: [
@@ -328,14 +274,10 @@ install_man('mtree/mtree.8')
 
 executable(
     'mv',
-    c_args : [ utimensat_c_args, rpmatch_c_args ],
     dependencies : [ copyfile ],
     install : true,
-    link_args : compat_link_args,
     sources: [
         'mv/mv.c',
-        utimensat_sources,
-        rpmatch_sources,
     ],
 )
 install_man('mv/mv.1')
@@ -375,13 +317,10 @@ install_man('pax/pax.1')
 
 executable(
     'rm',
-    c_args : rpmatch_c_args,
     dependencies : [ removefile ],
     install : true,
-    link_args : compat_link_args,
     sources: [
         'rm/rm.c',
-        rpmatch_sources,
     ],
 )
 install_man('rm/rm.1')
@@ -424,12 +363,9 @@ install_man('stat/readlink.1')
 
 executable(
     'touch',
-    c_args : utimensat_c_args,
     install : true,
-    link_args : compat_link_args,
     sources: [
         'touch/touch.c',
-        utimensat_sources,
     ],
 )
 install_man('touch/touch.1')
diff --git a/pkgs/os-specific/darwin/apple-source-releases/file_cmds/package.nix b/pkgs/os-specific/darwin/apple-source-releases/file_cmds/package.nix
index a4751bf0757a..93b578b1c008 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/file_cmds/package.nix
+++ b/pkgs/os-specific/darwin/apple-source-releases/file_cmds/package.nix
@@ -1,11 +1,9 @@
 {
   lib,
   apple-sdk,
-  apple-sdk_11,
   bzip2,
   copyfile,
   less,
-  libbsd,
   libutil,
   libxo,
   mkAppleDerivation,
@@ -20,12 +18,9 @@
 let
   Libc = apple-sdk.sourceRelease "Libc";
   Libinfo = apple-sdk.sourceRelease "Libinfo";
-
-  # The 10.12 SDK doesn’t have the files needed in the same places or possibly at all.
-  # Just use the 11.0 SDK to make things easier.
-  CommonCrypto = apple-sdk_11.sourceRelease "CommonCrypto";
-  libplatform = apple-sdk_11.sourceRelease "libplatform";
-  xnu = apple-sdk_11.sourceRelease "xnu";
+  CommonCrypto = apple-sdk.sourceRelease "CommonCrypto";
+  libplatform = apple-sdk.sourceRelease "libplatform";
+  xnu = apple-sdk.sourceRelease "xnu";
 
   privateHeaders = stdenvNoCC.mkDerivation {
     name = "file_cmds-deps-private-headers";
@@ -46,9 +41,6 @@ let
       install -D -t "$out/include/System/sys" \
         '${xnu}/bsd/sys/fsctl.h'
 
-      # Needed by older private headers.
-      touch "$out/include/CrashReporterClient.h"
-
       mkdir -p "$out/include/apfs"
       # APFS group is 'J' per https://github.com/apple-oss-distributions/xnu/blob/94d3b452840153a99b38a3a9659680b2a006908e/bsd/vfs/vfs_fsevents.c#L1054
       cat <<EOF > "$out/include/apfs/apfs_fsctl.h"
@@ -64,11 +56,6 @@ let
       #define APFSIOC_XDSTREAM_OBJ_ID _IOWR('J', 53, struct xdstream_obj_id)
       EOF
 
-      # Prevent an error when using the old availability headers from the 10.12 SDK.
-      substituteInPlace "$out/include/CommonCrypto/CommonDigestSPI.h" \
-        --replace-fail 'API_DEPRECATED(CC_DIGEST_DEPRECATION_WARNING, macos(10.4, 10.13), ios(5.0, 11.0))' "" \
-        --replace-fail 'API_DEPRECATED(CC_DIGEST_DEPRECATION_WARNING, macos(10.4, 10.15), ios(5.0, 13.0))' ""
-
       cat <<EOF > "$out/include/sys/types.h"
       #pragma once
       #include <stdint.h>
@@ -108,26 +95,21 @@ mkAppleDerivation {
     ./patches/0001-Add-missing-extern-unix2003_compat-to-ls.patch
     # Add missing conditional to avoid using private APFS APIs that we lack headers for using.
     ./patches/0002-Add-missing-ifdef-for-private-APFS-APIs.patch
-    # Add implementations of missing functions for older SDKs
-    ./patches/0003-Add-implementations-of-missing-APIs-for-older-SDKs.patch
   ];
 
   nativeBuildInputs = [ pkg-config ];
 
   env.NIX_CFLAGS_COMPILE = "-I${privateHeaders}/include";
 
-  buildInputs =
-    [
-      bzip2
-      copyfile
-      libutil
-      libxo
-      removefile
-      xz
-      zlib
-    ]
-    # ls needs strtonum, which requires the 11.0 SDK.
-    ++ lib.optionals (lib.versionOlder (lib.getVersion apple-sdk) "11.0") [ libbsd ];
+  buildInputs = [
+    bzip2
+    copyfile
+    libutil
+    libxo
+    removefile
+    xz
+    zlib
+  ];
 
   postInstall = ''
     HOST_PATH='${lib.getBin shell_cmds}/bin' patchShebangs --host "$out/bin"
diff --git a/pkgs/os-specific/darwin/apple-source-releases/file_cmds/patches/0003-Add-implementations-of-missing-APIs-for-older-SDKs.patch b/pkgs/os-specific/darwin/apple-source-releases/file_cmds/patches/0003-Add-implementations-of-missing-APIs-for-older-SDKs.patch
deleted file mode 100644
index d54ac1fbd295..000000000000
--- a/pkgs/os-specific/darwin/apple-source-releases/file_cmds/patches/0003-Add-implementations-of-missing-APIs-for-older-SDKs.patch
+++ /dev/null
@@ -1,113 +0,0 @@
-From 9d21ed4cb6b56966a7962227a33c0e1986996cb1 Mon Sep 17 00:00:00 2001
-From: Randy Eckenrode <randy@largeandhighquality.com>
-Date: Sun, 8 Sep 2024 09:46:49 -0400
-Subject: [PATCH 3/3] Add implementations of missing APIs for older SDKs
-
----
- compat/rpmatch_compat.c | 10 ++++++++++
- compat/rpmatch_compat.h |  6 ++++++
- compat/time_compat.c    | 38 ++++++++++++++++++++++++++++++++++++++
- compat/time_compat.h    | 16 ++++++++++++++++
- 4 files changed, 70 insertions(+)
- create mode 100644 compat/rpmatch_compat.c
- create mode 100644 compat/rpmatch_compat.h
- create mode 100644 compat/time_compat.c
- create mode 100644 compat/time_compat.h
-
-diff --git a/compat/rpmatch_compat.c b/compat/rpmatch_compat.c
-new file mode 100644
-index 0000000..8eb99c3
---- /dev/null
-+++ b/compat/rpmatch_compat.c
-@@ -0,0 +1,10 @@
-+// SPDX-License-Identifier: APSL-2.0
-+// utimensat written by Randy Eckenrode © 2024
-+
-+#include "rpmatch_compat.h"
-+
-+#include <stdlib.h>
-+
-+int rpmatch(const char *response) {
-+	return response != NULL && (response[0] == 'y' || response[0] == 'Y');
-+}
-diff --git a/compat/rpmatch_compat.h b/compat/rpmatch_compat.h
-new file mode 100644
-index 0000000..a13b64b
---- /dev/null
-+++ b/compat/rpmatch_compat.h
-@@ -0,0 +1,6 @@
-+// SPDX-License-Identifier: APSL-2.0
-+// utimensat written by Randy Eckenrode © 2024
-+
-+#pragma once
-+
-+extern int rpmatch(const char *response);
-diff --git a/compat/time_compat.c b/compat/time_compat.c
-new file mode 100644
-index 0000000..becf778
---- /dev/null
-+++ b/compat/time_compat.c
-@@ -0,0 +1,38 @@
-+// SPDX-License-Identifier: APSL-2.0
-+// utimensat written by Randy Eckenrode © 2024
-+
-+#include "time_compat.h"
-+
-+#define futimens gzip_futimens
-+#include "gzip/futimens.c"
-+#undef futimens
-+
-+#include <sys/fcntl.h>
-+#include <unistd.h>
-+
-+#if __MAC_OS_X_VERSION_MIN_REQUIRED < 101300
-+extern int utimensat(int dirfd, const char* pathname, const struct timespec times[_Nullable 2], int flags);
-+extern int futimens(int fd, const struct timespec times[_Nullable 2]);
-+#endif
-+
-+int compat_utimensat(int dirfd, const char* pathname, const struct timespec times[_Nullable 2], int flags) {
-+	if (__builtin_available(macOS 10.13, *)) {
-+		return utimensat(dirfd, pathname, times, flags);
-+	} else {
-+		int fd = openat(dirfd, pathname, flags);
-+		if (fd == -1) { return -1; }
-+		
-+		int retval = compat_futimens(fd, times);
-+		if (close(fd) == -1) { return -1; }
-+		
-+		return retval;
-+	}
-+}
-+
-+int compat_futimens(int fd, const struct timespec times[_Nullable 2]) {
-+	if (__builtin_available(macOS 10.13, *)) {
-+		return futimens(fd, times);
-+	} else {
-+		return gzip_futimens(fd, times);
-+	}
-+}
-diff --git a/compat/time_compat.h b/compat/time_compat.h
-new file mode 100644
-index 0000000..f07a7ed
---- /dev/null
-+++ b/compat/time_compat.h
-@@ -0,0 +1,16 @@
-+// SPDX-License-Identifier: APSL-2.0
-+// utimensat written by Randy Eckenrode © 2024
-+
-+#pragma once
-+
-+#include <time.h>
-+
-+// https://github.com/apple-oss-distributions/xnu/blob/94d3b452840153a99b38a3a9659680b2a006908e/bsd/sys/stat.h#L578-L579
-+#define UTIME_NOW  -1
-+#define UTIME_OMIT -2
-+
-+#define utimensat compat_utimensat
-+#define futimens compat_futimens
-+
-+extern int compat_utimensat(int dirfd, const char* pathname, const struct timespec times[_Nullable 2], int flags);
-+extern int compat_futimens(int fd, const struct timespec times[_Nullable 2]);
--- 
-2.46.0
-
