From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 067/100] wangle: reorder inputs to match upstream file
Date: Tue, 19 Nov 2024 15:14:20 +0000
Message-ID: <357299.patch.902f733b9127@nixpkgs.nixlore.dev>
In-Reply-To: <357299@nixpkgs.nixlore.dev>
References: <357299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357299/commits/902f733b91279e5a8643d7a65621c113f0cc2aba
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c93b3ff59af12832f81deb4c191964dbd9009bcb)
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
