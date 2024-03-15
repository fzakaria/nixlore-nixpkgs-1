From: "rewine" <luhongxu@deepin.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] qt6Packages.dtk: init
Date: Fri, 15 Mar 2024 08:30:33 +0000
Message-ID: <296102.patch.64ec3fb57910@nixpkgs.nixlore.dev>
In-Reply-To: <296102@nixpkgs.nixlore.dev>
References: <296102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296102/commits/64ec3fb57910409c5e62b6818bca1f79ddfad427
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/libraries/dtkcore/default.nix |  6 +++---
 .../libraries/dtkdeclarative/default.nix      | 21 +++++++++++++------
 pkgs/development/libraries/dtkgui/default.nix |  6 +++---
 .../libraries/dtkwidget/default.nix           | 12 ++++++-----
 pkgs/top-level/qt6-packages.nix               | 10 +++++++++
 5 files changed, 38 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/libraries/dtkcore/default.nix b/pkgs/development/libraries/dtkcore/default.nix
index ba921fd6eef7..0ad65ca09795 100644
--- a/pkgs/development/libraries/dtkcore/default.nix
+++ b/pkgs/development/libraries/dtkcore/default.nix
@@ -54,10 +54,10 @@ stdenv.mkDerivation rec {
   propagatedBuildInputs = [ dtkcommon ];
 
   cmakeFlags = [
-    "-DDTK_VERSION=${version}"
+    "-DDTK_VERSION=${lib.versions.major qtbase.version}.${lib.versions.minor version}.${lib.versions.patch version}"
     "-DBUILD_DOCS=ON"
     "-DBUILD_EXAMPLES=OFF"
-    "-DQCH_INSTALL_DESTINATION=${placeholder "doc"}/${qtbase.qtDocPrefix}"
+    "-DQCH_INSTALL_DESTINATION=${placeholder "doc"}/share/doc"
     "-DDSG_PREFIX_PATH='/run/current-system/sw'"
     "-DMKSPECS_INSTALL_DIR=${placeholder "out"}/mkspecs/modules"
     "-DCMAKE_INSTALL_LIBEXECDIR=${placeholder "dev"}/libexec"
@@ -68,7 +68,7 @@ stdenv.mkDerivation rec {
   preConfigure = ''
     # qt.qpa.plugin: Could not find the Qt platform plugin "minimal"
     # A workaround is to set QT_PLUGIN_PATH explicitly
-    export QT_PLUGIN_PATH=${qtbase.bin}/${qtbase.qtPluginPrefix}
+    export QT_PLUGIN_PATH=${lib.getBin qtbase}/${qtbase.qtPluginPrefix}
   '';
 
   outputs = [ "out" "dev" "doc" ];
diff --git a/pkgs/development/libraries/dtkdeclarative/default.nix b/pkgs/development/libraries/dtkdeclarative/default.nix
index b2df4d42790f..64e2e6e8d5b0 100644
--- a/pkgs/development/libraries/dtkdeclarative/default.nix
+++ b/pkgs/development/libraries/dtkdeclarative/default.nix
@@ -9,8 +9,12 @@
 , qtbase
 , dtkgui
 , qtdeclarative
-, qtquickcontrols2
-, qtgraphicaleffects
+# only for qt5
+, qtquickcontrols2 ? null
+, qtgraphicaleffects ? null
+# only for qt6
+, qtshadertools ? null
+, qt5compat ? null
 }:
 
 stdenv.mkDerivation rec {
@@ -39,25 +43,30 @@ stdenv.mkDerivation rec {
 
   propagatedBuildInputs = [
     dtkgui
+    qtbase
     qtdeclarative
+  ] ++ lib.optionals (lib.versionOlder qtbase.version "6") [
     qtquickcontrols2
     qtgraphicaleffects
+  ] ++ lib.optionals (lib.versionAtLeast qtbase.version "6") [
+    qtshadertools
+    qt5compat
   ];
 
   cmakeFlags = [
-    "-DDTK_VERSION=${version}"
+    "-DDTK_VERSION=${lib.versions.major qtbase.version}.${lib.versions.minor version}.${lib.versions.patch version}"
     "-DBUILD_DOCS=ON"
     "-DBUILD_EXAMPLES=ON"
     "-DMKSPECS_INSTALL_DIR=${placeholder "dev"}/mkspecs/modules"
-    "-DQCH_INSTALL_DESTINATION=${placeholder "doc"}/${qtbase.qtDocPrefix}"
+    "-DQCH_INSTALL_DESTINATION=${placeholder "doc"}/share/doc"
     "-DQML_INSTALL_DIR=${placeholder "out"}/${qtbase.qtQmlPrefix}"
   ];
 
   preConfigure = ''
     # qt.qpa.plugin: Could not find the Qt platform plugin "minimal"
     # A workaround is to set QT_PLUGIN_PATH explicitly
-    export QT_PLUGIN_PATH=${qtbase.bin}/${qtbase.qtPluginPrefix}
-    export QML2_IMPORT_PATH=${qtdeclarative.bin}/${qtbase.qtQmlPrefix}
+    export QT_PLUGIN_PATH=${lib.getBin qtbase}/${qtbase.qtPluginPrefix}
+    export QML2_IMPORT_PATH=${lib.getBin qtdeclarative}/${qtbase.qtQmlPrefix}
   '';
 
   outputs = [ "out" "dev" "doc" ];
diff --git a/pkgs/development/libraries/dtkgui/default.nix b/pkgs/development/libraries/dtkgui/default.nix
index 9066a3298574..9e1be3ac1d6d 100644
--- a/pkgs/development/libraries/dtkgui/default.nix
+++ b/pkgs/development/libraries/dtkgui/default.nix
@@ -49,17 +49,17 @@ stdenv.mkDerivation rec {
   ];
 
   cmakeFlags = [
-    "-DDTK_VERSION=${version}"
+    "-DDTK_VERSION=${lib.versions.major qtbase.version}.${lib.versions.minor version}.${lib.versions.patch version}"
     "-DBUILD_DOCS=ON"
     "-DMKSPECS_INSTALL_DIR=${placeholder "out"}/mkspecs/modules"
-    "-DQCH_INSTALL_DESTINATION=${placeholder "doc"}/${qtbase.qtDocPrefix}"
+    "-DQCH_INSTALL_DESTINATION=${placeholder "doc"}/share/doc"
     "-DCMAKE_INSTALL_LIBEXECDIR=${placeholder "dev"}/libexec"
   ];
 
   preConfigure = ''
     # qt.qpa.plugin: Could not find the Qt platform plugin "minimal"
     # A workaround is to set QT_PLUGIN_PATH explicitly
-    export QT_PLUGIN_PATH=${qtbase.bin}/${qtbase.qtPluginPrefix}
+    export QT_PLUGIN_PATH=${lib.getBin qtbase}/${qtbase.qtPluginPrefix}
   '';
 
   outputs = [ "out" "dev" "doc" ];
diff --git a/pkgs/development/libraries/dtkwidget/default.nix b/pkgs/development/libraries/dtkwidget/default.nix
index 59c1ae7be856..17eca31a0ce9 100644
--- a/pkgs/development/libraries/dtkwidget/default.nix
+++ b/pkgs/development/libraries/dtkwidget/default.nix
@@ -11,7 +11,8 @@
 , qtbase
 , qtmultimedia
 , qtsvg
-, qtx11extras
+# only for qt5
+, qtx11extras ? null
 , cups
 , gsettings-qt
 , libstartup_notification
@@ -52,27 +53,28 @@ stdenv.mkDerivation rec {
     qtbase
     qtmultimedia
     qtsvg
-    qtx11extras
     cups
     gsettings-qt
     libstartup_notification
     xorg.libXdmcp
+  ] ++ lib.optionals (lib.versionOlder qtbase.version "6") [
+    qtx11extras
   ];
 
   propagatedBuildInputs = [ dtkgui ];
 
   cmakeFlags = [
-    "-DDTK_VERSION=${version}"
+    "-DDTK_VERSION=${lib.versions.major qtbase.version}.${lib.versions.minor version}.${lib.versions.patch version}"
     "-DBUILD_DOCS=ON"
     "-DMKSPECS_INSTALL_DIR=${placeholder "dev"}/mkspecs/modules"
-    "-DQCH_INSTALL_DESTINATION=${placeholder "doc"}/${qtbase.qtDocPrefix}"
+    "-DQCH_INSTALL_DESTINATION=${placeholder "doc"}/share/doc"
     "-DCMAKE_INSTALL_LIBEXECDIR=${placeholder "dev"}/libexec"
   ];
 
   preConfigure = ''
     # qt.qpa.plugin: Could not find the Qt platform plugin "minimal"
     # A workaround is to set QT_PLUGIN_PATH explicitly
-    export QT_PLUGIN_PATH=${qtbase.bin}/${qtbase.qtPluginPrefix}
+    export QT_PLUGIN_PATH=${lib.getBin qtbase}/${qtbase.qtPluginPrefix}
   '';
 
   outputs = [ "out" "dev" "doc" ];
diff --git a/pkgs/top-level/qt6-packages.nix b/pkgs/top-level/qt6-packages.nix
index 07bff4a9c327..7b18998b99b3 100644
--- a/pkgs/top-level/qt6-packages.nix
+++ b/pkgs/top-level/qt6-packages.nix
@@ -33,6 +33,16 @@ makeScopeWithSplicing' {
   accounts-qt = callPackage ../development/libraries/accounts-qt { };
   appstream-qt = callPackage ../development/libraries/appstream/qt.nix { };
 
+  dtkcommon = callPackage ../development/libraries/dtkcommon { };
+
+  dtkcore = callPackage ../development/libraries/dtkcore { };
+
+  dtkgui = callPackage ../development/libraries/dtkgui { };
+
+  dtkwidget = callPackage ../development/libraries/dtkwidget { };
+
+  dtkdeclarative = callPackage ../development/libraries/dtkdeclarative { };
+
   fcitx5-chinese-addons = callPackage ../tools/inputmethods/fcitx5/fcitx5-chinese-addons.nix { };
 
   fcitx5-configtool = kdePackages.callPackage ../tools/inputmethods/fcitx5/fcitx5-configtool.nix { };
