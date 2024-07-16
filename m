From: "linsui" <linsui@inbox.lv>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] localsend: format
Date: Tue, 16 Jul 2024 12:50:02 +0000
Message-ID: <327639.patch.63425c530c38@nixpkgs.nixlore.dev>
In-Reply-To: <327639@nixpkgs.nixlore.dev>
References: <327639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327639/commits/63425c530c388e24dafde608b465582431e419dc
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/localsend/package.nix | 43 ++++++++++++++++-----------
 1 file changed, 26 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/lo/localsend/package.nix b/pkgs/by-name/lo/localsend/package.nix
index 0a36cfa0c258..61dd68d355a4 100644
--- a/pkgs/by-name/lo/localsend/package.nix
+++ b/pkgs/by-name/lo/localsend/package.nix
@@ -1,14 +1,15 @@
-{ lib
-, stdenv
-, fetchurl
-, fetchFromGitHub
-, flutter313
-, makeDesktopItem
-, nixosTests
-, pkg-config
-, libayatana-appindicator
-, undmg
-, makeBinaryWrapper
+{
+  lib,
+  stdenv,
+  fetchurl,
+  fetchFromGitHub,
+  flutter313,
+  makeDesktopItem,
+  nixosTests,
+  pkg-config,
+  libayatana-appindicator,
+  undmg,
+  makeBinaryWrapper,
 }:
 
 let
@@ -77,7 +78,10 @@ let
       hash = "sha256-L7V48QoOA0cjx45n+9Xav/zzCzCsZB3TBip0WGusMXg=";
     };
 
-    nativeBuildInputs = [ undmg makeBinaryWrapper ];
+    nativeBuildInputs = [
+      undmg
+      makeBinaryWrapper
+    ];
 
     sourceRoot = ".";
 
@@ -89,7 +93,10 @@ let
 
     meta = metaCommon // {
       sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-      platforms = [ "x86_64-darwin" "aarch64-darwin" ];
+      platforms = [
+        "x86_64-darwin"
+        "aarch64-darwin"
+      ];
     };
   };
 
@@ -98,9 +105,11 @@ let
     homepage = "https://localsend.org/";
     license = licenses.mit;
     mainProgram = "localsend";
-    maintainers = with maintainers; [ sikmir linsui pandapip1 ];
+    maintainers = with maintainers; [
+      sikmir
+      linsui
+      pandapip1
+    ];
   };
 in
-if stdenv.isDarwin
-then darwin
-else linux
+if stdenv.isDarwin then darwin else linux
