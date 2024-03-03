From: "Pablo Ovelleiro Corral" <mail@pablo.tools>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] Add ondsel branding
Date: Sun, 03 Mar 2024 11:39:47 +0000
Message-ID: <292995.patch.cd9ec71ea791@nixpkgs.nixlore.dev>
In-Reply-To: <292995@nixpkgs.nixlore.dev>
References: <292995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292995/commits/cd9ec71ea791628a827fddc6179dc20405a073a0
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/freecad/ondsel.nix | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/pkgs/applications/graphics/freecad/ondsel.nix b/pkgs/applications/graphics/freecad/ondsel.nix
index b2b1e1ba94ec..46706f080c28 100644
--- a/pkgs/applications/graphics/freecad/ondsel.nix
+++ b/pkgs/applications/graphics/freecad/ondsel.nix
@@ -36,6 +36,25 @@ let
         --replace-fail "\''${prefix}/@CMAKE_INSTALL_INCLUDEDIR@" "@CMAKE_INSTALL_FULL_INCLUDEDIR@"
     '';
 
+    postFixup =
+      let
+        feedstock = fetchFromGitHub {
+          owner = "Ondsel-Development";
+          repo = "freecad-feedstock";
+          rev = "386fab80c8aaa3bb1b9454aee8695c959d642bac";
+          hash = "sha256-H5LbcK5iXS+QFhMayvCDSfXk2ulc6BJXWVwv97nPH9o=";
+          fetchSubmodules = true;
+        };
+      in
+      ''
+        cp ${feedstock}/recipe/branding/branding.xml $out/bin
+        cp -r ${feedstock}/recipe/branding $out/share/Gui/Ondsel
+
+        mv $out/share/doc $out
+        ln -s $out/bin/FreeCAD $out/bin/freecad
+        ln -s $out/bin/FreeCADCmd $out/bin/freecadcmd
+      '';
+
     meta = with lib; {
       # mainProgram = "freecad";
       homepage = "https://ondsel.com/";
