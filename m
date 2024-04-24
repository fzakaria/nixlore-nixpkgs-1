From: "Pyrox" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] soundconverter: 4.0.4 -> 4.0.5
Date: Wed, 24 Apr 2024 03:47:29 +0000
Message-ID: <306447.patch.d39feca84032@nixpkgs.nixlore.dev>
In-Reply-To: <306447@nixpkgs.nixlore.dev>
References: <306447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306447/commits/d39feca8403271edf8df4103ec8c154334b7f0a3
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also:
  - Fixes triple wrapper problem
  - Adds myself to maintainers
---
 pkgs/by-name/so/soundconverter/package.nix | 46 +++++++++++-----------
 1 file changed, 23 insertions(+), 23 deletions(-)

diff --git a/pkgs/by-name/so/soundconverter/package.nix b/pkgs/by-name/so/soundconverter/package.nix
index ded93efb46ab..b727ed5905c4 100644
--- a/pkgs/by-name/so/soundconverter/package.nix
+++ b/pkgs/by-name/so/soundconverter/package.nix
@@ -3,15 +3,21 @@
 , faacSupport ? false
 , glib, python3Packages, gtk3, wrapGAppsHook3
 , gsettings-desktop-schemas, intltool, xvfb-run
-, gobject-introspection, gst_all_1, fdk-aac-encoder }:
+, gobject-introspection, gst_all_1, fdk-aac-encoder }: let
 
-python3Packages.buildPythonApplication rec {
+pythonWrapPackages = [
+  python3Packages.gst-python
+  python3Packages.distutils-extra
+  python3Packages.setuptools
+  python3Packages.pygobject3
+];
+in python3Packages.buildPythonApplication rec {
   pname = "soundconverter";
-  version = "4.0.4";
+  version = "4.0.5";
 
   src = fetchurl {
     url = "https://launchpad.net/soundconverter/trunk/${version}/+download/${pname}-${version}.tar.gz";
-    hash = "sha256-15TeNxFQzE6pzADuBN8jEzpPPna4pt0x4GXsaxi0gr4=";
+    hash = "sha256-ebBaNmhd3OXeJPCiPQjgCgFO2J5ilx/pTB0/uDbrefM=";
   };
 
   buildInputs = [
@@ -22,7 +28,7 @@ python3Packages.buildPythonApplication rec {
     gst_all_1.gst-plugins-good
     gst_all_1.gst-plugins-ugly
     (gst_all_1.gst-plugins-bad.override { inherit faacSupport; })
-  ];
+  ] ++ pythonWrapPackages;
 
   nativeBuildInputs = [
     intltool
@@ -30,19 +36,10 @@ python3Packages.buildPythonApplication rec {
     gobject-introspection
   ];
 
-  propagatedBuildInputs = [
-    python3Packages.gst-python
-    python3Packages.distutils-extra
-    python3Packages.setuptools
-    python3Packages.pygobject3
-  ];
-
-  nativeCheckInputs = [
-    xvfb-run
-  ];
+  nativeCheckInputs = [ xvfb-run ];
 
   postPatch = ''
-    substituteInPlace  bin/soundconverter --replace \
+    substituteInPlace  bin/soundconverter --replace-fail \
       "DATA_PATH = os.path.join(SOURCE_PATH, 'data')" \
       "DATA_PATH = '$out/share/soundconverter'"
   '';
@@ -56,7 +53,7 @@ python3Packages.buildPythonApplication rec {
     # FIXME: Fails due to weird Gio.file_parse_name() behavior.
     sed -i '49 a\    @unittest.skip("Gio.file_parse_name issues")' tests/testcases/names.py
   '' + lib.optionalString (!faacSupport) ''
-    substituteInPlace tests/testcases/gui_integration.py --replace \
+    substituteInPlace tests/testcases/gui_integration.py --replace-warn \
       "for encoder in ['fdkaacenc', 'faac', 'avenc_aac']:" \
       "for encoder in ['fdkaacenc', 'avenc_aac']:"
   '';
@@ -67,14 +64,17 @@ python3Packages.buildPythonApplication rec {
     runHook postCheck
   '';
 
-  postInstall = ''
-    wrapProgram $out/bin/soundconverter --prefix PYTHONPATH : "$PYTHONPATH"
+  dontWrapGApps = true;
+
+  preFixup = ''
+    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
+    makeWrapperArgs+=(--prefix PYTHONPATH : ${python3Packages.makePythonPath pythonWrapPackages})
   '';
 
   # Necessary to set GDK_PIXBUF_MODULE_FILE.
   strictDeps = false;
 
-  meta = with lib; {
+  meta = {
     homepage = "https://soundconverter.org/";
     description = "Leading audio file converter for the GNOME Desktop";
     mainProgram = "soundconverter";
@@ -83,8 +83,8 @@ python3Packages.buildPythonApplication rec {
       and writes WAV, FLAC, MP3, AAC and Ogg Vorbis files.
       Uses Python and GTK+ GUI toolkit, and runs on X Window System.
     '';
-    license = licenses.gpl3Only;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ jakubgs ];
+    license = lib.licenses.gpl3Only;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ jakubgs pyrox0 ];
   };
 }
