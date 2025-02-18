From: "Heitor Augusto" <IAm.HeitorALN@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] plasma-panel-colorizer: fix dbus service
Date: Tue, 18 Feb 2025 22:54:39 +0000
Message-ID: <383192.patch.8cae3e8a5be2@nixpkgs.nixlore.dev>
In-Reply-To: <383192@nixpkgs.nixlore.dev>
References: <383192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383192/commits/8cae3e8a5be2c889a4ac115cc3a522c839241bc4
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pl/plasma-panel-colorizer/package.nix     | 22 ++++++++++++++++++-
 .../use-dbus-service-directly.patch           | 12 ++++++++++
 2 files changed, 33 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/pl/plasma-panel-colorizer/use-dbus-service-directly.patch

diff --git a/pkgs/by-name/pl/plasma-panel-colorizer/package.nix b/pkgs/by-name/pl/plasma-panel-colorizer/package.nix
index 269d67f1ed8f..6b3b166370c3 100644
--- a/pkgs/by-name/pl/plasma-panel-colorizer/package.nix
+++ b/pkgs/by-name/pl/plasma-panel-colorizer/package.nix
@@ -4,8 +4,17 @@
   fetchFromGitHub,
   cmake,
   kdePackages,
+  makeWrapper,
+  python3,
+  glib,
   nix-update-script,
 }:
+let
+  pythonEnv = python3.withPackages (p: [
+    p.dbus-python
+    p.pygobject3
+  ]);
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "plasma-panel-colorizer";
   version = "2.4.1";
@@ -20,6 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     cmake
     kdePackages.extra-cmake-modules
+    makeWrapper
   ];
 
   buildInputs = [ kdePackages.plasma-desktop ];
@@ -33,8 +43,18 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeFeature "Qt6_DIR" "${kdePackages.qtbase}/lib/cmake/Qt6")
   ];
 
+  patches = [ ./use-dbus-service-directly.patch ];
+
+  postPatch = ''
+    substituteInPlace package/contents/ui/tools/service.py \
+      --replace-fail '#!/usr/bin/env python' '#!${lib.getExe pythonEnv}'
+  '';
+
   postInstall = ''
-    chmod 755 $out/share/plasma/plasmoids/luisbocanegra.panel.colorizer/contents/ui/tools/list_presets.sh
+    chmod 755 $out/share/plasma/plasmoids/luisbocanegra.panel.colorizer/contents/ui/tools/{list_presets.sh,service.py}
+
+    wrapProgram $out/share/plasma/plasmoids/luisbocanegra.panel.colorizer/contents/ui/tools/service.py \
+      --prefix GI_TYPELIB_PATH : "${glib.out}/lib/girepository-1.0"
   '';
 
   passthru.updateScript = nix-update-script { };
diff --git a/pkgs/by-name/pl/plasma-panel-colorizer/use-dbus-service-directly.patch b/pkgs/by-name/pl/plasma-panel-colorizer/use-dbus-service-directly.patch
new file mode 100644
index 000000000000..9ebf53822936
--- /dev/null
+++ b/pkgs/by-name/pl/plasma-panel-colorizer/use-dbus-service-directly.patch
@@ -0,0 +1,12 @@
+--- a/package/contents/ui/DBusServiceModel.qml
++++ b/package/contents/ui/DBusServiceModel.qml
+@@ -14,7 +14,7 @@ Item {
+     property string toolsDir: Qt.resolvedUrl("./tools").toString().substring(7) + "/"
+     property string serviceUtil: toolsDir+"service.py"
+     property string pythonExecutable: plasmoid.configuration.pythonExecutable
+-    property string serviceCmd: pythonExecutable + " '" + serviceUtil + "' " + Plasmoid.containment.id + " " + Plasmoid.id
++    property string serviceCmd: serviceUtil + " " + Plasmoid.containment.id + " " + Plasmoid.id
+
+     readonly property string service: Plasmoid.metaData.pluginId + ".c" + Plasmoid.containment.id + ".w" + Plasmoid.id
+     readonly property string path: "/preset"
+
