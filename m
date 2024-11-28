From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/17] nemo: 6.2.8 -> 6.4.2
Date: Thu, 28 Nov 2024 14:18:44 +0000
Message-ID: <359855.patch.d3d93401373f@nixpkgs.nixlore.dev>
In-Reply-To: <359855@nixpkgs.nixlore.dev>
References: <359855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359855/commits/d3d93401373f283a323d005b462ea6617a7ad82c
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/linuxmint/nemo/compare/6.2.8...6.4.2
---
 pkgs/by-name/ne/nemo/package.nix | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ne/nemo/package.nix b/pkgs/by-name/ne/nemo/package.nix
index 8a7cee2c85a4..a73b9e60aaec 100644
--- a/pkgs/by-name/ne/nemo/package.nix
+++ b/pkgs/by-name/ne/nemo/package.nix
@@ -7,7 +7,7 @@
 , lib
 , stdenv
 , wrapGAppsHook3
-, libxml2
+, libxmlb
 , gtk3
 , gvfs
 , cinnamon-desktop
@@ -19,17 +19,26 @@
 , shared-mime-info
 , cinnamon-translations
 , libgsf
+, python3
 }:
 
+let
+  # For action-layout-editor.
+  pythonEnv = python3.withPackages (pp: with pp; [
+    pycairo
+    pygobject3
+    python-xapp
+  ]);
+in
 stdenv.mkDerivation rec {
   pname = "nemo";
-  version = "6.2.8";
+  version = "6.4.2";
 
   src = fetchFromGitHub {
     owner = "linuxmint";
     repo = pname;
     rev = version;
-    hash = "sha256-1GJLsUlptwXcZUWIOztskV0nHA9BnPmnVeTgUwJ+QDQ=";
+    hash = "sha256-J7GQV+T5Lsmu1eELQJE9C3uLI6SoTJNPp648MYqEHvo=";
   };
 
   patches = [
@@ -44,7 +53,8 @@ stdenv.mkDerivation rec {
     glib
     gtk3
     cinnamon-desktop
-    libxml2
+    libxmlb # action-layout-editor
+    pythonEnv
     xapp
     libexif
     exempi
