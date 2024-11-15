From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 085/100] fbthrift: reorder inputs to match upstream file
Date: Fri, 15 Nov 2024 16:39:00 +0000
Message-ID: <356219.patch.26008b4611d7@nixpkgs.nixlore.dev>
In-Reply-To: <356219@nixpkgs.nixlore.dev>
References: <356219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356219/commits/26008b4611d77bb9e3d3726f758604cfd9975365
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fb/fbthrift/package.nix | 39 ++++++++++++++++------------
 1 file changed, 22 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/fb/fbthrift/package.nix b/pkgs/by-name/fb/fbthrift/package.nix
index c1f330335e53..7a6189585ad4 100644
--- a/pkgs/by-name/fb/fbthrift/package.nix
+++ b/pkgs/by-name/fb/fbthrift/package.nix
@@ -1,22 +1,26 @@
 {
+  lib,
   stdenv,
+
   fetchFromGitHub,
+
   cmake,
   bison,
-  libevent,
-  double-conversion,
-  fizz,
   flex,
-  folly,
-  glog,
-  gflags,
-  libiberty,
-  mvfst,
+
   openssl,
-  lib,
+  gflags,
+  glog,
+  folly,
+  fizz,
   wangle,
   zlib,
   zstd,
+  mvfst,
+  double-conversion,
+  libevent,
+  libiberty,
+  libsodium,
   apple-sdk_11,
   darwinMinVersionHook,
 }:
@@ -40,18 +44,19 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs =
     [
-      double-conversion
-      fizz
-      folly
-      glog
-      gflags
-      libevent
-      libiberty
-      mvfst
       openssl
+      gflags
+      glog
+      folly
+      fizz
       wangle
       zlib
       zstd
+      mvfst
+      double-conversion
+      libevent
+      libiberty
+      libsodium
     ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
       apple-sdk_11
