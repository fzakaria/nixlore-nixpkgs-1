From: "Micheal Smith" <xulfer@cheapbsd.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] catppuccin-sddm-corners: Add missing qtgraphicaleffects dependency.
Date: Mon, 11 Dec 2023 10:44:21 +0000
Message-ID: <273514.patch.bb0e48d35f17@nixpkgs.nixlore.dev>
In-Reply-To: <273514@nixpkgs.nixlore.dev>
References: <273514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273514/commits/bb0e48d35f1749837e40b64d67ba415cccb41557
X-GitHub-Login: mbsmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../catppuccin-sddm-corners/default.nix       | 20 +++++++++++++++----
 1 file changed, 16 insertions(+), 4 deletions(-)

diff --git a/pkgs/data/themes/catppuccin-sddm-corners/default.nix b/pkgs/data/themes/catppuccin-sddm-corners/default.nix
index eca8bac5e498..92d1bb2b36a3 100644
--- a/pkgs/data/themes/catppuccin-sddm-corners/default.nix
+++ b/pkgs/data/themes/catppuccin-sddm-corners/default.nix
@@ -1,8 +1,9 @@
-{ lib
+{
+  lib
 , stdenvNoCC
 , fetchFromGitHub
+, plasma5Packages
 }:
-
 stdenvNoCC.mkDerivation {
   pname = "catppuccin-sddm-corners";
   version = "unstable-2023-02-17";
@@ -14,8 +15,14 @@ stdenvNoCC.mkDerivation {
     hash = "sha256-sTnt8RarNXz3RmYfmx4rD+nMlY8rr2n0EN3ntPzOurw=";
   };
 
+  # Might also need qt-svg, qt-quickcontrols2
+  propagatedBuildInputs = [
+    plasma5Packages.qtgraphicaleffects
+  ];
+
   dontConfigure = true;
-  dontBuild = true;
+  #dontBuild = true;
+  dontWrapQtApps = true;
 
   installPhase = ''
     runHook preInstall
@@ -26,11 +33,16 @@ stdenvNoCC.mkDerivation {
     runHook postInstall
   '';
 
+  postFixup = ''
+    mkdir -p $out/nix-support
+    echo ${plasma5Packages.qtgraphicaleffects}  >> $out/nix-support/propagated-user-env-packages
+  '';
+
   meta = {
     description = "Soothing pastel theme for SDDM based on corners theme.";
     homepage = "https://github.com/khaneliman/sddm-catppuccin-corners";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ khaneliman ];
+    maintainers = with lib.maintainers; [khaneliman];
     platforms = lib.platforms.linux;
   };
 }
