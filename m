From: "Sepero" <Sepero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/29] fixes for module
Date: Fri, 26 Apr 2024 21:48:53 +0000
Message-ID: <307074.patch.384773eefb33@nixpkgs.nixlore.dev>
In-Reply-To: <307074@nixpkgs.nixlore.dev>
References: <307074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307074/commits/384773eefb33aeca6e9d659881c5906788cd38c7
X-GitHub-Login: Sepero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/temp-throttle.nix | 27 +++++++++++++++---------
 1 file changed, 17 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/hardware/temp-throttle.nix b/nixos/modules/hardware/temp-throttle.nix
index 674ae755cf0b..13159b0f0044 100644
--- a/nixos/modules/hardware/temp-throttle.nix
+++ b/nixos/modules/hardware/temp-throttle.nix
@@ -2,22 +2,29 @@
 
 let
   cfg = config.services.temp-throttle;
-  configFile = with builtins;
-    "MAX_TEMP=" + toString cfg.max_temp + "\n" +
-    (if cfg.interval  != null then "INTERVAL="  + toString cfg.interval + "\n" else "") +
-    (if cfg.temp_file != null then "TEMP_FILE=" + cfg.interval          + "\n" else "") +
-    (if cfg.core      != null then "CORE="      + toString cfg.core     + "\n" else "") +
-    (if cfg.log_file  != null then "LOG_FILE="  + cfg.interval          + "\n" else "")
+  configFile = let toString = builtins.toString; in
+    "MAX_TEMP=${toString cfg.max_temp}\n" +
+    lib.optionalString (cfg.interval  != null) "INTERVAL=${toString cfg.interval}\n" +
+    lib.optionalString (cfg.temp_file != null) "TEMP_FILE=${cfg.temp_file}\n" +
+    lib.optionalString (cfg.core      != null) "CORE=${toString cfg.core}\n" +
+    lib.optionalString (cfg.log_file  != null) "LOG_FILE=${cfg.log_file}\n"
   ;
 in
 {
-  options = with lib; with lib.types; {
+  options = 
+  let
+    mkOption = lib.mkOption;
+    nullOr = lib.types.nullOr;
+    str = lib.types.str;
+    int = lib.types.int;
+  in
+  {
     services.temp-throttle = {
-      enable = mkEnableOption "Whether to enable temp-throttle service";
+      enable = lib.mkEnableOption "Whether to enable temp-throttle service";
       package = mkOption {
-        type = package;
+        type = lib.types.package;
         default = pkgs.temp-throttle;
-        defaultText = literalExpression "pkgs.temp-throttle";
+        defaultText = lib.literalExpression "pkgs.temp-throttle";
       };
       max_temp = mkOption {
         type = int;
