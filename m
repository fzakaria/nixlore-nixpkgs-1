From: "bb2020" <bb2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/mbpfan: refactor
Date: Thu, 02 Jan 2025 11:57:01 +0000
Message-ID: <370207.patch.0f24eeac44b3@nixpkgs.nixlore.dev>
In-Reply-To: <370207@nixpkgs.nixlore.dev>
References: <370207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370207/commits/0f24eeac44b33c8df111bc8588d11625026cf97a
X-GitHub-Login: bb2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/mbpfan.nix | 106 ++++++++-----------------
 1 file changed, 33 insertions(+), 73 deletions(-)

diff --git a/nixos/modules/services/misc/mbpfan.nix b/nixos/modules/services/misc/mbpfan.nix
index 54981fa09d04..101fa3e9a7ef 100644
--- a/nixos/modules/services/misc/mbpfan.nix
+++ b/nixos/modules/services/misc/mbpfan.nix
@@ -4,97 +4,57 @@
   pkgs,
   ...
 }:
+
 let
   cfg = config.services.mbpfan;
   verbose = lib.optionalString cfg.verbose "v";
   format = pkgs.formats.ini { };
   cfgfile = format.generate "mbpfan.ini" cfg.settings;
-
 in
 {
-  options.services.mbpfan = {
-    enable = lib.mkEnableOption "mbpfan, fan controller daemon for Apple Macs and MacBooks";
-    package = lib.mkPackageOption pkgs "mbpfan" { };
-
-    verbose = lib.mkOption {
-      type = lib.types.bool;
-      default = false;
-      description = "If true, sets the log level to verbose.";
-    };
-
-    aggressive = lib.mkOption {
-      type = lib.types.bool;
-      default = true;
-      description = "If true, favors higher default fan speeds.";
-    };
+  options.services.mbpfan.enable = lib.mkEnableOption "mbpfan, fan controller daemon for Apple Macs and MacBooks";
+  options.services.mbpfan.verbose = lib.mkEnableOption "verbose log level";
+  options.services.mbpfan.quiet = lib.mkEnableOption "less aggressive default fan speeds";
+  options.services.mbpfan.package = lib.mkPackageOption pkgs "mbpfan" { };
 
-    settings = lib.mkOption {
-      default = { };
-      description = "INI configuration for Mbpfan.";
-      type = lib.types.submodule {
-        freeformType = format.type;
+  options.services.mbpfan.settings = lib.mkOption {
+    default = { };
+    description = "";
+    type = lib.types.submodule {
+      freeformType = format.type;
 
-        options.general.low_temp = lib.mkOption {
-          type = lib.types.int;
-          default = (if cfg.aggressive then 55 else 63);
-          defaultText = lib.literalExpression "55";
-          description = "If temperature is below this, fans will run at minimum speed.";
-        };
-        options.general.high_temp = lib.mkOption {
-          type = lib.types.int;
-          default = (if cfg.aggressive then 58 else 66);
-          defaultText = lib.literalExpression "58";
-          description = "If temperature is above this, fan speed will gradually increase.";
-        };
-        options.general.max_temp = lib.mkOption {
-          type = lib.types.int;
-          default = (if cfg.aggressive then 78 else 86);
-          defaultText = lib.literalExpression "78";
-          description = "If temperature is above this, fans will run at maximum speed.";
-        };
-        options.general.polling_interval = lib.mkOption {
-          type = lib.types.int;
-          default = 1;
-          description = "The polling interval.";
-        };
+      options.general.low_temp = lib.mkOption {
+        type = lib.types.int;
+        default = (if cfg.quiet then 63 else 55);
+        defaultText = lib.literalExpression "55";
+        description = "If temperature is below this, fans will run at minimum speed.";
+      };
+      options.general.high_temp = lib.mkOption {
+        type = lib.types.int;
+        default = (if cfg.quiet then 66 else 58);
+        defaultText = lib.literalExpression "58";
+        description = "If temperature is above this, fan speed will gradually increase.";
+      };
+      options.general.max_temp = lib.mkOption {
+        type = lib.types.int;
+        default = (if cfg.quiet then 86 else 78);
+        defaultText = lib.literalExpression "78";
+        description = "If temperature is above this, fans will run at maximum speed.";
+      };
+      options.general.polling_interval = lib.mkOption {
+        type = lib.types.int;
+        default = 1;
+        description = "";
       };
     };
   };
 
-  imports = [
-    (lib.mkRenamedOptionModule
-      [ "services" "mbpfan" "pollingInterval" ]
-      [ "services" "mbpfan" "settings" "general" "polling_interval" ]
-    )
-    (lib.mkRenamedOptionModule
-      [ "services" "mbpfan" "maxTemp" ]
-      [ "services" "mbpfan" "settings" "general" "max_temp" ]
-    )
-    (lib.mkRenamedOptionModule
-      [ "services" "mbpfan" "lowTemp" ]
-      [ "services" "mbpfan" "settings" "general" "low_temp" ]
-    )
-    (lib.mkRenamedOptionModule
-      [ "services" "mbpfan" "highTemp" ]
-      [ "services" "mbpfan" "settings" "general" "high_temp" ]
-    )
-    (lib.mkRenamedOptionModule
-      [ "services" "mbpfan" "minFanSpeed" ]
-      [ "services" "mbpfan" "settings" "general" "min_fan1_speed" ]
-    )
-    (lib.mkRenamedOptionModule
-      [ "services" "mbpfan" "maxFanSpeed" ]
-      [ "services" "mbpfan" "settings" "general" "max_fan1_speed" ]
-    )
-  ];
-
   config = lib.mkIf cfg.enable {
+    environment.etc."mbpfan.conf".source = cfgfile;
     boot.kernelModules = [
       "coretemp"
       "applesmc"
     ];
-    environment.systemPackages = [ cfg.package ];
-    environment.etc."mbpfan.conf".source = cfgfile;
 
     systemd.services.mbpfan = {
       description = "A fan manager daemon for MacBook Pro";
