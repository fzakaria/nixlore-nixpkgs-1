From: "Sepero" <Sepero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/29] Shifted let variables location
Date: Fri, 26 Apr 2024 21:49:05 +0000
Message-ID: <307074.patch.6ce18b4f9d48@nixpkgs.nixlore.dev>
In-Reply-To: <307074@nixpkgs.nixlore.dev>
References: <307074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307074/commits/6ce18b4f9d48142e98294c557b3f6db651a2cdf4
X-GitHub-Login: Sepero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/temp-throttle.nix | 62 ++++++++++++------------
 1 file changed, 30 insertions(+), 32 deletions(-)

diff --git a/nixos/modules/hardware/temp-throttle.nix b/nixos/modules/hardware/temp-throttle.nix
index d143255d2d17..9fbea10a864d 100644
--- a/nixos/modules/hardware/temp-throttle.nix
+++ b/nixos/modules/hardware/temp-throttle.nix
@@ -15,43 +15,41 @@ let
 in {
   meta.maintainers = [ lib.maintainers.Sepero ];
 
-  options = let
+  options.services.temp-throttle = let
     mkOption = lib.mkOption;
     nullOr = lib.types.nullOr;
     str = lib.types.str;
     int = lib.types.int;
   in {
-    services.temp-throttle = {
-      enable = lib.mkEnableOption "Whether to enable temp-throttle service";
-      package = lib.mkPackageOption pkgs "temp-throttle" { };
-      max_temp = mkOption {
-        type = int;
-        default = 80;
-        description = "Maximum desired temperature in Celcius";
-      };
-      interval = mkOption {
-        type = int;
-        default = 3;
-        description = "Seconds between checking temperature. Default 3";
-      };
-      temp_file = mkOption {
-        type = nullOr str;
-        default = null;
-        description =
-          "Force read CPU temperature from given file. Default auto detection";
-        example = "/sys/class/hwmon/hwmon1/device/temp1_input";
-      };
-      core = mkOption {
-        type = nullOr int;
-        default = null;
-        description =
-          "Force read frequency from given CPU Core. May be needed for big.little endian. Default 0";
-      };
-      log_file = mkOption {
-        type = nullOr str;
-        default = null;
-        description = "Log output to given file. Default stdout";
-      };
+    enable = lib.mkEnableOption "Whether to enable temp-throttle service";
+    package = lib.mkPackageOption pkgs "temp-throttle" { };
+    max_temp = mkOption {
+      type = int;
+      default = 80;
+      description = "Maximum desired temperature in Celcius";
+    };
+    interval = mkOption {
+      type = int;
+      default = 3;
+      description = "Seconds between checking temperature. Default 3";
+    };
+    temp_file = mkOption {
+      type = nullOr str;
+      default = null;
+      description =
+        "Force read CPU temperature from given file. Default auto detection";
+      example = "/sys/class/hwmon/hwmon1/device/temp1_input";
+    };
+    core = mkOption {
+      type = nullOr int;
+      default = null;
+      description =
+        "Force read frequency from given CPU Core. May be needed for big.little endian. Default 0";
+    };
+    log_file = mkOption {
+      type = nullOr str;
+      default = null;
+      description = "Log output to given file. Default stdout";
     };
   };
   config = lib.mkIf cfg.enable {
