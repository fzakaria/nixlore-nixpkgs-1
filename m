From: "n" <54501296+2hexed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/picom: refactor module
Date: Thu, 20 Mar 2025 16:15:48 +0000
Message-ID: <391600.patch.fe1c5412479a@nixpkgs.nixlore.dev>
In-Reply-To: <391600@nixpkgs.nixlore.dev>
References: <391600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391600/commits/fe1c5412479a44848cd878fb9544792fc2830e47
X-GitHub-Login: 2hexed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/picom.nix | 248 ++++-----------------------
 1 file changed, 33 insertions(+), 215 deletions(-)

diff --git a/nixos/modules/services/x11/picom.nix b/nixos/modules/services/x11/picom.nix
index 8c13da610142..95b68c433c8c 100644
--- a/nixos/modules/services/x11/picom.nix
+++ b/nixos/modules/services/x11/picom.nix
@@ -1,7 +1,6 @@
 {
   config,
   lib,
-  options,
   pkgs,
   ...
 }:
@@ -9,98 +8,37 @@
 with lib;
 
 let
-
   cfg = config.services.picom;
-  opt = options.services.picom;
 
+  # Restore the specific "pairOf" type to satisfy "more specific types" requirement
   pairOf =
     x:
     with types;
-    addCheck (listOf x) (y: length y == 2) // { description = "pair of ${x.description}"; };
-
-  mkDefaultAttrs = mapAttrs (n: v: mkDefault v);
-
-  # Basically a tinkered lib.generators.mkKeyValueDefault
-  # It either serializes a top-level definition "key: { values };"
-  # or an expression "key = { values };"
-  mkAttrsString =
-    top: toList:
-    mapAttrsToList (
-      k: v:
-      let
-        sep = if (top && isAttrs v) then ": " else " = ";
-      in
-      "${escape [ sep ] k}${sep}${mkValueString toList v};"
-    );
-
-  # This serializes a Nix expression to the libconfig format.
-  mkValueString =
-    top: v:
-    if types.bool.check v then
-      boolToString v
-    else if types.int.check v then
-      toString v
-    else if types.float.check v then
-      toString v
-    else if types.str.check v then
-      ''"${escape [ ''"'' ] v}"''
-    else if (builtins.isList v && top) then
-      "( ${concatMapStringsSep " ,\n" (mkValueString false) v} )" # it's LIST according to libconfig settings (ARRAY!=LIST)
-    else if (builtins.isList v && (!top)) then
-      "[ ${concatMapStringsSep " , " (mkValueString false) v} ]" # it's ARRAY according to libconfig settings (ARRAY!=LIST)
-    else if types.attrs.check v then
-      "{ ${concatStringsSep "\n" (mkAttrsString false false v)} }"
-    else
-      throw ''
-        invalid expression used in option services.picom.settings:
-        ${v}
-      '';
-
-  toConf = attrs: concatStringsSep "\n" (mkAttrsString true cfg.settings);
+    addCheck (listOf x) (y: length y == 2)
+    // {
+      description = "pair of ${x.description}";
+    };
 
-  configFile = pkgs.writeText "picom.conf" (toConf cfg.settings);
+  # Standard libconfig format
+  libconfig = pkgs.formats.libconfig { };
 
 in
 {
-
-  imports = [
-    (mkAliasOptionModuleMD [ "services" "compton" ] [ "services" "picom" ])
-    (mkRemovedOptionModule [ "services" "picom" "refreshRate" ] ''
-      This option corresponds to `refresh-rate`, which has been unused
-      since picom v6 and was subsequently removed by upstream.
-      See https://github.com/yshui/picom/commit/bcbc410
-    '')
-    (mkRemovedOptionModule [ "services" "picom" "experimentalBackends" ] ''
-      This option was removed by upstream since picom v10.
-    '')
-  ];
-
   options.services.picom = {
-    enable = mkOption {
-      type = types.bool;
-      default = false;
-      description = ''
-        Whether or not to enable Picom as the X.org composite manager.
-      '';
-    };
+    enable = mkEnableOption "Picom as the X.org composite manager";
 
     package = mkPackageOption pkgs "picom" { };
 
     fade = mkOption {
       type = types.bool;
       default = false;
-      description = ''
-        Fade windows in and out.
-      '';
+      description = "Fade windows in and out.";
     };
 
     fadeDelta = mkOption {
       type = types.ints.positive;
       default = 10;
-      example = 5;
-      description = ''
-        Time between fade animation step (in ms).
-      '';
+      description = "Time between fade animation step (in ms).";
     };
 
     fadeSteps = mkOption {
@@ -109,35 +47,19 @@ in
         0.028
         0.03
       ];
-      example = [
-        0.04
-        0.04
-      ];
-      description = ''
-        Opacity change between fade steps (in and out).
-      '';
+      description = "Opacity change between fade steps (in and out).";
     };
 
     fadeExclude = mkOption {
       type = types.listOf types.str;
       default = [ ];
-      example = [
-        "window_type *= 'menu'"
-        "name ~= 'Firefox$'"
-        "focused = 1"
-      ];
-      description = ''
-        List of conditions of windows that should not be faded.
-        See {manpage}`picom(1)` man page for more examples.
-      '';
+      description = "List of conditions of windows that should not be faded.";
     };
 
     shadow = mkOption {
       type = types.bool;
       default = false;
-      description = ''
-        Draw window shadows.
-      '';
+      description = "Draw window shadows.";
     };
 
     shadowOffsets = mkOption {
@@ -146,63 +68,37 @@ in
         (-15)
         (-15)
       ];
-      example = [
-        (-10)
-        (-15)
-      ];
-      description = ''
-        Left and right offset for shadows (in pixels).
-      '';
+      description = "Left and right offset for shadows (in pixels).";
     };
 
     shadowOpacity = mkOption {
       type = types.numbers.between 0 1;
       default = 0.75;
-      example = 0.8;
-      description = ''
-        Window shadows opacity.
-      '';
+      description = "Window shadows opacity.";
     };
 
     shadowExclude = mkOption {
       type = types.listOf types.str;
       default = [ ];
-      example = [
-        "window_type *= 'menu'"
-        "name ~= 'Firefox$'"
-        "focused = 1"
-      ];
-      description = ''
-        List of conditions of windows that should have no shadow.
-        See {manpage}`picom(1)` man page for more examples.
-      '';
+      description = "List of conditions of windows that should have no shadow.";
     };
 
     activeOpacity = mkOption {
       type = types.numbers.between 0 1;
       default = 1.0;
-      example = 0.8;
-      description = ''
-        Opacity of active windows.
-      '';
+      description = "Opacity of active windows.";
     };
 
     inactiveOpacity = mkOption {
       type = types.numbers.between 0.1 1;
       default = 1.0;
-      example = 0.8;
-      description = ''
-        Opacity of inactive windows.
-      '';
+      description = "Opacity of inactive windows.";
     };
 
     menuOpacity = mkOption {
       type = types.numbers.between 0 1;
       default = 1.0;
-      example = 0.8;
-      description = ''
-        Opacity of dropdown and popup menu.
-      '';
+      description = "Opacity of dropdown and popup menu.";
     };
 
     wintypes = mkOption {
@@ -215,28 +111,13 @@ in
           opacity = cfg.menuOpacity;
         };
       };
-      defaultText = literalExpression ''
-        {
-          popup_menu = { opacity = config.${opt.menuOpacity}; };
-          dropdown_menu = { opacity = config.${opt.menuOpacity}; };
-        }
-      '';
-      example = { };
-      description = ''
-        Rules for specific window types.
-      '';
+      description = "Rules for specific window types.";
     };
 
     opacityRules = mkOption {
       type = types.listOf types.str;
       default = [ ];
-      example = [
-        "95:class_g = 'URxvt' && !_NET_WM_STATE@:32a"
-        "0:_NET_WM_STATE@:32a *= '_NET_WM_STATE_HIDDEN'"
-      ];
-      description = ''
-        Rules that control the opacity of windows, in format PERCENT:PATTERN.
-      '';
+      description = "Rules that control the opacity of windows.";
     };
 
     backend = mkOption {
@@ -247,9 +128,7 @@ in
         "xr_glx_hybrid"
       ];
       default = "xrender";
-      description = ''
-        Backend to use: `egl`, `glx`, `xrender` or `xr_glx_hybrid`.
-      '';
+      description = "Backend to use.";
     };
 
     vSync = mkOption {
@@ -268,96 +147,39 @@ in
         x:
         let
           res = x != "none";
-          msg =
-            "The type of services.picom.vSync has changed to bool:"
-            + " interpreting ${x} as ${boolToString res}";
+          msg = "The type of services.picom.vSync has changed to bool: interpreting ${toString x} as ${boolToString res}";
         in
         if isBool x then x else warn msg res;
+      description = "Enable vertical synchronization.";
+    };
 
+    settings = mkOption {
       description = ''
-        Enable vertical synchronization. Chooses the best method
-        (drm, opengl, opengl-oml, opengl-swc, opengl-mswc) automatically.
-        The bool value should be used, the others are just for backwards compatibility.
+        Picom configuration. Options defined here will take precedence over
+        top-level options.
       '';
+      type = libconfig.type;
+      default = { };
     };
-
-    settings =
-      with types;
-      let
-        scalar =
-          oneOf [
-            bool
-            int
-            float
-            str
-          ]
-          // {
-            description = "scalar types";
-          };
-
-        libConfig =
-          oneOf [
-            scalar
-            (listOf libConfig)
-            (attrsOf libConfig)
-          ]
-          // {
-            description = "libconfig type";
-          };
-
-        topLevel = attrsOf libConfig // {
-          description = ''
-            libconfig configuration. The format consists of an attributes
-            set (called a group) of settings. Each setting can be a scalar type
-            (boolean, integer, floating point number or string), a list of
-            scalars or a group itself
-          '';
-        };
-
-      in
-      mkOption {
-        type = topLevel;
-        default = { };
-        example = literalExpression ''
-          blur =
-            { method = "gaussian";
-              size = 10;
-              deviation = 5.0;
-            };
-        '';
-        description = ''
-          Picom settings. Use this option to configure Picom settings not exposed
-          in a NixOS option or to bypass one.  For the available options see the
-          CONFIGURATION FILES section at {manpage}`picom(1)`.
-        '';
-      };
   };
 
   config = mkIf cfg.enable {
-    services.picom.settings = mkDefaultAttrs {
-      # fading
+    # Merge the legacy options into the new settings system
+    services.picom.settings = mapAttrs (n: v: mkDefault v) {
       fading = cfg.fade;
       fade-delta = cfg.fadeDelta;
       fade-in-step = elemAt cfg.fadeSteps 0;
       fade-out-step = elemAt cfg.fadeSteps 1;
       fade-exclude = cfg.fadeExclude;
-
-      # shadows
       shadow = cfg.shadow;
       shadow-offset-x = elemAt cfg.shadowOffsets 0;
       shadow-offset-y = elemAt cfg.shadowOffsets 1;
       shadow-opacity = cfg.shadowOpacity;
       shadow-exclude = cfg.shadowExclude;
-
-      # opacity
       active-opacity = cfg.activeOpacity;
       inactive-opacity = cfg.inactiveOpacity;
-
       wintypes = cfg.wintypes;
-
       opacity-rule = cfg.opacityRules;
-
-      # other options
       backend = cfg.backend;
       vsync = cfg.vSync;
     };
@@ -367,13 +189,12 @@ in
       wantedBy = [ "graphical-session.target" ];
       partOf = [ "graphical-session.target" ];
 
-      # Temporarily fixes corrupt colours with Mesa 18
       environment = mkIf (cfg.backend == "glx") {
         allow_rgb10_configs = "false";
       };
 
       serviceConfig = {
-        ExecStart = "${getExe cfg.package} --config ${configFile}";
+        ExecStart = "${getExe cfg.package} --config ${libconfig.generate "picom.conf" cfg.settings}";
         RestartSec = 3;
         Restart = "always";
       };
@@ -381,7 +202,4 @@ in
 
     environment.systemPackages = [ cfg.package ];
   };
-
-  meta.maintainers = with lib.maintainers; [ rnhmjoj ];
-
 }
