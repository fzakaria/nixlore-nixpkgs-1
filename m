From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] picard: nixfmt format
Date: Mon, 19 Aug 2024 13:15:41 +0000
Message-ID: <335810.patch.1208c84fd8ac@nixpkgs.nixlore.dev>
In-Reply-To: <335810@nixpkgs.nixlore.dev>
References: <335810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335810/commits/1208c84fd8ac2f6b789a2752c7f18069eb13c857
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/picard/package.nix | 69 ++++++++++++++++--------------
 1 file changed, 36 insertions(+), 33 deletions(-)

diff --git a/pkgs/by-name/pi/picard/package.nix b/pkgs/by-name/pi/picard/package.nix
index fda748573616..1efc718567b9 100644
--- a/pkgs/by-name/pi/picard/package.nix
+++ b/pkgs/by-name/pi/picard/package.nix
@@ -1,22 +1,19 @@
-{ lib
-, python312Packages
-, fetchFromGitHub
+{
+  lib,
+  python312Packages,
+  fetchFromGitHub,
 
-, chromaprint
-, gettext
-, qt5
+  chromaprint,
+  gettext,
+  qt5,
 
-, enablePlayback ? true
-, gst_all_1
+  enablePlayback ? true,
+  gst_all_1,
 }:
 
 let
   pythonPackages = python312Packages;
-  pyqt5 =
-    if enablePlayback then
-      pythonPackages.pyqt5-multimedia
-    else
-      pythonPackages.pyqt5;
+  pyqt5 = if enablePlayback then pythonPackages.pyqt5-multimedia else pythonPackages.pyqt5;
 in
 pythonPackages.buildPythonApplication rec {
   pname = "picard";
@@ -31,24 +28,24 @@ pythonPackages.buildPythonApplication rec {
     hash = "sha256-wKPE4lj3DIlY+X5A/MqhnwyrhPTXGjmUnLK1VWXUOas=";
   };
 
-  nativeBuildInputs = [
-    gettext
-    qt5.wrapQtAppsHook
-    pythonPackages.pytestCheckHook
-  ] ++ lib.optionals (pyqt5.multimediaEnabled) [
-    gst_all_1.gst-libav
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-good
-    gst_all_1.gst-vaapi
-    gst_all_1.gstreamer
-  ];
+  nativeBuildInputs =
+    [
+      gettext
+      qt5.wrapQtAppsHook
+      pythonPackages.pytestCheckHook
+    ]
+    ++ lib.optionals (pyqt5.multimediaEnabled) [
+      gst_all_1.gst-libav
+      gst_all_1.gst-plugins-base
+      gst_all_1.gst-plugins-good
+      gst_all_1.gst-vaapi
+      gst_all_1.gstreamer
+    ];
 
   buildInputs = [
     qt5.qtbase
     qt5.qtwayland
-  ] ++ lib.optionals (pyqt5.multimediaEnabled) [
-    qt5.qtmultimedia.bin
-  ];
+  ] ++ lib.optionals (pyqt5.multimediaEnabled) [ qt5.qtmultimedia.bin ];
 
   propagatedBuildInputs = with pythonPackages; [
     chromaprint
@@ -62,7 +59,11 @@ pythonPackages.buildPythonApplication rec {
     pyyaml
   ];
 
-  setupPyGlobalFlags = [ "build" "--disable-autoupdate" "--localedir=$out/share/locale" ];
+  setupPyGlobalFlags = [
+    "build"
+    "--disable-autoupdate"
+    "--localedir=$out/share/locale"
+  ];
 
   preCheck = ''
     export HOME=$(mktemp -d)
@@ -70,11 +71,13 @@ pythonPackages.buildPythonApplication rec {
   doCheck = true;
 
   # In order to spare double wrapping, we use:
-  preFixup = ''
-    makeWrapperArgs+=("''${qtWrapperArgs[@]}")
-  '' + lib.optionalString (pyqt5.multimediaEnabled) ''
-    makeWrapperArgs+=(--prefix GST_PLUGIN_SYSTEM_PATH_1_0 : "$GST_PLUGIN_SYSTEM_PATH_1_0")
-  '';
+  preFixup =
+    ''
+      makeWrapperArgs+=("''${qtWrapperArgs[@]}")
+    ''
+    + lib.optionalString (pyqt5.multimediaEnabled) ''
+      makeWrapperArgs+=(--prefix GST_PLUGIN_SYSTEM_PATH_1_0 : "$GST_PLUGIN_SYSTEM_PATH_1_0")
+    '';
 
   meta = {
     homepage = "https://picard.musicbrainz.org";
