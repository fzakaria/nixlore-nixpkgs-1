From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/50] nixos/services.picom: remove `with lib;`
Date: Mon, 30 Dec 2024 15:16:06 +0000
Message-ID: <369419.patch.f8e4c2bb7761@nixpkgs.nixlore.dev>
In-Reply-To: <369419@nixpkgs.nixlore.dev>
References: <369419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369419/commits/f8e4c2bb77617662fb8c56ea26352510411c9203
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/picom.nix | 131 +++++++++++++--------------
 1 file changed, 64 insertions(+), 67 deletions(-)

diff --git a/nixos/modules/services/x11/picom.nix b/nixos/modules/services/x11/picom.nix
index 237d78484286..41d2acda063d 100644
--- a/nixos/modules/services/x11/picom.nix
+++ b/nixos/modules/services/x11/picom.nix
@@ -5,9 +5,6 @@
   pkgs,
   ...
 }:
-
-with lib;
-
 let
 
   cfg = config.services.picom;
@@ -15,46 +12,46 @@ let
 
   pairOf =
     x:
-    with types;
+    with lib.types;
     addCheck (listOf x) (y: length y == 2) // { description = "pair of ${x.description}"; };
 
-  mkDefaultAttrs = mapAttrs (n: v: mkDefault v);
+  mkDefaultAttrs = lib.mapAttrs (n: v: lib.mkDefault v);
 
   # Basically a tinkered lib.generators.mkKeyValueDefault
   # It either serializes a top-level definition "key: { values };"
   # or an expression "key = { values };"
   mkAttrsString =
     top:
-    mapAttrsToList (
+    lib.mapAttrsToList (
       k: v:
       let
-        sep = if (top && isAttrs v) then ":" else "=";
+        sep = if (top && lib.isAttrs v) then ":" else "=";
       in
-      "${escape [ sep ] k}${sep}${mkValueString v};"
+      "${lib.escape [ sep ] k}${sep}${mkValueString v};"
     );
 
   # This serializes a Nix expression to the libconfig format.
   mkValueString =
     v:
-    if types.bool.check v then
-      boolToString v
-    else if types.int.check v then
+    if lib.types.bool.check v then
+      lib.boolToString v
+    else if lib.types.int.check v then
       toString v
-    else if types.float.check v then
+    else if lib.types.float.check v then
       toString v
-    else if types.str.check v then
-      "\"${escape [ "\"" ] v}\""
+    else if lib.types.str.check v then
+      "\"${lib.escape [ "\"" ] v}\""
     else if builtins.isList v then
-      "[ ${concatMapStringsSep " , " mkValueString v} ]"
-    else if types.attrs.check v then
-      "{ ${concatStringsSep " " (mkAttrsString false v)} }"
+      "[ ${lib.concatMapStringsSep " , " mkValueString v} ]"
+    else if lib.types.attrs.check v then
+      "{ ${lib.concatStringsSep " " (mkAttrsString false v)} }"
     else
       throw ''
         invalid expression used in option services.picom.settings:
         ${v}
       '';
 
-  toConf = attrs: concatStringsSep "\n" (mkAttrsString true cfg.settings);
+  toConf = attrs: lib.concatStringsSep "\n" (mkAttrsString true cfg.settings);
 
   configFile = pkgs.writeText "picom.conf" (toConf cfg.settings);
 
@@ -62,38 +59,38 @@ in
 {
 
   imports = [
-    (mkAliasOptionModuleMD [ "services" "compton" ] [ "services" "picom" ])
-    (mkRemovedOptionModule [ "services" "picom" "refreshRate" ] ''
+    (lib.mkAliasOptionModuleMD [ "services" "compton" ] [ "services" "picom" ])
+    (lib.mkRemovedOptionModule [ "services" "picom" "refreshRate" ] ''
       This option corresponds to `refresh-rate`, which has been unused
       since picom v6 and was subsequently removed by upstream.
       See https://github.com/yshui/picom/commit/bcbc410
     '')
-    (mkRemovedOptionModule [ "services" "picom" "experimentalBackends" ] ''
+    (lib.mkRemovedOptionModule [ "services" "picom" "experimentalBackends" ] ''
       This option was removed by upstream since picom v10.
     '')
   ];
 
   options.services.picom = {
-    enable = mkOption {
-      type = types.bool;
+    enable = lib.mkOption {
+      type = lib.types.bool;
       default = false;
       description = ''
         Whether or not to enable Picom as the X.org composite manager.
       '';
     };
 
-    package = mkPackageOption pkgs "picom" { };
+    package = lib.mkPackageOption pkgs "picom" { };
 
-    fade = mkOption {
-      type = types.bool;
+    fade = lib.mkOption {
+      type = lib.types.bool;
       default = false;
       description = ''
         Fade windows in and out.
       '';
     };
 
-    fadeDelta = mkOption {
-      type = types.ints.positive;
+    fadeDelta = lib.mkOption {
+      type = lib.types.ints.positive;
       default = 10;
       example = 5;
       description = ''
@@ -101,8 +98,8 @@ in
       '';
     };
 
-    fadeSteps = mkOption {
-      type = pairOf (types.numbers.between 0.01 1);
+    fadeSteps = lib.mkOption {
+      type = pairOf (lib.types.numbers.between 0.01 1);
       default = [
         0.028
         0.03
@@ -116,8 +113,8 @@ in
       '';
     };
 
-    fadeExclude = mkOption {
-      type = types.listOf types.str;
+    fadeExclude = lib.mkOption {
+      type = lib.types.listOf lib.types.str;
       default = [ ];
       example = [
         "window_type *= 'menu'"
@@ -130,16 +127,16 @@ in
       '';
     };
 
-    shadow = mkOption {
-      type = types.bool;
+    shadow = lib.mkOption {
+      type = lib.types.bool;
       default = false;
       description = ''
         Draw window shadows.
       '';
     };
 
-    shadowOffsets = mkOption {
-      type = pairOf types.int;
+    shadowOffsets = lib.mkOption {
+      type = pairOf lib.types.int;
       default = [
         (-15)
         (-15)
@@ -153,8 +150,8 @@ in
       '';
     };
 
-    shadowOpacity = mkOption {
-      type = types.numbers.between 0 1;
+    shadowOpacity = lib.mkOption {
+      type = lib.types.numbers.between 0 1;
       default = 0.75;
       example = 0.8;
       description = ''
@@ -162,8 +159,8 @@ in
       '';
     };
 
-    shadowExclude = mkOption {
-      type = types.listOf types.str;
+    shadowExclude = lib.mkOption {
+      type = lib.types.listOf lib.types.str;
       default = [ ];
       example = [
         "window_type *= 'menu'"
@@ -176,8 +173,8 @@ in
       '';
     };
 
-    activeOpacity = mkOption {
-      type = types.numbers.between 0 1;
+    activeOpacity = lib.mkOption {
+      type = lib.types.numbers.between 0 1;
       default = 1.0;
       example = 0.8;
       description = ''
@@ -185,8 +182,8 @@ in
       '';
     };
 
-    inactiveOpacity = mkOption {
-      type = types.numbers.between 0.1 1;
+    inactiveOpacity = lib.mkOption {
+      type = lib.types.numbers.between 0.1 1;
       default = 1.0;
       example = 0.8;
       description = ''
@@ -194,8 +191,8 @@ in
       '';
     };
 
-    menuOpacity = mkOption {
-      type = types.numbers.between 0 1;
+    menuOpacity = lib.mkOption {
+      type = lib.types.numbers.between 0 1;
       default = 1.0;
       example = 0.8;
       description = ''
@@ -203,8 +200,8 @@ in
       '';
     };
 
-    wintypes = mkOption {
-      type = types.attrs;
+    wintypes = lib.mkOption {
+      type = lib.types.attrs;
       default = {
         popup_menu = {
           opacity = cfg.menuOpacity;
@@ -213,7 +210,7 @@ in
           opacity = cfg.menuOpacity;
         };
       };
-      defaultText = literalExpression ''
+      defaultText = lib.literalExpression ''
         {
           popup_menu = { opacity = config.${opt.menuOpacity}; };
           dropdown_menu = { opacity = config.${opt.menuOpacity}; };
@@ -225,8 +222,8 @@ in
       '';
     };
 
-    opacityRules = mkOption {
-      type = types.listOf types.str;
+    opacityRules = lib.mkOption {
+      type = lib.types.listOf lib.types.str;
       default = [ ];
       example = [
         "95:class_g = 'URxvt' && !_NET_WM_STATE@:32a"
@@ -237,8 +234,8 @@ in
       '';
     };
 
-    backend = mkOption {
-      type = types.enum [
+    backend = lib.mkOption {
+      type = lib.types.enum [
         "egl"
         "glx"
         "xrender"
@@ -250,9 +247,9 @@ in
       '';
     };
 
-    vSync = mkOption {
+    vSync = lib.mkOption {
       type =
-        with types;
+        with lib.types;
         either bool (enum [
           "none"
           "drm"
@@ -268,9 +265,9 @@ in
           res = x != "none";
           msg =
             "The type of services.picom.vSync has changed to bool:"
-            + " interpreting ${x} as ${boolToString res}";
+            + " interpreting ${x} as ${lib.boolToString res}";
         in
-        if isBool x then x else warn msg res;
+        if lib.isBool x then x else lib.warn msg res;
 
       description = ''
         Enable vertical synchronization. Chooses the best method
@@ -280,7 +277,7 @@ in
     };
 
     settings =
-      with types;
+      with lib.types;
       let
         scalar =
           oneOf [
@@ -313,10 +310,10 @@ in
         };
 
       in
-      mkOption {
+      lib.mkOption {
         type = topLevel;
         default = { };
-        example = literalExpression ''
+        example = lib.literalExpression ''
           blur =
             { method = "gaussian";
               size = 10;
@@ -331,19 +328,19 @@ in
       };
   };
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
     services.picom.settings = mkDefaultAttrs {
       # fading
       fading = cfg.fade;
       fade-delta = cfg.fadeDelta;
-      fade-in-step = elemAt cfg.fadeSteps 0;
-      fade-out-step = elemAt cfg.fadeSteps 1;
+      fade-in-step = lib.elemAt cfg.fadeSteps 0;
+      fade-out-step = lib.elemAt cfg.fadeSteps 1;
       fade-exclude = cfg.fadeExclude;
 
       # shadows
       shadow = cfg.shadow;
-      shadow-offset-x = elemAt cfg.shadowOffsets 0;
-      shadow-offset-y = elemAt cfg.shadowOffsets 1;
+      shadow-offset-x = lib.elemAt cfg.shadowOffsets 0;
+      shadow-offset-y = lib.elemAt cfg.shadowOffsets 1;
       shadow-opacity = cfg.shadowOpacity;
       shadow-exclude = cfg.shadowExclude;
 
@@ -366,12 +363,12 @@ in
       partOf = [ "graphical-session.target" ];
 
       # Temporarily fixes corrupt colours with Mesa 18
-      environment = mkIf (cfg.backend == "glx") {
+      environment = lib.mkIf (cfg.backend == "glx") {
         allow_rgb10_configs = "false";
       };
 
       serviceConfig = {
-        ExecStart = "${getExe cfg.package} --config ${configFile}";
+        ExecStart = "${lib.getExe cfg.package} --config ${configFile}";
         RestartSec = 3;
         Restart = "always";
       };
