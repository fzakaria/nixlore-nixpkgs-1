From: =?utf-8?q?=E5=A4=9C=E5=9D=82=E9=9B=85?= <23130178+ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plasma-panel-colorizer: Fix listing presets and stock panel settings
Date: Thu, 20 Feb 2025 11:05:57 +0000
Message-ID: <383622.patch.5296c6deaa0d@nixpkgs.nixlore.dev>
In-Reply-To: <383622@nixpkgs.nixlore.dev>
References: <383622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383622/commits/5296c6deaa0d85a1701540478fff7e72089dbc94
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pl/plasma-panel-colorizer/fix-cmds.patch  | 50 +++++++++++++++++++
 .../pl/plasma-panel-colorizer/package.nix     | 17 +++++++
 2 files changed, 67 insertions(+)
 create mode 100644 pkgs/by-name/pl/plasma-panel-colorizer/fix-cmds.patch

diff --git a/pkgs/by-name/pl/plasma-panel-colorizer/fix-cmds.patch b/pkgs/by-name/pl/plasma-panel-colorizer/fix-cmds.patch
new file mode 100644
index 000000000000..996add7df541
--- /dev/null
+++ b/pkgs/by-name/pl/plasma-panel-colorizer/fix-cmds.patch
@@ -0,0 +1,50 @@
+--- a/package/contents/ui/DBusFallback.qml
++++ b/package/contents/ui/DBusFallback.qml
+@@ -16,7 +16,7 @@
+     signal callFinished(reply: var)
+ 
+     function builCmd() {
+-        let cmd = "gdbus call --session --dest " + service + " --object-path " + objectPath + " --method " + iface + "." + method
++        let cmd = "@glib@/bin/gdbus call --session --dest " + service + " --object-path " + objectPath + " --method " + iface + "." + method
+         if (root.arguments.length !== 0) {
+             cmd += ` '${root.arguments.join(" ")}'`
+         }
+--- a/package/contents/ui/configPresetAutoload.qml
++++ b/package/contents/ui/configPresetAutoload.qml
+@@ -18,8 +18,8 @@
+     property string cratePresetsDirCmd: "mkdir -p " + presetsDir
+     property string presetsBuiltinDir: Qt.resolvedUrl("./presets").toString().substring(7) + "/"
+     property string toolsDir: Qt.resolvedUrl("./tools").toString().substring(7) + "/"
+-    property string listUserPresetsCmd: "'" + toolsDir + "list_presets.sh' '" + presetsDir + "'"
+-    property string listBuiltinPresetsCmd: "'" + toolsDir + "list_presets.sh' '" + presetsBuiltinDir + "' b"
++    property string listUserPresetsCmd: "@runtimeShell@ '" + toolsDir + "list_presets.sh' '" + presetsDir + "'"
++    property string listBuiltinPresetsCmd: "@runtimeShell@ '" + toolsDir + "list_presets.sh' '" + presetsBuiltinDir + "' b"
+     property string listPresetsCmd: listBuiltinPresetsCmd+";"+listUserPresetsCmd
+ 
+     property string cfg_presetAutoloading
+--- a/package/contents/ui/configPresets.qml
++++ b/package/contents/ui/configPresets.qml
+@@ -18,8 +18,8 @@
+     property string cratePresetsDirCmd: "mkdir -p '" + presetsDir + "'"
+     property string presetsBuiltinDir: Qt.resolvedUrl("./presets").toString().substring(7) + "/"
+     property string toolsDir: Qt.resolvedUrl("./tools").toString().substring(7) + "/"
+-    property string listUserPresetsCmd: "'" + toolsDir + "list_presets.sh' '" + presetsDir + "'"
+-    property string listBuiltinPresetsCmd: "'" + toolsDir + "list_presets.sh' '" + presetsBuiltinDir + "' b"
++    property string listUserPresetsCmd: "@runtimeShell@ '" + toolsDir + "list_presets.sh' '" + presetsDir + "'"
++    property string listBuiltinPresetsCmd: "@runtimeShell@ '" + toolsDir + "list_presets.sh' '" + presetsBuiltinDir + "' b"
+     property string listPresetsCmd: listBuiltinPresetsCmd+";"+listUserPresetsCmd
+     property string spectaclePreviewCmd: "spectacle -bn -r -o "
+     property var presets: ({})
+--- a/package/contents/ui/main.qml
++++ b/package/contents/ui/main.qml
+@@ -1751,8 +1751,8 @@
+             property string cratePresetsDirCmd: "mkdir -p " + presetsDir
+             property string presetsBuiltinDir: Qt.resolvedUrl("./presets").toString().substring(7) + "/"
+             property string toolsDir: Qt.resolvedUrl("./tools").toString().substring(7) + "/"
+-            property string listUserPresetsCmd: "'" + toolsDir + "list_presets.sh' '" + presetsDir + "'"
+-            property string listBuiltinPresetsCmd: "'" + toolsDir + "list_presets.sh' '" + presetsBuiltinDir + "' b"
++            property string listUserPresetsCmd: "@runtimeShell@ '" + toolsDir + "list_presets.sh' '" + presetsDir + "'"
++            property string listBuiltinPresetsCmd: "@runtimeShell@ '" + toolsDir + "list_presets.sh' '" + presetsBuiltinDir + "' b"
+             property string listPresetsCmd: listBuiltinPresetsCmd+";"+listUserPresetsCmd
+ 
+             ListModel {
diff --git a/pkgs/by-name/pl/plasma-panel-colorizer/package.nix b/pkgs/by-name/pl/plasma-panel-colorizer/package.nix
index 98278cbe8e60..3e66b306b616 100644
--- a/pkgs/by-name/pl/plasma-panel-colorizer/package.nix
+++ b/pkgs/by-name/pl/plasma-panel-colorizer/package.nix
@@ -5,6 +5,8 @@
   cmake,
   kdePackages,
   nix-update-script,
+  glib,
+  runtimeShell,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -27,6 +29,21 @@ stdenv.mkDerivation (finalAttrs: {
     kdePackages.plasma-desktop
   ];
 
+  patches = [
+    ./fix-cmds.patch
+  ];
+
+  postPatch = ''
+    substituteInPlace package/contents/ui/DBusFallback.qml \
+      --replace-fail "@glib@" "${glib}"
+    substituteInPlace package/contents/ui/configPresetAutoload.qml \
+      --replace-fail "@runtimeShell@" "${runtimeShell}"
+    substituteInPlace package/contents/ui/configPresets.qml \
+      --replace-fail "@runtimeShell@" "${runtimeShell}"
+    substituteInPlace package/contents/ui/main.qml \
+      --replace-fail "@runtimeShell@" "${runtimeShell}"
+  '';
+
   strictDeps = true;
 
   cmakeFlags = [
