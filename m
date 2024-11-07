From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] commit: 4.1 -> 4.2
Date: Thu, 07 Nov 2024 20:07:19 +0000
Message-ID: <354309.patch.9823494bcf4e@nixpkgs.nixlore.dev>
In-Reply-To: <354309@nixpkgs.nixlore.dev>
References: <354309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354309/commits/9823494bcf4ecbabef763cae9175bd782d473a8a
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/commit/package.nix | 25 +++++++++++++++----------
 1 file changed, 15 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/co/commit/package.nix b/pkgs/by-name/co/commit/package.nix
index c213ef37962d..dc241c7df00f 100644
--- a/pkgs/by-name/co/commit/package.nix
+++ b/pkgs/by-name/co/commit/package.nix
@@ -1,29 +1,32 @@
 {
   lib,
   stdenv,
-  fetchFromGitHub,
-  appstream-glib,
+  appstream,
   blueprint-compiler,
   desktop-file-utils,
+  fetchFromGitHub,
   gjs,
+  glib,
+  gtk4,
   gtksourceview5,
   libadwaita,
   libspelling,
   meson,
   ninja,
+  nix-update-script,
   pkg-config,
   wrapGAppsHook4,
-  nix-update-script,
 }:
+
 stdenv.mkDerivation rec {
   pname = "commit";
-  version = "4.1";
+  version = "4.2";
 
   src = fetchFromGitHub {
     owner = "sonnyp";
     repo = "Commit";
-    rev = "v${version}";
-    hash = "sha256-HhyoQ4wrc8dHvVU+MylJgaKu9HwSw+/f6UDTIM2YRNk=";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-L8CI8SAGWhhJyTc8aMPV0s+UevEJGE7n1l7fFnTjdPw=";
     fetchSubmodules = true;
   };
 
@@ -44,9 +47,11 @@ stdenv.mkDerivation rec {
   '';
 
   nativeBuildInputs = [
-    appstream-glib
+    appstream
     blueprint-compiler
-    desktop-file-utils
+    desktop-file-utils # for `desktop-file-validate` & `update-desktop-database`
+    glib # for `glib-compile-schemas`
+    gtk4 # for `gtk-update-icon-cache`
     meson
     ninja
     pkg-config
@@ -54,10 +59,10 @@ stdenv.mkDerivation rec {
   ];
 
   buildInputs = [
+    gjs
+    gtksourceview5
     libadwaita
     libspelling
-    gtksourceview5
-    gjs
   ];
 
   passthru = {
