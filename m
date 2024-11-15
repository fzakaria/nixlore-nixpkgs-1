From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 009/100] folly: reorder inputs to match upstream file
Date: Fri, 15 Nov 2024 16:37:44 +0000
Message-ID: <356219.patch.7ae3a8ada67d@nixpkgs.nixlore.dev>
In-Reply-To: <356219@nixpkgs.nixlore.dev>
References: <356219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356219/commits/7ae3a8ada67d2dff01b1d5e60c0333fd08c938a4
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
