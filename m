From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] haguichi: 1.4.6 -> 1.5.0
Date: Thu, 25 Jul 2024 19:55:28 +0000
Message-ID: <329984.patch.a715d7258285@nixpkgs.nixlore.dev>
In-Reply-To: <329984@nixpkgs.nixlore.dev>
References: <329984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329984/commits/a715d72582851723c11a8126f9c1c378dd252bb4
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/haguichi/default.nix | 20 +++++++++++++-------
 1 file changed, 13 insertions(+), 7 deletions(-)

diff --git a/pkgs/tools/networking/haguichi/default.nix b/pkgs/tools/networking/haguichi/default.nix
index ad1ad4a9a6d1..76927c4985e1 100644
--- a/pkgs/tools/networking/haguichi/default.nix
+++ b/pkgs/tools/networking/haguichi/default.nix
@@ -1,26 +1,29 @@
 { stdenv
 , lib
 , fetchFromGitHub
+, libadwaita
+, libgee
+, libportal-gtk4
 , meson
 , ninja
 , pkg-config
 , python3
 , vala
-, wrapGAppsHook3
+, wrapGAppsHook4
 , desktop-file-utils
 , glib
-, gtk3
+, gtk4
 }:
 
 stdenv.mkDerivation rec {
   pname = "haguichi";
-  version = "1.4.6";
+  version = "1.5.0";
 
   src = fetchFromGitHub {
     owner = "ztefn";
     repo = "haguichi";
     rev = version;
-    hash = "sha256-H/Aw8zJOioOLWxiM/pMb+QSIoEp3zIkLb26S6QN3hv0=";
+    hash = "sha256-Rhag2P4GAO9qhcajwDHIkgzKZqNii/SgvFwCI6Kc8XE=";
   };
 
   nativeBuildInputs = [
@@ -29,15 +32,18 @@ stdenv.mkDerivation rec {
     pkg-config
     python3
     vala
-    wrapGAppsHook3
+    wrapGAppsHook4
     desktop-file-utils # for update-desktop-database
     glib # for glib-compile-resources
-    gtk3 # for gtk-update-icon-cache
+    gtk4 # for gtk-update-icon-cache
   ];
 
   buildInputs = [
+    libadwaita
+    libgee
+    libportal-gtk4
     glib
-    gtk3
+    gtk4
   ];
 
   postPatch = ''
