From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zim: 0.75.2 -> 0.76.3
Date: Wed, 04 Jun 2025 22:01:22 +0000
Message-ID: <414071.patch.884c0201e754@nixpkgs.nixlore.dev>
In-Reply-To: <414071@nixpkgs.nixlore.dev>
References: <414071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414071/commits/884c0201e754375fdf96f1c1edada39b05bace15
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zi/zim/package.nix | 48 +++++++++++++++++++++------------
 1 file changed, 31 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/zi/zim/package.nix b/pkgs/by-name/zi/zim/package.nix
index 8330816d8e55..a44a875af451 100644
--- a/pkgs/by-name/zi/zim/package.nix
+++ b/pkgs/by-name/zi/zim/package.nix
@@ -7,6 +7,8 @@
   gobject-introspection,
   wrapGAppsHook3,
   adwaita-icon-theme,
+  writableTmpDirAsHomeHook,
+  xvfb-run,
 }:
 
 # TODO: Declare configuration options for the following optional dependencies:
@@ -16,33 +18,43 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "zim";
-  version = "0.75.2";
+  version = "0.76.3";
 
   src = fetchurl {
     url = "https://zim-wiki.org/downloads/zim-${version}.tar.gz";
-    hash = "sha256-QIkNsFsWeNHEcXhGHHZyJDMMW2lNvdwMJLGxeCZaLdI=";
+    hash = "sha256-St8J6z8HcTj+Vb8m8T5sTZk2Fv5CSnmdG6a+CYzk6wU=";
   };
 
+  nativeBuildInputs = [
+    gobject-introspection
+    wrapGAppsHook3
+  ];
+
   buildInputs = [
     gtk3
     adwaita-icon-theme
   ];
-  propagatedBuildInputs = with python3Packages; [
+
+  dependencies = with python3Packages; [
     pyxdg
     pygobject3
   ];
-  nativeBuildInputs = [
-    gobject-introspection
-    wrapGAppsHook3
+
+  # (test.py:800): GLib-GIO-ERROR **: 20:59:45.754:
+  # No GSettings schemas are installed on the system
+  doCheck = false;
+
+  nativeCheckInputs = [
+    xvfb-run
+    writableTmpDirAsHomeHook
   ];
 
-  dontWrapGApps = true;
+  checkPhase = ''
+    runHook preCheck
 
-  preFixup = ''
-    makeWrapperArgs+=(--prefix XDG_DATA_DIRS : $out/share)
-    makeWrapperArgs+=(--prefix XDG_DATA_DIRS : ${adwaita-icon-theme}/share)
-    makeWrapperArgs+=(--argv0 $out/bin/.zim-wrapped)
-    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
+    xvfb-run ${python3Packages.python.interpreter} test.py
+
+    runHook postCheck
   '';
 
   postInstall = ''
@@ -54,16 +66,18 @@ python3Packages.buildPythonApplication rec {
         size=''${size%.svg}
         dimensions="''${size}x''${size}"
         mkdir -p $out/share/icons/hicolor/$dimensions/apps
-        cp $img $out/share/icons/hicolor/$dimensions/apps/${pname}.png
+        cp $img $out/share/icons/hicolor/$dimensions/apps/zim.png
       done
     )
   '';
 
-  # RuntimeError: could not create GtkClipboard object
-  doCheck = false;
+  dontWrapGApps = true;
 
-  checkPhase = ''
-    ${python3Packages.python.interpreter} test.py
+  preFixup = ''
+    makeWrapperArgs+=(--prefix XDG_DATA_DIRS : $out/share)
+    makeWrapperArgs+=(--prefix XDG_DATA_DIRS : ${adwaita-icon-theme}/share)
+    makeWrapperArgs+=(--argv0 $out/bin/.zim-wrapped)
+    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
   '';
 
   meta = {
