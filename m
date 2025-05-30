From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/16] gpodder: unpin python311
Date: Fri, 30 May 2025 00:10:07 +0000
Message-ID: <412204.patch.b6dd19a100b1@nixpkgs.nixlore.dev>
In-Reply-To: <412204@nixpkgs.nixlore.dev>
References: <412204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412204/commits/b6dd19a100b1f8989f160a9365980e32bfbf8ac0
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gp/gpodder/package.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/gp/gpodder/package.nix b/pkgs/by-name/gp/gpodder/package.nix
index 738983a6322f..d1a3649e4981 100644
--- a/pkgs/by-name/gp/gpodder/package.nix
+++ b/pkgs/by-name/gp/gpodder/package.nix
@@ -6,12 +6,12 @@
   gobject-introspection,
   gtk3,
   intltool,
-  python311Packages,
+  python3Packages,
   wrapGAppsHook3,
   xdg-utils,
 }:
 
-python311Packages.buildPythonApplication rec {
+python3Packages.buildPythonApplication rec {
   pname = "gpodder";
   version = "3.11.4";
   format = "other";
@@ -35,6 +35,7 @@ python311Packages.buildPythonApplication rec {
     intltool
     wrapGAppsHook3
     gobject-introspection
+    python3Packages.distutils
   ];
 
   buildInputs = [
@@ -42,7 +43,7 @@ python311Packages.buildPythonApplication rec {
     adwaita-icon-theme
   ];
 
-  nativeCheckInputs = with python311Packages; [
+  nativeCheckInputs = with python3Packages; [
     minimock
     pytest
     pytest-httpserver
@@ -51,7 +52,7 @@ python311Packages.buildPythonApplication rec {
 
   doCheck = true;
 
-  propagatedBuildInputs = with python311Packages; [
+  propagatedBuildInputs = with python3Packages; [
     feedparser
     dbus-python
     mygpoclient
