From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] variety: refactor
Date: Sun, 27 Apr 2025 02:40:22 +0000
Message-ID: <402191.patch.c328f196ea25@nixpkgs.nixlore.dev>
In-Reply-To: <402191@nixpkgs.nixlore.dev>
References: <402191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402191/commits/c328f196ea256c8429d54ad60de7a81e1a5d4964
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/va/variety/package.nix | 20 ++++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/va/variety/package.nix b/pkgs/by-name/va/variety/package.nix
index 1b98091f108d..565cc55e96c8 100644
--- a/pkgs/by-name/va/variety/package.nix
+++ b/pkgs/by-name/va/variety/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  python3Packages,
   fetchFromGitHub,
   gexiv2,
   gobject-introspection,
@@ -8,7 +9,6 @@
   intltool,
   libnotify,
   librsvg,
-  python3,
   runtimeShell,
   wrapGAppsHook3,
   fehSupport ? false,
@@ -19,7 +19,7 @@
   libayatana-appindicator,
 }:
 
-python3.pkgs.buildPythonApplication rec {
+python3Packages.buildPythonApplication rec {
   pname = "variety";
   version = "0.8.13";
 
@@ -44,8 +44,8 @@ python3.pkgs.buildPythonApplication rec {
     librsvg
   ] ++ lib.optional appindicatorSupport libayatana-appindicator;
 
-  propagatedBuildInputs =
-    with python3.pkgs;
+  dependencies =
+    with python3Packages;
     [
       beautifulsoup4
       configobj
@@ -73,14 +73,14 @@ python3.pkgs.buildPythonApplication rec {
 
   prePatch = ''
     substituteInPlace variety_lib/varietyconfig.py \
-      --replace "__variety_data_directory__ = \"../data\"" \
+      --replace-fail "__variety_data_directory__ = \"../data\"" \
                 "__variety_data_directory__ = \"$out/share/variety\""
     substituteInPlace variety/VarietyWindow.py \
-      --replace '[script,' '["${runtimeShell}", script,' \
-      --replace 'check_output(script)' 'check_output(["${runtimeShell}", script])'
+      --replace-fail '[script,' '["${runtimeShell}", script,' \
+      --replace-fail 'check_output(script)' 'check_output(["${runtimeShell}", script])'
   '';
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/varietywalls/variety";
     description = "Wallpaper manager for Linux systems";
     mainProgram = "variety";
@@ -96,8 +96,8 @@ python3.pkgs.buildPythonApplication rec {
       Variety also includes a range of image effects, such as oil painting and
       blur, as well as options to layer quotes and a clock onto the background.
     '';
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [
       p3psi
       zfnmxt
     ];
