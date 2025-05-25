From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nordic: remove broken sddm "propagation"
Date: Sun, 25 May 2025 20:50:49 +0000
Message-ID: <410922.patch.d66e7bed510d@nixpkgs.nixlore.dev>
In-Reply-To: <410922@nixpkgs.nixlore.dev>
References: <410922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410922/commits/d66e7bed510da7ee92d63f464279dc848035044d
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nordic was using the qt5 packages `plasma-framework`,
`plasma-workspace`, and `breeze-icons`.
Plasma 5 and its packages (including `plasma-workspace`)
are scheduled for removal until 25.11.
Depending on these qt5 packages is probelamtic and will break.

This is ignoring the fact it is also probably broken logic in the first place.
If sddm needs packages to be themeable, those should then be part of the sddm module, if anything.
Adding them to the theme package is silly.
---
 pkgs/data/themes/nordic/default.nix | 13 -------------
 1 file changed, 13 deletions(-)

diff --git a/pkgs/data/themes/nordic/default.nix b/pkgs/data/themes/nordic/default.nix
index 071b18e3a7ba..66f379a7eb49 100644
--- a/pkgs/data/themes/nordic/default.nix
+++ b/pkgs/data/themes/nordic/default.nix
@@ -2,11 +2,8 @@
   lib,
   stdenvNoCC,
   fetchFromGitHub,
-  breeze-icons,
   gtk-engine-murrine,
   jdupes,
-  plasma-framework,
-  plasma-workspace,
 }:
 
 stdenvNoCC.mkDerivation rec {
@@ -150,16 +147,6 @@ stdenvNoCC.mkDerivation rec {
     runHook postInstall
   '';
 
-  postFixup = ''
-    # Propagate sddm theme dependencies to user env otherwise sddm
-    # does not find them. Putting them in buildInputs is not enough.
-
-    mkdir -p $sddm/nix-support
-
-    printWords ${breeze-icons} ${plasma-framework} ${plasma-workspace} \
-      >> $sddm/nix-support/propagated-user-env-packages
-  '';
-
   meta = {
     description = "Gtk and KDE themes using the Nord color pallete";
     homepage = "https://github.com/EliverLara/Nordic";
