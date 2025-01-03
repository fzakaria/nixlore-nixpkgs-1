From: "jan" <jan.lellmann@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/13] davinci-resolve: support different LD_LIBRARY_PATHs for applications
Date: Fri, 03 Jan 2025 20:54:52 +0000
Message-ID: <370719.patch.94dcda900d64@nixpkgs.nixlore.dev>
In-Reply-To: <370719@nixpkgs.nixlore.dev>
References: <370719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370719/commits/94dcda900d64b74a40a4acc354b858986b91e063
X-GitHub-Login: httpdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The applications shipped in the binary distribution come with their own
sets of dynamic libraries. This commit introduces two additional options
in mkWrapper that allow to specify the library path and QT plugin
directory for each application individually instead of using the
libraries provided by the main executable.
---
 pkgs/by-name/da/davinci-resolve/package.nix | 23 +++++++++++++--------
 1 file changed, 14 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/da/davinci-resolve/package.nix b/pkgs/by-name/da/davinci-resolve/package.nix
index bb124297f4ef..e9e624cf49f1 100644
--- a/pkgs/by-name/da/davinci-resolve/package.nix
+++ b/pkgs/by-name/da/davinci-resolve/package.nix
@@ -254,9 +254,6 @@ fhs = buildFHSEnv {
   ];
 
   runScript = "${bash}/bin/bash ${writeText "davinci-wrapper" ''
-    export QT_XKB_CONFIG_ROOT="${xkeyboard_config}/share/X11/xkb"
-    export QT_PLUGIN_PATH="${davinci}/libs/plugins:$QT_PLUGIN_PATH"
-    export LD_LIBRARY_PATH=$LD_LIBRARY_PATH:/usr/lib:/usr/lib32:${davinci}/libs
     exec "$@"
   ''}";
 
@@ -290,20 +287,27 @@ resolveIcons = runCommandLocal "${davinci.pname}-icons" {} ''
 wrapper = ''${fhs}/bin/${davinci.pname}-fhs'';
 
 # creates a derivation that wraps the "path" command with arguments in "args" list to run inside the FHS
-mkWrapper = path: args: writeShellScriptBin path ''${lib.strings.concatMapStringsSep " " lib.escapeShellArg ([wrapper] ++ args)} "$@"'';
+# the directories in "libs" and "plugins" are put into LD_LIBRARY_PATH and QT_PLUGIN_PATH
+mkWrapper = path: libs: plugins: args: writeShellScriptBin path ''
+    export QT_XKB_CONFIG_ROOT="${xkeyboard_config}/share/X11/xkb"
+    export QT_PLUGIN_PATH="${plugins}:$QT_PLUGIN_PATH"
+    export LD_LIBRARY_PATH="$LD_LIBRARY_PATH:/usr/lib:/usr/lib32:${libs}"
+
+    exec ${lib.strings.concatMapStringsSep " " lib.escapeShellArg ([wrapper] ++ args)} "$@"
+'';
 
 # wrap main executable
-resolveWrapper = mkWrapper "${davinci.pname}" ["${davinci}/bin/resolve"];
+resolveWrapper = mkWrapper "${davinci.pname}" "${davinci}/libs" "${davinci}/libs/plugins" ["${davinci}/bin/resolve"];
 
 # This provides the "davinci-resolve-shell"/"davinci-resolve-studio-shell" command to open a shell in the correct FHS
 # in order to simplify running Resolve and related tools from the command line.
-resolveShellWrapper = mkWrapper "${davinci.pname}-shell" ["/usr/bin/env" "bash"];
+resolveShellWrapper = mkWrapper "${davinci.pname}-shell" "${davinci}/libs" "${davinci}/libs/plugins" ["/usr/bin/env" "bash"];
 
-panelSetupWrapper = mkWrapper "${davinci.pname}-panels" ["${davinci}/DaVinci Control Panels Setup/DaVinci Control Panels Setup"];
+panelSetupWrapper = mkWrapper "${davinci.pname}-panels" "${davinci}/DaVinci Control Panels Setup" "${davinci}/DaVinci Control Panels Setup/plugins" ["${davinci}/DaVinci Control Panels Setup/DaVinci Control Panels Setup"];
 
-rawSpeedTestWrapper = mkWrapper "${davinci.pname}-raw-speed-test" ["${davinci}/BlackmagicRAWSpeedTest/BlackmagicRAWSpeedTest"];
+rawSpeedTestWrapper = mkWrapper "${davinci.pname}-raw-speed-test" "${davinci}/BlackmagicRAWSpeedTest/lib" "${davinci}/BlackmagicRAWSpeedTest/plugins" ["${davinci}/BlackmagicRAWSpeedTest/BlackmagicRAWSpeedTest"];
 
-remoteMonitorWrapper = mkWrapper "${davinci.pname}-monitor" ["${davinci}/bin/DaVinci Remote Monitor"];
+remoteMonitorWrapper = mkWrapper "${davinci.pname}-monitor" "${davinci}/libs" "${davinci}/libs/plugins" ["${davinci}/bin/DaVinci Remote Monitor"];
 
 product = "DaVinci Resolve${lib.optionalString studioVariant " Studio"}";
 
@@ -318,6 +322,7 @@ symlinkJoin {
     resolveShellWrapper
     panelSetupWrapper
     rawSpeedTestWrapper
+    remoteMonitorWrapper
 
     resolveUdev
     resolveIcons
