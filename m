From: "jan" <jan.lellmann@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/13] davinci-resolve: add python scripting support
Date: Fri, 03 Jan 2025 20:54:55 +0000
Message-ID: <370719.patch.d65a5af1c107@nixpkgs.nixlore.dev>
In-Reply-To: <370719@nixpkgs.nixlore.dev>
References: <370719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370719/commits/d65a5af1c1075e484745c7ab7d7a62714adc1fad
X-GitHub-Login: httpdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit adds Python scripting support. It sets the required paths in
the FHS environment and creates a "davinci-resolve-*-python" wrapper. It
also adds an additional "pythonPackage" input which can be used to
override the Python package and documentation. Note that external
scripting appears to be supported only by the non-free Studio version.
---
 pkgs/by-name/da/davinci-resolve/package.nix | 41 +++++++++++++++++++--
 1 file changed, 38 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/da/davinci-resolve/package.nix b/pkgs/by-name/da/davinci-resolve/package.nix
index 4f813a20dc6c..13a5e6063164 100644
--- a/pkgs/by-name/da/davinci-resolve/package.nix
+++ b/pkgs/by-name/da/davinci-resolve/package.nix
@@ -30,6 +30,12 @@
 
   common-updater-scripts,
   writeShellApplication,
+
+  # overriding pythonPackage allows customizing python in the FHS environment
+  pythonPackage ? (python3.withPackages (python-pkgs: with python-pkgs; [
+    numpy
+  ])),
+
 }:
 
 let
@@ -212,8 +218,7 @@ fhs = buildFHSEnv {
       nss
       ocl-icd
       opencl-headers
-      python3
-      python3.pkgs.numpy
+      pythonPackage
       udev
       xcb-util-cursor
       xdg-utils  # xdg-open needed to open URLs
@@ -323,6 +328,11 @@ mkWrapper = path: libs: plugins: args: writeShellScriptBin path ''
     export QT_PLUGIN_PATH="${plugins}:$QT_PLUGIN_PATH"
     export LD_LIBRARY_PATH="$LD_LIBRARY_PATH:/usr/lib:/usr/lib32:${libs}"
 
+    # this allows Python to find the modules, see Developer/Scripting/README.txt
+    export RESOLVE_SCRIPT_API="${davinci}/Developer/Scripting"
+    export RESOLVE_SCRIPT_LIB="${davinci}/libs/Fusion/fusionscript.so"
+    export PYTHONPATH="$PYTHONPATH:${davinci}/Developer/Scripting/Modules"
+
     exec ${lib.strings.concatMapStringsSep " " lib.escapeShellArg ([wrapper] ++ args)} "$@"
 '';
 
@@ -341,6 +351,8 @@ rawPlayerWrapper = mkWrapper "${davinci.pname}-raw-player" "${davinci}/Blackmagi
 
 remoteMonitorWrapper = mkWrapper "${davinci.pname}-monitor" "${davinci}/libs" "${davinci}/libs/plugins" ["${davinci}/bin/DaVinci Remote Monitor"];
 
+pythonWrapper = mkWrapper "${davinci.pname}-python" "${davinci}/libs" "${davinci}/libs/plugins" [ "${pythonPackage}/bin/python" ];
+
 product = "DaVinci Resolve${lib.optionalString studioVariant " Studio"}";
 
 in
@@ -356,6 +368,7 @@ symlinkJoin {
     rawSpeedTestWrapper
     rawPlayerWrapper
     remoteMonitorWrapper
+    pythonWrapper
 
     resolveUdev
     resolveXdg
@@ -486,7 +499,29 @@ symlinkJoin {
           ${davinci.pname}
         ];
       ```
-    '';
+
+      Scripting using Python is supported. To add Python packages, override `pythonPackage`.
+      Example, corresponding to the default:
+      ```
+      environment.systemPackages = with pkgs; [
+        (${davinci.pname}.override {
+           pythonPackage = python3.withPackages (python-pkgs: with python-pkgs; [
+             numpy
+             # add extra Python packages here
+          ]);
+        })
+      ];
+      ```
+      Use `${davinci.pname}-python` to run Python inside the FHS environment.
+    '' + (lib.optionalString studioVariant ''
+
+      DaVinci Resolve Studio additionally support remote scripting. Example:
+      ```
+      ${davinci.pname} -nogui & sleep 30  # wait until Resolve has started up
+      SCRIPTING_PATH=''$(${davinci.pname}-shell -c "printenv RESOLVE_SCRIPT_API")
+      ${davinci.pname}-python ''$SCRIPTING_PATH/Examples/4_display_project_and_folder_tree.py
+      ```
+    '');
     homepage = "https://www.blackmagicdesign.com/products/davinciresolve";
     license = lib.licenses.unfree;
     maintainers = with lib.maintainers; [
