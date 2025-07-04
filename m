From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 074/100] e2fsprog: Remove override on libarchive
Date: Fri, 04 Jul 2025 14:10:14 +0000
Message-ID: <422427.patch.5f3773d4eae3@nixpkgs.nixlore.dev>
In-Reply-To: <422427@nixpkgs.nixlore.dev>
References: <422427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422427/commits/5f3773d4eae31f7bfe3cc5873ca03fd408b113f2
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/e2/e2fsprogs/package.nix | 30 +++++++++------------------
 1 file changed, 10 insertions(+), 20 deletions(-)

diff --git a/pkgs/by-name/e2/e2fsprogs/package.nix b/pkgs/by-name/e2/e2fsprogs/package.nix
index 6f59d697a64f..b50d99f801e3 100644
--- a/pkgs/by-name/e2/e2fsprogs/package.nix
+++ b/pkgs/by-name/e2/e2fsprogs/package.nix
@@ -13,17 +13,9 @@
   shared ? !stdenv.hostPlatform.isStatic,
   e2fsprogs,
   runCommand,
-  withLibarchive ? true,
   libarchive,
 }:
 
-let
-  # Break the cyclic dependency with libarchive; will disable ext2 things during config.
-  # Remove when https://github.com/NixOS/nixpkgs/pull/420658 is merged.
-  libarchive' = libarchive.override {
-    e2fsprogs = null;
-  };
-in
 stdenv.mkDerivation rec {
   pname = "e2fsprogs";
   version = "1.47.2";
@@ -34,7 +26,7 @@ stdenv.mkDerivation rec {
   };
 
   # 2025-05-31: Fix libarchive, from https://github.com/tytso/e2fsprogs/pull/230
-  patches = lib.optionals withLibarchive [
+  patches = [
     (fetchpatch {
       name = "0001-create_inode_libarchive.c-define-libarchive-dylib-for-darwin.patch";
       url = "https://github.com/tytso/e2fsprogs/commit/e86c65bc7ee276cd9ca920d96e18ed0cddab3412.patch";
@@ -61,16 +53,17 @@ stdenv.mkDerivation rec {
     pkg-config
     texinfo
   ];
-  buildInputs =
-    [
-      libuuid
-      gettext
-    ]
-    ++ lib.optionals withFuse [ fuse3 ]
-    ++ lib.optionals withLibarchive [ libarchive' ];
+  buildInputs = [
+    libuuid
+    gettext
+    libarchive
+  ] ++ lib.optionals withFuse [ fuse3 ];
 
   configureFlags =
-    lib.optionals stdenv.hostPlatform.isLinux [
+    [
+      "--with-libarchive=direct"
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
       # It seems that the e2fsprogs is one of the few packages that cannot be
       # build with shared and static libs.
       (if shared then "--enable-elf-shlibs" else "--disable-elf-shlibs")
@@ -86,9 +79,6 @@ stdenv.mkDerivation rec {
     ++ lib.optionals (!stdenv.hostPlatform.isLinux) [
       "--enable-libuuid"
       "--disable-e2initrd-helper"
-    ]
-    ++ lib.optionals withLibarchive [
-      "--with-libarchive=direct"
     ];
 
   nativeCheckInputs = [ buildPackages.perl ];
