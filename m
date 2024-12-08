From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] mpris-timer: add updateScript
Date: Sun, 08 Dec 2024 03:37:04 +0000
Message-ID: <363042.patch.dbdc1cee5bbd@nixpkgs.nixlore.dev>
In-Reply-To: <363042@nixpkgs.nixlore.dev>
References: <363042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363042/commits/dbdc1cee5bbd43215a1c0fafe303cf60ac84c01c
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mpris-timer/package.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mp/mpris-timer/package.nix b/pkgs/by-name/mp/mpris-timer/package.nix
index be05cae32f6c..97545feb7285 100644
--- a/pkgs/by-name/mp/mpris-timer/package.nix
+++ b/pkgs/by-name/mp/mpris-timer/package.nix
@@ -1,14 +1,15 @@
 {
   lib,
+  alsa-lib,
   buildGoModule,
   fetchFromGitHub,
-  pkg-config,
   glib,
-  wrapGAppsHook4,
-  alsa-lib,
   gobject-introspection,
   gtk4,
   libadwaita,
+  nix-update-script,
+  pkg-config,
+  wrapGAppsHook4,
 }:
 
 buildGoModule rec {
@@ -21,6 +22,7 @@ buildGoModule rec {
     rev = "refs/tags/${version}";
     hash = "sha256-Ak9DASAfW+dOhfbQDRAZJ1YD8j5Fcpz05jlXlUG1ydo=";
   };
+
   vendorHash = "sha256-APcQgNEn7ULIjBk7f4q6MMSX9k58+F7vzgUDiIZ3Jxc=";
 
   strictDeps = true;
@@ -42,6 +44,7 @@ buildGoModule rec {
     "-s"
     "-w"
   ];
+
   tags = [
     "wayland"
   ];
@@ -54,6 +57,10 @@ buildGoModule rec {
     glib-compile-schemas $out/share/glib-2.0/schemas
   '';
 
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
   meta = {
     description = "Timer app with seamless GNOME integration";
     homepage = "https://github.com/efogdev/mpris-timer";
