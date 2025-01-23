From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libkrun: 1.9.8 -> 1.10.1
Date: Thu, 23 Jan 2025 02:52:23 +0000
Message-ID: <375983.patch.68d2e1b66ffa@nixpkgs.nixlore.dev>
In-Reply-To: <375983@nixpkgs.nixlore.dev>
References: <375983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375983/commits/68d2e1b66ffa7aca4d9c2e507b454754b7a90c0a
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/containers/libkrun/compare/refs/tags/v1.9.8...v1.10.1
---
 pkgs/by-name/li/libkrun/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libkrun/package.nix b/pkgs/by-name/li/libkrun/package.nix
index 71ff653b002e..86244a7cce51 100644
--- a/pkgs/by-name/li/libkrun/package.nix
+++ b/pkgs/by-name/li/libkrun/package.nix
@@ -14,6 +14,7 @@
   libkrunfw,
   rustc,
   withGpu ? false,
+  withBlock ? false,
   withSound ? false,
   withNet ? false,
   sevVariant ? false,
@@ -21,13 +22,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libkrun";
-  version = "1.9.8";
+  version = "1.10.1";
 
   src = fetchFromGitHub {
     owner = "containers";
     repo = "libkrun";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-a5ot5ad8boANK3achn6PJ52k/xmxawbTM0/hEEC/fss=";
+    hash = "sha256-yLpn9TpzuLstA4om/xaucoN6F4mItV2RMvjx7p/C/cs=";
   };
 
   outputs = [
@@ -37,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) src;
-    hash = "sha256-X1NPZQaXFBw9IKD2DbBCPug0WDjv8XnpefbA2RNJgFU=";
+    hash = "sha256-jsDFsjzKDzhplq+LDtIos7oCEVTznkKw9hluu+0Gw8Q=";
   };
 
   nativeBuildInputs = [
@@ -66,6 +67,7 @@ stdenv.mkDerivation (finalAttrs: {
       "PREFIX=${placeholder "out"}"
     ]
     ++ lib.optional withGpu "GPU=1"
+    ++ lib.optional withBlock "BLK=1"
     ++ lib.optional withSound "SND=1"
     ++ lib.optional withNet "NET=1"
     ++ lib.optional sevVariant "SEV=1";
