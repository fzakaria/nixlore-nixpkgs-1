From: =?utf-8?q?Vili_Sinerv=C3=A4?= <vili.m.sinerva@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/libinput: Change new options to more appropriate data types
Date: Fri, 10 May 2024 16:24:17 +0000
Message-ID: <310631.patch.fb6630c0338f@nixpkgs.nixlore.dev>
In-Reply-To: <310631@nixpkgs.nixlore.dev>
References: <310631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310631/commits/fb6630c0338f37f221d9ffa6ce70282c0da2a0fd
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Change the options to be numbers or lists of numbers instead of strings
like the pre-existing options.
---
 nixos/modules/services/hardware/libinput.nix | 49 ++++++++++----------
 1 file changed, 24 insertions(+), 25 deletions(-)

diff --git a/nixos/modules/services/hardware/libinput.nix b/nixos/modules/services/hardware/libinput.nix
index b9142359e647..d79055cb8d83 100644
--- a/nixos/modules/services/hardware/libinput.nix
+++ b/nixos/modules/services/hardware/libinput.nix
@@ -47,40 +47,39 @@ let cfg = config.services.libinput;
       };
 
       accelPointsFallback = mkOption {
-        type = types.nullOr types.str;
+        type = types.nullOr (types.listOf types.number);
         default = null;
-        example = "0.0 1.0 2.4 2.5";
+        example = [ 0.0 1.0 2.4 2.5 ];
         description = ''
-            Sets the points of the fallback acceleration function. The string must be a space-separated
-            list of floating point non-negative numbers. This only applies to the custom profile.
+            Sets the points of the fallback acceleration function. The value must be a list of
+            floating point non-negative numbers. This only applies to the custom profile.
           '';
       };
 
       accelPointsMotion = mkOption {
-        type = types.nullOr types.str;
+        type = types.nullOr (types.listOf types.number);
         default = null;
-        example = "0.0 1.0 2.4 2.5";
+        example = [ 0.0 1.0 2.4 2.5 ];
         description = ''
-            Sets the points of the (pointer) motion acceleration function. The string must be a
-            space-separated list of floating point non-negative numbers. This only applies to
-            the custom profile.
+            Sets the points of the (pointer) motion acceleration function. The value must be a
+            list of floating point non-negative numbers. This only applies to the custom profile.
           '';
       };
 
       accelPointsScroll = mkOption {
-        type = types.nullOr types.str;
+        type = types.nullOr (types.listOf types.number);
         default = null;
-        example = "0.0 1.0 2.4 2.5";
+        example = [ 0.0 1.0 2.4 2.5 ];
         description = ''
-            Sets the points of the scroll acceleration function. The string must be a space-separated
-            list of floating point non-negative numbers. This only applies to the custom profile.
+            Sets the points of the scroll acceleration function. The value must be a list of
+            floating point non-negative numbers. This only applies to the custom profile.
           '';
       };
 
       accelStepFallback = mkOption {
-        type = types.nullOr types.str;
+        type = types.nullOr types.number;
         default = null;
-        example = "0.1";
+        example = 0.1;
         description = ''
             Sets the step between the points of the fallback acceleration function. When a step of
             0.0 is provided, libinput's Fallback acceleration function is used. This only applies
@@ -89,9 +88,9 @@ let cfg = config.services.libinput;
       };
 
       accelStepMotion = mkOption {
-        type = types.nullOr types.str;
+        type = types.nullOr types.number;
         default = null;
-        example = "0.1";
+        example = 0.1;
         description = ''
             Sets the step between the points of the (pointer) motion acceleration function. When a
             step of 0.0 is provided, libinput's Fallback acceleration function is used. This only
@@ -100,9 +99,9 @@ let cfg = config.services.libinput;
       };
 
       accelStepScroll = mkOption {
-        type = types.nullOr types.str;
+        type = types.nullOr types.number;
         default = null;
-        example = "0.1";
+        example = 0.1;
         description = ''
             Sets the step between the points of the scroll acceleration function. When a step of
             0.0 is provided, libinput's Fallback acceleration function is used. This only applies
@@ -273,12 +272,12 @@ let cfg = config.services.libinput;
       ${optionalString (cfg.${deviceType}.dev != null) ''MatchDevicePath "${cfg.${deviceType}.dev}"''}
       Option "AccelProfile" "${cfg.${deviceType}.accelProfile}"
       ${optionalString (cfg.${deviceType}.accelSpeed != null) ''Option "AccelSpeed" "${cfg.${deviceType}.accelSpeed}"''}
-      ${optionalString (cfg.${deviceType}.accelPointsFallback != null) ''Option "AccelPointsFallback" "${cfg.${deviceType}.accelPointsFallback}"''}
-      ${optionalString (cfg.${deviceType}.accelPointsMotion != null) ''Option "AccelPointsMotion" "${cfg.${deviceType}.accelPointsMotion}"''}
-      ${optionalString (cfg.${deviceType}.accelPointsScroll != null) ''Option "AccelPointsScroll" "${cfg.${deviceType}.accelPointsScroll}"''}
-      ${optionalString (cfg.${deviceType}.accelStepFallback != null) ''Option "AccelStepFallback" "${cfg.${deviceType}.accelStepFallback}"''}
-      ${optionalString (cfg.${deviceType}.accelStepMotion != null) ''Option "AccelStepMotion" "${cfg.${deviceType}.accelStepMotion}"''}
-      ${optionalString (cfg.${deviceType}.accelStepScroll != null) ''Option "AccelStepScroll" "${cfg.${deviceType}.accelStepScroll}"''}
+      ${optionalString (cfg.${deviceType}.accelPointsFallback != null) ''Option "AccelPointsFallback" "${toString cfg.${deviceType}.accelPointsFallback}"''}
+      ${optionalString (cfg.${deviceType}.accelPointsMotion != null) ''Option "AccelPointsMotion" "${toString cfg.${deviceType}.accelPointsMotion}"''}
+      ${optionalString (cfg.${deviceType}.accelPointsScroll != null) ''Option "AccelPointsScroll" "${toString cfg.${deviceType}.accelPointsScroll}"''}
+      ${optionalString (cfg.${deviceType}.accelStepFallback != null) ''Option "AccelStepFallback" "${toString cfg.${deviceType}.accelStepFallback}"''}
+      ${optionalString (cfg.${deviceType}.accelStepMotion != null) ''Option "AccelStepMotion" "${toString cfg.${deviceType}.accelStepMotion}"''}
+      ${optionalString (cfg.${deviceType}.accelStepScroll != null) ''Option "AccelStepScroll" "${toString cfg.${deviceType}.accelStepScroll}"''}
       ${optionalString (cfg.${deviceType}.buttonMapping != null) ''Option "ButtonMapping" "${cfg.${deviceType}.buttonMapping}"''}
       ${optionalString (cfg.${deviceType}.calibrationMatrix != null) ''Option "CalibrationMatrix" "${cfg.${deviceType}.calibrationMatrix}"''}
       ${optionalString (cfg.${deviceType}.transformationMatrix != null) ''Option "TransformationMatrix" "${cfg.${deviceType}.transformationMatrix}"''}
