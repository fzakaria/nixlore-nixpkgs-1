From: "aucub" <78630225+aucub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] flclash: 0.8.66 -> 0.8.67
Date: Fri, 08 Nov 2024 20:34:28 +0000
Message-ID: <354587.patch.18fa0aba0b75@nixpkgs.nixlore.dev>
In-Reply-To: <354587@nixpkgs.nixlore.dev>
References: <354587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354587/commits/18fa0aba0b75d57ec1e91ef96b3093f4e73ea100
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flclash/package.nix | 15 ++++++---------
 1 file changed, 6 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/fl/flclash/package.nix b/pkgs/by-name/fl/flclash/package.nix
index d47181aa4f4d..0044526298cd 100644
--- a/pkgs/by-name/fl/flclash/package.nix
+++ b/pkgs/by-name/fl/flclash/package.nix
@@ -10,13 +10,13 @@
 }:
 let
   pname = "flclash";
-  version = "0.8.66";
+  version = "0.8.67";
   src =
     (fetchFromGitHub {
       owner = "chen08209";
       repo = "FlClash";
       rev = "v${version}";
-      hash = "sha256-LkaAALJcP3DGXBMZ3QWLUiyT9Kr4yTxKIRqYhrW1WOw=";
+      hash = "sha256-Z5iZ+7YOHKsf14qSg3dLaKCAC46e27xNdcojEHPaonU=";
       fetchSubmodules = true;
     }).overrideAttrs
       (_: {
@@ -27,7 +27,7 @@ let
   libclash = buildGoModule {
     inherit pname version src;
     modRoot = "./core";
-    vendorHash = "sha256-K+PrLFvDHyaxf1NKzcqf0qmfQwT8rctScv1CN+TxY0M=";
+    vendorHash = "sha256-sruM0NM3JZJWtC+Y+faiiCveDXFybA1c3GvuhhnV7sM=";
     buildPhase = ''
       runHook preBuild
 
@@ -68,12 +68,9 @@ flutter.buildFlutterApplication {
     })
   ];
 
-  patchPhase = ''
-    runHook prePatch
-
-    substituteInPlace lib/clash/core.dart --replace-fail 'DynamicLibrary.open("libclash.so")' 'DynamicLibrary.open("${libclash}/lib/libclash.so")'
-
-    runHook postPatch
+  postPatch = ''
+    substituteInPlace lib/clash/core.dart \
+      --replace-fail 'DynamicLibrary.open("libclash.so")' 'DynamicLibrary.open("${libclash}/lib/libclash.so")'
   '';
 
   preBuild = ''
