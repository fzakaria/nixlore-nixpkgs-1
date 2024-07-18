From: "Ihor Stuzhuk" <fujitsuigor@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] e2fsprogs: build fuse2fs on darwin
Date: Thu, 18 Jul 2024 12:57:48 +0000
Message-ID: <328172.patch.0dfc820f4a91@nixpkgs.nixlore.dev>
In-Reply-To: <328172@nixpkgs.nixlore.dev>
References: <328172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328172/commits/0dfc820f4a915a979ccb4ba420a8fcad48345170
X-GitHub-Login: KoHcoJlb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/filesystems/e2fsprogs/default.nix  |  8 ++++----
 .../tools/filesystems/e2fsprogs/macfuse.patch | 20 +++++++++++++++++++
 2 files changed, 24 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/tools/filesystems/e2fsprogs/macfuse.patch

diff --git a/pkgs/tools/filesystems/e2fsprogs/default.nix b/pkgs/tools/filesystems/e2fsprogs/default.nix
index 1ed100a3fe6b..9ac3808dc4a5 100644
--- a/pkgs/tools/filesystems/e2fsprogs/default.nix
+++ b/pkgs/tools/filesystems/e2fsprogs/default.nix
@@ -1,5 +1,5 @@
 { lib, stdenv, buildPackages, fetchurl, fetchpatch, pkg-config, libuuid, gettext, texinfo
-, withFuse ? stdenv.isLinux, fuse3
+, withFuse ? stdenv.isLinux || stdenv.isDarwin, fuse3, macfuse-stubs
 , shared ? !stdenv.hostPlatform.isStatic
 , e2fsprogs, runCommand
 }:
@@ -20,7 +20,7 @@ stdenv.mkDerivation rec {
   depsBuildBuild = [ buildPackages.stdenv.cc ];
   nativeBuildInputs = [ pkg-config texinfo ];
   buildInputs = [ libuuid gettext ]
-    ++ lib.optionals withFuse [ fuse3 ];
+    ++ lib.optional withFuse (if stdenv.isDarwin then macfuse-stubs else fuse3);
 
   patches = [
     # Avoid trouble with older systems like NixOS 23.05.
@@ -40,7 +40,7 @@ stdenv.mkDerivation rec {
       url = "https://lore.kernel.org/linux-ext4/20240527091542.4121237-2-hi@alyssa.is/raw";
       hash = "sha256-pMoqm2eo5zYaTdU+Ppa4+posCVFb2A9S4uo5oApaaqc=";
     })
-  ];
+  ] ++ lib.optional stdenv.isDarwin ./macfuse.patch;
 
   configureFlags =
     if stdenv.isLinux then [
@@ -57,7 +57,7 @@ stdenv.mkDerivation rec {
       "--disable-uuidd"
     ] else [
       "--enable-libuuid --disable-e2initrd-helper"
-    ];
+    ] ++ lib.optional stdenv.isDarwin "CFLAGS=-D_FILE_OFFSET_BITS=64";
 
   nativeCheckInputs = [ buildPackages.perl ];
   doCheck = true;
diff --git a/pkgs/tools/filesystems/e2fsprogs/macfuse.patch b/pkgs/tools/filesystems/e2fsprogs/macfuse.patch
new file mode 100644
index 000000000000..2445958edd79
--- /dev/null
+++ b/pkgs/tools/filesystems/e2fsprogs/macfuse.patch
@@ -0,0 +1,20 @@
+--- a/misc/fuse2fs.c
++++ b/misc/fuse2fs.c
+@@ -2441,7 +2441,7 @@
+ #undef XATTR_TRANSLATOR
+
+ static int op_getxattr(const char *path, const char *key, char *value,
+-		       size_t len)
++		       size_t len, uint32_t position EXT2FS_ATTR((unused)))
+ {
+ 	struct fuse_context *ctxt = fuse_get_context();
+ 	struct fuse2fs *ff = (struct fuse2fs *)ctxt->private_data;
+@@ -2623,7 +2623,7 @@
+
+ static int op_setxattr(const char *path EXT2FS_ATTR((unused)),
+ 		       const char *key, const char *value,
+-		       size_t len, int flags EXT2FS_ATTR((unused)))
++		       size_t len, int flags EXT2FS_ATTR((unused)), uint32_t position EXT2FS_ATTR((unused)))
+ {
+ 	struct fuse_context *ctxt = fuse_get_context();
+ 	struct fuse2fs *ff = (struct fuse2fs *)ctxt->private_data;
