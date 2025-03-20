From: "nikstur" <nikstur@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 005/100] erofs-utils: enable parallel building and add deflate support
Date: Thu, 20 Mar 2025 15:24:53 +0000
Message-ID: <391588.patch.9b4df7259439@nixpkgs.nixlore.dev>
In-Reply-To: <391588@nixpkgs.nixlore.dev>
References: <391588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391588/commits/9b4df72594399d96f5c268a7acf1324dd746c3f6
X-GitHub-Login: andrew-field
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also add some other improvements, like adding xxHash and enabling
strictDepst
---
 pkgs/by-name/er/erofs-utils/package.nix | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/er/erofs-utils/package.nix b/pkgs/by-name/er/erofs-utils/package.nix
index 32d0ba0f81fe..b4897125f0b1 100644
--- a/pkgs/by-name/er/erofs-utils/package.nix
+++ b/pkgs/by-name/er/erofs-utils/package.nix
@@ -6,10 +6,12 @@
   pkg-config,
   fuse,
   util-linux,
+  xxHash,
   lz4,
   xz,
   zlib,
   zstd,
+  libdeflate,
   libselinux,
   fuseSupport ? stdenv.hostPlatform.isLinux,
   selinuxSupport ? false,
@@ -23,6 +25,9 @@ stdenv.mkDerivation (finalAttrs: {
     "man"
   ];
 
+  enableParallelBuilding = true;
+  strictDeps = true;
+
   src = fetchurl {
     url = "https://git.kernel.org/pub/scm/linux/kernel/git/xiang/erofs-utils.git/snapshot/erofs-utils-${finalAttrs.version}.tar.gz";
     hash = "sha256-zYYRJw6chv4GL2RxA8pq2p7XEORDD91ZYNUUd3kZIA0=";
@@ -35,16 +40,22 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs =
     [
       util-linux
+      xxHash
       lz4
       zlib
       xz
       zstd
+      libdeflate
     ]
     ++ lib.optionals fuseSupport [ fuse ]
     ++ lib.optionals selinuxSupport [ libselinux ];
 
   configureFlags =
-    [ "MAX_BLOCK_SIZE=4096" ]
+    [
+      "MAX_BLOCK_SIZE=4096"
+      "--enable-multithreading"
+      "--with-libdeflate"
+    ]
     ++ lib.optional fuseSupport "--enable-fuse"
     ++ lib.optional selinuxSupport "--with-selinux";
 
