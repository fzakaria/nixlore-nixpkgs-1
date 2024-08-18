From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Revert "erofs-utils: nixfmt"
Date: Sun, 18 Aug 2024 13:17:31 +0000
Message-ID: <335604.patch.d45aacd26b0c@nixpkgs.nixlore.dev>
In-Reply-To: <335604@nixpkgs.nixlore.dev>
References: <335604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335604/commits/d45aacd26b0cd8f2f6a06c9456f8b7175b45602d
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 4e1098967342a910900fa841f3a6ebc25c6ced7b.
---
 .../tools/filesystems/erofs-utils/default.nix | 51 +++++--------------
 1 file changed, 13 insertions(+), 38 deletions(-)

diff --git a/pkgs/tools/filesystems/erofs-utils/default.nix b/pkgs/tools/filesystems/erofs-utils/default.nix
index 3946523ccb10..9c9aa2d993f2 100644
--- a/pkgs/tools/filesystems/erofs-utils/default.nix
+++ b/pkgs/tools/filesystems/erofs-utils/default.nix
@@ -1,50 +1,29 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  autoreconfHook,
-  pkg-config,
-  fuse,
-  util-linux,
-  lz4,
-  xz,
-  zlib,
-  libselinux,
-  fuseSupport ? stdenv.isLinux,
-  selinuxSupport ? false,
-  lzmaSupport ? false,
+{ lib, stdenv, fetchurl, autoreconfHook, pkg-config, fuse, util-linux, lz4, xz, zlib, libselinux
+, fuseSupport ? stdenv.isLinux
+, selinuxSupport ? false
+, lzmaSupport ? false
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "erofs-utils";
   version = "1.8.1";
-  outputs = [
-    "out"
-    "man"
-  ];
+  outputs = [ "out" "man" ];
 
   src = fetchurl {
-    url = "https://git.kernel.org/pub/scm/linux/kernel/git/xiang/erofs-utils.git/snapshot/erofs-utils-${finalAttrs.version}.tar.gz";
+    url =
+      "https://git.kernel.org/pub/scm/linux/kernel/git/xiang/erofs-utils.git/snapshot/erofs-utils-${finalAttrs.version}.tar.gz";
     hash = "sha256-Xb97SS92gkYrl6dxIdQ8p2Cc2Q5l+MlpMa78ggpvDaM=";
   };
 
-  nativeBuildInputs = [
-    autoreconfHook
-    pkg-config
-  ];
-  buildInputs =
-    [
-      util-linux
-      lz4
-      zlib
-    ]
+  nativeBuildInputs = [ autoreconfHook pkg-config ];
+  buildInputs = [ util-linux lz4 zlib ]
     ++ lib.optionals fuseSupport [ fuse ]
     ++ lib.optionals selinuxSupport [ libselinux ]
     ++ lib.optionals lzmaSupport [ xz ];
 
-  configureFlags =
-    [ "MAX_BLOCK_SIZE=4096" ]
-    ++ lib.optional fuseSupport "--enable-fuse"
+  configureFlags = [
+    "MAX_BLOCK_SIZE=4096"
+  ] ++ lib.optional fuseSupport "--enable-fuse"
     ++ lib.optional selinuxSupport "--with-selinux"
     ++ lib.optional lzmaSupport "--enable-lzma";
 
@@ -53,11 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Userspace utilities for linux-erofs file system";
     changelog = "https://git.kernel.org/pub/scm/linux/kernel/git/xiang/erofs-utils.git/tree/ChangeLog?h=v${version}";
     license = with licenses; [ gpl2Plus ];
-    maintainers = with maintainers; [
-      ehmry
-      nikstur
-      jmbaur
-    ];
+    maintainers = with maintainers; [ ehmry nikstur jmbaur ];
     platforms = platforms.unix;
   };
 })
