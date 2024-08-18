From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 002/100] nixos/console: remove `with lib;`
Date: Sun, 18 Aug 2024 13:15:17 +0000
Message-ID: <335603.patch.9da369764a13@nixpkgs.nixlore.dev>
In-Reply-To: <335603@nixpkgs.nixlore.dev>
References: <335603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335603/commits/9da369764a13d8cc3d200ae91b6e191ebf411e3d
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/console.nix | 78 +++++++++++++++-----------------
 1 file changed, 37 insertions(+), 41 deletions(-)

diff --git a/nixos/modules/config/console.nix b/nixos/modules/config/console.nix
index 5aadc0836fe7..9beb7dc58703 100644
--- a/nixos/modules/config/console.nix
+++ b/nixos/modules/config/console.nix
@@ -1,27 +1,23 @@
-
 { config, lib, pkgs, ... }:
-
-with lib;
-
 let
   cfg = config.console;
 
-  makeColor = i: concatMapStringsSep "," (x: "0x" + substring (2*i) 2 x);
+  makeColor = i: lib.concatMapStringsSep "," (x: "0x" + lib.substring (2*i) 2 x);
 
-  isUnicode = hasSuffix "UTF-8" (toUpper config.i18n.defaultLocale);
+  isUnicode = lib.hasSuffix "UTF-8" (lib.toUpper config.i18n.defaultLocale);
 
   optimizedKeymap = pkgs.runCommand "keymap" {
     nativeBuildInputs = [ pkgs.buildPackages.kbd ];
     LOADKEYS_KEYMAP_PATH = "${consoleEnv pkgs.kbd}/share/keymaps/**";
     preferLocalBuild = true;
   } ''
-    loadkeys -b ${optionalString isUnicode "-u"} "${cfg.keyMap}" > $out
+    loadkeys -b ${lib.optionalString isUnicode "-u"} "${cfg.keyMap}" > $out
   '';
 
   # Sadly, systemd-vconsole-setup doesn't support binary keymaps.
   vconsoleConf = pkgs.writeText "vconsole.conf" ''
     KEYMAP=${cfg.keyMap}
-    ${optionalString (cfg.font != null) "FONT=${cfg.font}"}
+    ${lib.optionalString (cfg.font != null) "FONT=${cfg.font}"}
   '';
 
   consoleEnv = kbd: pkgs.buildEnv {
@@ -40,12 +36,12 @@ in
   ###### interface
 
   options.console  = {
-    enable = mkEnableOption "virtual console" // {
+    enable = lib.mkEnableOption "virtual console" // {
       default = true;
     };
 
-    font = mkOption {
-      type = with types; nullOr (either str path);
+    font = lib.mkOption {
+      type = with lib.types; nullOr (either str path);
       default = null;
       example = "LatArCyrHeb-16";
       description = ''
@@ -61,8 +57,8 @@ in
       '';
     };
 
-    keyMap = mkOption {
-      type = with types; either str path;
+    keyMap = lib.mkOption {
+      type = with lib.types; either str path;
       default = "us";
       example = "fr";
       description = ''
@@ -70,8 +66,8 @@ in
       '';
     };
 
-    colors = mkOption {
-      type = with types; listOf (strMatching "[[:xdigit:]]{6}");
+    colors = lib.mkOption {
+      type = with lib.types; listOf (strMatching "[[:xdigit:]]{6}");
       default = [ ];
       example = [
         "002b36" "dc322f" "859900" "b58900"
@@ -88,8 +84,8 @@ in
 
     };
 
-    packages = mkOption {
-      type = types.listOf types.package;
+    packages = lib.mkOption {
+      type = lib.types.listOf lib.types.package;
       default = [ ];
       description = ''
         List of additional packages that provide console fonts, keymaps and
@@ -97,8 +93,8 @@ in
       '';
     };
 
-    useXkbConfig = mkOption {
-      type = types.bool;
+    useXkbConfig = lib.mkOption {
+      type = lib.types.bool;
       default = false;
       description = ''
         If set, configure the virtual console keymap from the xserver
@@ -106,9 +102,9 @@ in
       '';
     };
 
-    earlySetup = mkOption {
+    earlySetup = lib.mkOption {
       default = false;
-      type = types.bool;
+      type = lib.types.bool;
       description = ''
         Enable setting virtual console options as early as possible (in initrd).
       '';
@@ -119,12 +115,12 @@ in
 
   ###### implementation
 
-  config = mkMerge [
+  config = lib.mkMerge [
     { console.keyMap = with config.services.xserver;
-        mkIf cfg.useXkbConfig
+        lib.mkIf cfg.useXkbConfig
           (pkgs.runCommand "xkb-console-keymap" { preferLocalBuild = true; } ''
             '${pkgs.buildPackages.ckbcomp}/bin/ckbcomp' \
-              ${optionalString (config.environment.sessionVariables ? XKB_CONFIG_ROOT)
+              ${lib.optionalString (config.environment.sessionVariables ? XKB_CONFIG_ROOT)
                 "-I${config.environment.sessionVariables.XKB_CONFIG_ROOT}"
               } \
               -model '${xkb.model}' -layout '${xkb.layout}' \
@@ -132,7 +128,7 @@ in
           '');
     }
 
-    (mkIf (!cfg.enable) {
+    (lib.mkIf (!cfg.enable) {
       systemd.services = {
         "serial-getty@ttyS0".enable = false;
         "serial-getty@hvc0".enable = false;
@@ -142,7 +138,7 @@ in
       };
     })
 
-    (mkIf cfg.enable (mkMerge [
+    (lib.mkIf cfg.enable (lib.mkMerge [
       { environment.systemPackages = [ pkgs.kbd ];
 
         # Let systemd-vconsole-setup.service do the work of setting up the
@@ -151,12 +147,12 @@ in
         # Provide kbd with additional packages.
         environment.etc.kbd.source = "${consoleEnv pkgs.kbd}/share";
 
-        boot.initrd.preLVMCommands = mkIf (!config.boot.initrd.systemd.enable) (mkBefore ''
+        boot.initrd.preLVMCommands = lib.mkIf (!config.boot.initrd.systemd.enable) (lib.mkBefore ''
           kbd_mode ${if isUnicode then "-u" else "-a"} -C /dev/console
           printf "\033%%${if isUnicode then "G" else "@"}" >> /dev/console
           loadkmap < ${optimizedKeymap}
 
-          ${optionalString (cfg.earlySetup && cfg.font != null) ''
+          ${lib.optionalString (cfg.earlySetup && cfg.font != null) ''
             setfont -C /dev/console $extraUtils/share/consolefonts/font.psf
           ''}
         '');
@@ -176,9 +172,9 @@ in
           "${config.boot.initrd.systemd.package.kbd}/bin/setfont"
           "${config.boot.initrd.systemd.package.kbd}/bin/loadkeys"
           "${config.boot.initrd.systemd.package.kbd.gzip}/bin/gzip" # Fonts and keyboard layouts are compressed
-        ] ++ optionals (cfg.font != null && hasPrefix builtins.storeDir cfg.font) [
+        ] ++ lib.optionals (cfg.font != null && lib.hasPrefix builtins.storeDir cfg.font) [
           "${cfg.font}"
-        ] ++ optionals (hasPrefix builtins.storeDir cfg.keyMap) [
+        ] ++ lib.optionals (lib.hasPrefix builtins.storeDir cfg.keyMap) [
           "${cfg.keyMap}"
         ];
 
@@ -195,7 +191,7 @@ in
           };
       }
 
-      (mkIf (cfg.colors != []) {
+      (lib.mkIf (cfg.colors != []) {
         boot.kernelParams = [
           "vt.default_red=${makeColor 0 cfg.colors}"
           "vt.default_grn=${makeColor 1 cfg.colors}"
@@ -203,10 +199,10 @@ in
         ];
       })
 
-      (mkIf (cfg.earlySetup && cfg.font != null && !config.boot.initrd.systemd.enable) {
+      (lib.mkIf (cfg.earlySetup && cfg.font != null && !config.boot.initrd.systemd.enable) {
         boot.initrd.extraUtilsCommands = ''
           mkdir -p $out/share/consolefonts
-          ${if substring 0 1 cfg.font == "/" then ''
+          ${if lib.substring 0 1 cfg.font == "/" then ''
             font="${cfg.font}"
           '' else ''
             font="$(echo ${consoleEnv pkgs.kbd}/share/consolefonts/${cfg.font}.*)"
@@ -222,14 +218,14 @@ in
   ];
 
   imports = [
-    (mkRenamedOptionModule [ "i18n" "consoleFont" ] [ "console" "font" ])
-    (mkRenamedOptionModule [ "i18n" "consoleKeyMap" ] [ "console" "keyMap" ])
-    (mkRenamedOptionModule [ "i18n" "consoleColors" ] [ "console" "colors" ])
-    (mkRenamedOptionModule [ "i18n" "consolePackages" ] [ "console" "packages" ])
-    (mkRenamedOptionModule [ "i18n" "consoleUseXkbConfig" ] [ "console" "useXkbConfig" ])
-    (mkRenamedOptionModule [ "boot" "earlyVconsoleSetup" ] [ "console" "earlySetup" ])
-    (mkRenamedOptionModule [ "boot" "extraTTYs" ] [ "console" "extraTTYs" ])
-    (mkRemovedOptionModule [ "console" "extraTTYs" ] ''
+    (lib.mkRenamedOptionModule [ "i18n" "consoleFont" ] [ "console" "font" ])
+    (lib.mkRenamedOptionModule [ "i18n" "consoleKeyMap" ] [ "console" "keyMap" ])
+    (lib.mkRenamedOptionModule [ "i18n" "consoleColors" ] [ "console" "colors" ])
+    (lib.mkRenamedOptionModule [ "i18n" "consolePackages" ] [ "console" "packages" ])
+    (lib.mkRenamedOptionModule [ "i18n" "consoleUseXkbConfig" ] [ "console" "useXkbConfig" ])
+    (lib.mkRenamedOptionModule [ "boot" "earlyVconsoleSetup" ] [ "console" "earlySetup" ])
+    (lib.mkRenamedOptionModule [ "boot" "extraTTYs" ] [ "console" "extraTTYs" ])
+    (lib.mkRemovedOptionModule [ "console" "extraTTYs" ] ''
       Since NixOS switched to systemd (circa 2012), TTYs have been spawned on
       demand, so there is no need to configure them manually.
     '')
