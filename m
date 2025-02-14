From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/moonraker: allow configuring analysis
Date: Fri, 14 Feb 2025 14:24:22 +0000
Message-ID: <382068.patch.550696628ccf@nixpkgs.nixlore.dev>
In-Reply-To: <382068@nixpkgs.nixlore.dev>
References: <382068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382068/commits/550696628ccffb598c7cec6491717b0eebe82ed9
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/moonraker.nix | 28 +++++++++++++++++------
 1 file changed, 21 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/services/misc/moonraker.nix b/nixos/modules/services/misc/moonraker.nix
index 620eb71bd74f..43d46a690915 100644
--- a/nixos/modules/services/misc/moonraker.nix
+++ b/nixos/modules/services/misc/moonraker.nix
@@ -110,6 +110,8 @@ in
           for details on what clients are able to do.
         '';
       };
+
+      analysis.enable = lib.mkEnableOption "Runtime analysis with klipper-estimator";
     };
   };
 
@@ -170,9 +172,15 @@ in
       in
       format.generate "moonraker.cfg" fullConfig;
 
-    systemd.tmpfiles.rules = [
-      "d '${cfg.stateDir}' - ${cfg.user} ${cfg.group} - -"
-    ] ++ lib.optional (cfg.configDir != null) "d '${cfg.configDir}' - ${cfg.user} ${cfg.group} - -";
+    systemd.tmpfiles.rules =
+      [
+        "d '${cfg.stateDir}' - ${cfg.user} ${cfg.group} - -"
+      ]
+      ++ lib.optional (cfg.configDir != null) "d '${cfg.configDir}' - ${cfg.user} ${cfg.group} - -"
+      ++ lib.optionals cfg.analysis.enable [
+        "d '${cfg.stateDir}/tools/klipper_estimator' - ${cfg.user} ${cfg.group} - -"
+        "L+ '${cfg.stateDir}/tools/klipper_estimator/klipper_estimator_linux' - - - - ${lib.getExe pkgs.klipper-estimator}"
+      ];
 
     systemd.services.moonraker = {
       description = "Moonraker, an API web server for Klipper";
@@ -206,10 +214,16 @@ in
       };
     };
 
-    # set this to false, otherwise we'll get a warning indicating that `/etc/klipper.cfg`
-    # is not located in the moonraker config directory.
-    services.moonraker.settings = lib.mkIf (!config.services.klipper.mutableConfig) {
-      file_manager.check_klipper_config_path = false;
+    services.moonraker.settings = {
+      # set this to false, otherwise we'll get a warning indicating that `/etc/klipper.cfg`
+      # is not located in the moonraker config directory.
+      file_manager.check_klipper_config_path = lib.mkIf (!config.services.klipper.mutableConfig) false;
+
+      # enable analysis with our own klipper-estimator, disable updating it
+      analysis = lib.mkIf (cfg.analysis.enable) {
+        platform = "linux";
+        enable_estimator_updates = false;
+      };
     };
 
     security.polkit.extraConfig = lib.optionalString cfg.allowSystemControl ''
