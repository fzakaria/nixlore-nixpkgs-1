From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 48/49] nixos/services.timesyncd: remove `with lib;`
Date: Mon, 30 Dec 2024 15:16:29 +0000
Message-ID: <369420.patch.c86f6df275ca@nixpkgs.nixlore.dev>
In-Reply-To: <369420@nixpkgs.nixlore.dev>
References: <369420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369420/commits/c86f6df275cafb3549d1434565ce543403977eac
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/timesyncd.nix | 29 +++++++++++--------------
 1 file changed, 13 insertions(+), 16 deletions(-)

diff --git a/nixos/modules/system/boot/timesyncd.nix b/nixos/modules/system/boot/timesyncd.nix
index a2a544bf9829..9bd0dfb65a3f 100644
--- a/nixos/modules/system/boot/timesyncd.nix
+++ b/nixos/modules/system/boot/timesyncd.nix
@@ -1,7 +1,4 @@
 { config, lib, ... }:
-
-with lib;
-
 let
   cfg = config.services.timesyncd;
 in
@@ -9,16 +6,16 @@ in
 
   options = {
 
-    services.timesyncd = with types; {
-      enable = mkOption {
+    services.timesyncd = with lib.types; {
+      enable = lib.mkOption {
         default = !config.boot.isContainer;
-        defaultText = literalExpression "!config.boot.isContainer";
+        defaultText = lib.literalExpression "!config.boot.isContainer";
         type = bool;
         description = ''
           Enables the systemd NTP client daemon.
         '';
       };
-      servers = mkOption {
+      servers = lib.mkOption {
         default = null;
         type = nullOr (listOf str);
         description = ''
@@ -31,9 +28,9 @@ in
           See man:timesyncd.conf(5) for details.
         '';
       };
-      fallbackServers = mkOption {
+      fallbackServers = lib.mkOption {
         default = config.networking.timeServers;
-        defaultText = literalExpression "config.networking.timeServers";
+        defaultText = lib.literalExpression "config.networking.timeServers";
         type = nullOr (listOf str);
         description = ''
           The set of fallback NTP servers from which to synchronise.
@@ -45,7 +42,7 @@ in
           See man:timesyncd.conf(5) for details.
         '';
       };
-      extraConfig = mkOption {
+      extraConfig = lib.mkOption {
         default = "";
         type = lines;
         example = ''
@@ -60,7 +57,7 @@ in
     };
   };
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
 
     systemd.additionalUpstreamSystemUnits = [ "systemd-timesyncd.service" ];
 
@@ -91,7 +88,7 @@ in
           # workaround an issue of systemd-timesyncd not starting due to upstream systemd reverting their dynamic users changes
           #  - https://github.com/NixOS/nixpkgs/pull/61321#issuecomment-492423742
           #  - https://github.com/systemd/systemd/issues/12131
-          (lib.optionalString (versionOlder config.system.stateVersion "19.09") ''
+          (lib.optionalString (lib.versionOlder config.system.stateVersion "19.09") ''
             if [ -L /var/lib/systemd/timesync ]; then
               rm /var/lib/systemd/timesync
               mv /var/lib/private/systemd/timesync /var/lib/systemd/timesync
@@ -104,11 +101,11 @@ in
       ''
         [Time]
       ''
-      + optionalString (cfg.servers != null) ''
-        NTP=${concatStringsSep " " cfg.servers}
+      + lib.optionalString (cfg.servers != null) ''
+        NTP=${lib.concatStringsSep " " cfg.servers}
       ''
-      + optionalString (cfg.fallbackServers != null) ''
-        FallbackNTP=${concatStringsSep " " cfg.fallbackServers}
+      + lib.optionalString (cfg.fallbackServers != null) ''
+        FallbackNTP=${lib.concatStringsSep " " cfg.fallbackServers}
       ''
       + cfg.extraConfig;
 
