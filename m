From: "hacker1024" <hacker1024@users.sourceforge.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] catppuccin-kde: Only generate a single variant
Date: Sat, 09 Mar 2024 14:23:00 +0000
Message-ID: <294507.patch.af41cbecb355@nixpkgs.nixlore.dev>
In-Reply-To: <294507@nixpkgs.nixlore.dev>
References: <294507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294507/commits/af41cbecb35550e7800073d9ca27660913528234
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The derivation can simply be used multiple times if multiple variants are desired.
---
 pkgs/data/themes/catppuccin-kde/default.nix | 25 +++++++++------------
 1 file changed, 11 insertions(+), 14 deletions(-)

diff --git a/pkgs/data/themes/catppuccin-kde/default.nix b/pkgs/data/themes/catppuccin-kde/default.nix
index 8dac978a64dc..2426203d0138 100644
--- a/pkgs/data/themes/catppuccin-kde/default.nix
+++ b/pkgs/data/themes/catppuccin-kde/default.nix
@@ -2,9 +2,9 @@
 , stdenvNoCC
 , fetchFromGitHub
 , fetchpatch
-, flavour ? [ "frappe" ]
-, accents ? [ "blue" ]
-, winDecStyles ? [ "modern" ]
+, flavour ? "frappe"
+, accent ? "blue"
+, winDecStyle ? "modern"
 }:
 
 let
@@ -15,9 +15,9 @@ let
   colorScript = ./color.sh;
 in
 
-  lib.checkListOfEnum "Invalid accent, valid accents are ${toString validAccents}" validAccents accents
-  lib.checkListOfEnum "Invalid flavour, valid flavours are ${toString validFlavours}" validFlavours flavour
-  lib.checkListOfEnum "Invalid window decoration style, valid styles are ${toString validWinDecStyles}" validWinDecStyles winDecStyles
+  lib.throwIfNot (builtins.elem accent validAccents) "Invalid accent ${accent}, valid accents are ${toString validAccents}"
+  lib.throwIfNot (builtins.elem flavour validFlavours) "Invalid flavour ${flavour}, valid flavours are ${toString validFlavours}"
+  lib.throwIfNot (builtins.elem winDecStyle validWinDecStyles) "Invalid window decoration style ${winDecStyle}, valid styles are ${toString validWinDecStyles}"
 
 stdenvNoCC.mkDerivation rec {
   pname = "kde";
@@ -41,14 +41,11 @@ stdenvNoCC.mkDerivation rec {
     runHook preInstall
     patchShebangs .
 
-    for WINDECSTYLE in ${toString winDecStyles}; do
-      for FLAVOUR in ${toString flavour}; do
-        for ACCENT in ${toString accents}; do
-          source ${colorScript}
-          ./install.sh $FLAVOUR $ACCENT $WINDECSTYLE
-        done;
-      done;
-    done;
+    WINDECSTYLE='${winDecStyle}'
+    FLAVOUR='${flavour}'
+    ACCENT='${accent}'
+    source '${colorScript}'
+    ./install.sh "$FLAVOUR" "$ACCENT" "$WINDECSTYLE"
 
     runHook postInstall
   '';
