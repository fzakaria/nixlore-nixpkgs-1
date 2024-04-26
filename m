From: "Sepero" <Sepero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/29] builtins function to pkgs function
Date: Fri, 26 Apr 2024 21:49:08 +0000
Message-ID: <307074.patch.a04b836b6ee7@nixpkgs.nixlore.dev>
In-Reply-To: <307074@nixpkgs.nixlore.dev>
References: <307074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307074/commits/a04b836b6ee7e5c94e2607cf91c36d2ae536604c
X-GitHub-Login: Sepero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/temp-throttle.nix | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/hardware/temp-throttle.nix b/nixos/modules/hardware/temp-throttle.nix
index 9fbea10a864d..91a97e732d92 100644
--- a/nixos/modules/hardware/temp-throttle.nix
+++ b/nixos/modules/hardware/temp-throttle.nix
@@ -2,7 +2,7 @@
 
 let
   cfg = config.services.temp-throttle;
-  configFile = builtins.toFile "temp-throttle.conf" (''
+  configFile = pkgs.writeText "temp-throttle.conf" (''
     MAX_TEMP=${toString cfg.max_temp}
     INTERVAL=${toString cfg.interval}
   '' + lib.optionalString (cfg.temp_file != null) ''
@@ -20,16 +20,19 @@ in {
     nullOr = lib.types.nullOr;
     str = lib.types.str;
     int = lib.types.int;
+    uint = lib.types.ints.unsigned;
   in {
     enable = lib.mkEnableOption "Whether to enable temp-throttle service";
     package = lib.mkPackageOption pkgs "temp-throttle" { };
     max_temp = mkOption {
-      type = int;
+      type = uint;
+#      type = int;
       default = 80;
       description = "Maximum desired temperature in Celcius";
     };
     interval = mkOption {
-      type = int;
+      type = uint;
+#      type = int;
       default = 3;
       description = "Seconds between checking temperature. Default 3";
     };
@@ -41,8 +44,9 @@ in {
       example = "/sys/class/hwmon/hwmon1/device/temp1_input";
     };
     core = mkOption {
-      type = nullOr int;
-      default = null;
+      type = uint;
+#      type = nullOr int;
+      default = 0;
       description =
         "Force read frequency from given CPU Core. May be needed for big.little endian. Default 0";
     };
