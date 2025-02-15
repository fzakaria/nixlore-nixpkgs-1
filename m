From: "nayeko" <196556004+nayeko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] masterpdfeditor: format
Date: Sat, 15 Feb 2025 01:55:32 +0000
Message-ID: <382197.patch.da62dc46c524@nixpkgs.nixlore.dev>
In-Reply-To: <382197@nixpkgs.nixlore.dev>
References: <382197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382197/commits/da62dc46c524c3ff88a9be457e6eaa0c7f86c4e3
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/masterpdfeditor/package.nix | 25 +++++++++++----------
 1 file changed, 13 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/ma/masterpdfeditor/package.nix b/pkgs/by-name/ma/masterpdfeditor/package.nix
index 34086ab5b9e5..bc253d65e930 100644
--- a/pkgs/by-name/ma/masterpdfeditor/package.nix
+++ b/pkgs/by-name/ma/masterpdfeditor/package.nix
@@ -1,11 +1,12 @@
-{ stdenv
-, fetchurl
-, sane-backends
-, nss
-, autoPatchelfHook
-, lib
-, libsForQt5
-, pkcs11helper
+{
+  stdenv,
+  fetchurl,
+  sane-backends,
+  nss,
+  autoPatchelfHook,
+  lib,
+  libsForQt5,
+  pkcs11helper,
 }:
 
 stdenv.mkDerivation rec {
@@ -54,13 +55,13 @@ stdenv.mkDerivation rec {
     runHook postInstall
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Master PDF Editor";
     homepage = "https://code-industry.net/free-pdf-editor/";
-    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
-    license = licenses.unfreeRedistributable;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    license = lib.licenses.unfreeRedistributable;
     platforms = [ "x86_64-linux" ];
-    maintainers = with maintainers; [ cmcdragonkai ];
+    maintainers = with lib.maintainers; [ cmcdragonkai ];
     mainProgram = "masterpdfeditor5";
   };
 }
