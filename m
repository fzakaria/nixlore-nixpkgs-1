From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 067/100] wangle: reorder inputs to match upstream file
Date: Fri, 15 Nov 2024 16:38:42 +0000
Message-ID: <356219.patch.c93b3ff59af1@nixpkgs.nixlore.dev>
In-Reply-To: <356219@nixpkgs.nixlore.dev>
References: <356219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356219/commits/c93b3ff59af12832f81deb4c191964dbd9009bcb
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wangle/package.nix | 24 ++++++++++++++----------
 1 file changed, 14 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/wa/wangle/package.nix b/pkgs/by-name/wa/wangle/package.nix
index 1d3dd1c0bb3f..5ded3e1e70a3 100644
--- a/pkgs/by-name/wa/wangle/package.nix
+++ b/pkgs/by-name/wa/wangle/package.nix
@@ -1,18 +1,22 @@
 {
-  stdenv,
   lib,
+  stdenv,
+
   fetchFromGitHub,
+
   cmake,
-  libevent,
-  double-conversion,
+
+  folly,
+  fizz,
+  openssl,
   glog,
   gflags,
-  openssl,
-  fizz,
-  folly,
-  gtest,
+  libevent,
+  double-conversion,
   apple-sdk_11,
   darwinMinVersionHook,
+
+  gtest,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -30,13 +34,13 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs =
     [
-      double-conversion
-      fizz
       folly
+      fizz
+      openssl
       glog
       gflags
       libevent
-      openssl
+      double-conversion
     ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
       apple-sdk_11
