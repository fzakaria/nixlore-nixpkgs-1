From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/35] darwin.diskdev_cmds: remove code for macOS < 11
Date: Tue, 29 Oct 2024 15:25:56 +0000
Message-ID: <352129.patch.7dca57603c6a@nixpkgs.nixlore.dev>
In-Reply-To: <352129@nixpkgs.nixlore.dev>
References: <352129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352129/commits/7dca57603c6ab0d706c38a5392a5306825b1c84b
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../diskdev_cmds/meson.build.in                      |  1 -
 .../apple-source-releases/diskdev_cmds/package.nix   | 12 ++----------
 2 files changed, 2 insertions(+), 11 deletions(-)

diff --git a/pkgs/os-specific/darwin/apple-source-releases/diskdev_cmds/meson.build.in b/pkgs/os-specific/darwin/apple-source-releases/diskdev_cmds/meson.build.in
index 719f602ec60d..00270488507a 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/diskdev_cmds/meson.build.in
+++ b/pkgs/os-specific/darwin/apple-source-releases/diskdev_cmds/meson.build.in
@@ -110,7 +110,6 @@ executable(
         '-DMNT_STRICTATIME=0x80000000',
         # https://github.com/apple-oss-distributions/xnu/blob/94d3b452840153a99b38a3a9659680b2a006908e/bsd/sys/attr.h#L300
         '-DVOL_CAP_FMT_SEALED=0x02000000',
-        '-D_DARWIN_USE_64_BIT_INODE=1', # Needed with older SDKs to ensure 64-bit `struct statfs`.
     ],
     dependencies : [ apfs, libdisk ],
     include_directories : [ 'edt_fstab', 'fsck.tproj', 'mount_flags_dir' ],
diff --git a/pkgs/os-specific/darwin/apple-source-releases/diskdev_cmds/package.nix b/pkgs/os-specific/darwin/apple-source-releases/diskdev_cmds/package.nix
index 9487eb189c85..edc71e50e868 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/diskdev_cmds/package.nix
+++ b/pkgs/os-specific/darwin/apple-source-releases/diskdev_cmds/package.nix
@@ -1,7 +1,6 @@
 {
   lib,
   apple-sdk,
-  apple-sdk_11,
   libutil,
   mkAppleDerivation,
   removefile,
@@ -9,8 +8,8 @@
 }:
 
 let
-  Libc = apple-sdk_11.sourceRelease "Libc";
-  xnu = apple-sdk_11.sourceRelease "xnu";
+  Libc = apple-sdk.sourceRelease "Libc";
+  xnu = apple-sdk.sourceRelease "xnu";
 
   privateHeaders = stdenvNoCC.mkDerivation {
     name = "diskdev_cmds-deps-private-headers";
@@ -55,13 +54,6 @@ mkAppleDerivation {
     ''
       substituteInPlace mount.tproj/mount.c \
         --replace-fail 'sysctlbyname ("vfs.generic.apfs.rosp", &is_rosp, &rospsize, NULL, NULL);' 'sysctlbyname ("vfs.generic.apfs.rosp", &is_rosp, &rospsize, NULL, 0);'
-    ''
-    # The first reserved uint32 is used for the extended flags on 11.0 and newer, and
-    # only use sysexit_np when the version is 10.14 or newer.
-    + lib.optionalString (lib.versionOlder (lib.getVersion apple-sdk) "11.0") ''
-      substituteInPlace mount.tproj/mount.c \
-        --replace-fail 'sfp->f_flags_ext' 'sfp->f_reserved[0]' \
-        --replace-fail 'sysexit == -1' '__builtin_available(macOS 10.14, *) && sysexit == -1'
     '';
 
   env.NIX_CFLAGS_COMPILE = "-I${privateHeaders}/include";
