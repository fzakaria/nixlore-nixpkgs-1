From: "lyranico" <lyranico@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] masterpdfeditor: 5.9.82 -> 5.9.86
Date: Sat, 01 Feb 2025 17:17:51 +0000
Message-ID: <378585.patch.973a4f61861e@nixpkgs.nixlore.dev>
In-Reply-To: <378585@nixpkgs.nixlore.dev>
References: <378585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378585/commits/973a4f61861ef9f22e7c05f6371610d4249f529c
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/masterpdfeditor/package.nix | 50 +++++++++++++--------
 1 file changed, 32 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/ma/masterpdfeditor/package.nix b/pkgs/by-name/ma/masterpdfeditor/package.nix
index 34086ab5b9e5..719eeb88bda6 100644
--- a/pkgs/by-name/ma/masterpdfeditor/package.nix
+++ b/pkgs/by-name/ma/masterpdfeditor/package.nix
@@ -1,21 +1,32 @@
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
   pname = "masterpdfeditor";
-  version = "5.9.82";
+  version = "5.9.86";
 
-  src = fetchurl {
-    url = "https://code-industry.net/public/master-pdf-editor-${version}-qt5.x86_64.tar.gz";
-    hash = "sha256-CbrhhQJ0iiXz8hUJEi+/xb2ZGbunuPuIIgmCRgJhNVU=";
-  };
+  src =
+    let
+      selectSystem = attrs: attrs.${stdenv.hostPlatform.system};
+    in
+    fetchurl {
+      url = selectSystem {
+        x86_64-linux = "https://code-industry.net/public/master-pdf-editor-${version}-qt5.x86_64-qt_include.tar.gz";
+        aarch64-linux = "https://code-industry.net/public/master-pdf-editor-${version}-qt5.arm64.tar.gz";
+      };
+      hash = selectSystem {
+        x86_64-linux = "sha256-QBwcsEz13+EdgkKJRdmdsb6f3dt3N6WR/EEACdWbYNo=";
+        aarch64-linux = "sha256-OTn5Z82fRMLQwVSLwoGAaj9c9SfEicyl8e1A1ICOUf0=";
+      };
+    };
 
   nativeBuildInputs = [
     autoPatchelfHook
@@ -54,13 +65,16 @@ stdenv.mkDerivation rec {
     runHook postInstall
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Master PDF Editor";
     homepage = "https://code-industry.net/free-pdf-editor/";
-    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
-    license = licenses.unfreeRedistributable;
-    platforms = [ "x86_64-linux" ];
-    maintainers = with maintainers; [ cmcdragonkai ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    license = lib.licenses.unfreeRedistributable;
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+    ];
+    maintainers = with lib.maintainers; [ cmcdragonkai ];
     mainProgram = "masterpdfeditor5";
   };
 }
