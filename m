From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 009/100] folly: reorder inputs to match upstream file
Date: Tue, 19 Nov 2024 15:13:22 +0000
Message-ID: <357299.patch.383254a33b79@nixpkgs.nixlore.dev>
In-Reply-To: <357299@nixpkgs.nixlore.dev>
References: <357299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357299/commits/383254a33b79d270994659b1c4161c46abe85247
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7ae3a8ada67d2dff01b1d5e60c0333fd08c938a4)
---
 pkgs/by-name/fo/folly/package.nix | 28 ++++++++++++++++------------
 1 file changed, 16 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/fo/folly/package.nix b/pkgs/by-name/fo/folly/package.nix
index b12cab0d390d..0ca78d23bb17 100644
--- a/pkgs/by-name/fo/folly/package.nix
+++ b/pkgs/by-name/fo/folly/package.nix
@@ -1,25 +1,29 @@
 {
   lib,
   stdenv,
+
   fetchFromGitHub,
-  boost,
+
   cmake,
+  pkg-config,
+
+  boost,
   double-conversion,
-  fmt_8,
   gflags,
   glog,
   libevent,
-  libiberty,
-  libunwind,
-  lz4,
+  zlib,
   openssl,
-  pkg-config,
   xz,
-  zlib,
+  lz4,
   zstd,
+  libiberty,
+  libunwind,
+  fmt_8,
   jemalloc,
   apple-sdk_11,
   darwinMinVersionHook,
+
   follyMobile ? false,
 
   # for passthru.tests
@@ -54,17 +58,17 @@ stdenv.mkDerivation (finalAttrs: {
     [
       boost
       double-conversion
-      glog
       gflags
+      glog
       libevent
-      libiberty
+      zlib
       openssl
-      lz4
       xz
-      zlib
+      lz4
+      zstd
+      libiberty
       libunwind
       fmt_8
-      zstd
     ]
     ++ lib.optional stdenv.hostPlatform.isLinux jemalloc
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
