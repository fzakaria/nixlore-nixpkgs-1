From: "Sepero" <Sepero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/29] Rework configFile
Date: Fri, 26 Apr 2024 21:49:03 +0000
Message-ID: <307074.patch.2b5cba5df915@nixpkgs.nixlore.dev>
In-Reply-To: <307074@nixpkgs.nixlore.dev>
References: <307074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307074/commits/2b5cba5df915a769025bc85bde252225df809582
X-GitHub-Login: Sepero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/temp-throttle.nix | 22 ++++++++--------------
 1 file changed, 8 insertions(+), 14 deletions(-)

diff --git a/nixos/modules/hardware/temp-throttle.nix b/nixos/modules/hardware/temp-throttle.nix
index 9dea2eaf30e8..2f25b64a96b7 100644
--- a/nixos/modules/hardware/temp-throttle.nix
+++ b/nixos/modules/hardware/temp-throttle.nix
@@ -3,9 +3,8 @@
 let
   cfg = config.services.temp-throttle;
   configFile = let toString = builtins.toString;
-  in ''
+  in builtins.toFile "temp-throttle.conf" (''
     MAX_TEMP=${toString cfg.max_temp}
-  '' + lib.optionalString (cfg.interval != null) ''
     INTERVAL=${toString cfg.interval}
   '' + lib.optionalString (cfg.temp_file != null) ''
     TEMP_FILE=${cfg.temp_file}
@@ -13,8 +12,10 @@ let
     CORE=${toString cfg.core}
   '' + lib.optionalString (cfg.log_file != null) ''
     LOG_FILE=${cfg.log_file}
-  '';
+  '');
 in {
+  meta.maintainers = [ lib.maintainers.Sepero ];
+
   options = let
     mkOption = lib.mkOption;
     nullOr = lib.types.nullOr;
@@ -23,18 +24,14 @@ in {
   in {
     services.temp-throttle = {
       enable = lib.mkEnableOption "Whether to enable temp-throttle service";
-      package = mkOption {
-        type = lib.types.package;
-        default = pkgs.temp-throttle;
-        defaultText = lib.literalExpression "pkgs.temp-throttle";
-      };
+      package = lib.mkPackageOption pkgs "temp-throttle" { };
       max_temp = mkOption {
         type = int;
         default = 80;
         description = "Maximum desired temperature in Celcius";
       };
       interval = mkOption {
-        type = nullOr int;
+        type = int;
         default = 3;
         description = "Seconds between checking temperature. Default 3";
       };
@@ -63,11 +60,8 @@ in {
       description =
         "Linux shell script for throttling system CPU frequency based on a desired maximum temperature";
       wantedBy = [ "basic.target" ];
-      serviceConfig = with builtins; {
-        ExecStart = "${cfg.package}/bin/temp-throttle -c "
-          + toFile "temp-throttle.conf" configFile;
-        Type = "simple";
-      };
+      serviceConfig.ExecStart =
+        "${cfg.package}/bin/temp-throttle -c ${configFile}";
     };
   };
 }
