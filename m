From: "PassiveLemon" <lemonl3mn@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/monado: refactor
Date: Thu, 28 Mar 2024 21:00:58 +0000
Message-ID: <299841.patch.15837e64e921@nixpkgs.nixlore.dev>
In-Reply-To: <299841@nixpkgs.nixlore.dev>
References: <299841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299841/commits/15837e64e921591e77c2d85fc2f52cd4955c3679
X-GitHub-Login: PassiveLemon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/hardware/monado.nix | 62 +++++++++-------------
 1 file changed, 26 insertions(+), 36 deletions(-)

diff --git a/nixos/modules/services/hardware/monado.nix b/nixos/modules/services/hardware/monado.nix
index 9f9c6c39a0b4..dae6ac4f8bc2 100644
--- a/nixos/modules/services/hardware/monado.nix
+++ b/nixos/modules/services/hardware/monado.nix
@@ -4,10 +4,8 @@
 , ...
 }:
 let
-  inherit (lib) mkDefault mkEnableOption mkIf mkOption mkPackageOption types;
-
+  inherit (lib) mkAliasOptionModule mkDefault mkEnableOption mkIf mkOption mkPackageOption types;
   cfg = config.services.monado;
-
 in
 {
   options.services.monado = {
@@ -15,22 +13,20 @@ in
 
     package = mkPackageOption pkgs "monado" { };
 
-    defaultRuntime = mkOption {
-      type = types.bool;
-      description = ''
-        Whether to enable Monado as the default OpenXR runtime on the system.
+    defaultRuntime = mkEnableOption ''
+        WiVRn Monado as the default OpenXR runtime on the system. The config can be found at `/etc/xdg/openxr/1/active_runtime.json`.
 
         Note that applications can bypass this option by setting an active
-        runtime in a writable XDG_CONFIG_DIRS location like `~/.config`.
-      '';
-      default = false;
-      example = true;
-    };
+        runtime in a writable XDG_CONFIG_DIRS location like `~/.config`
+      '' // { default = true; };
 
-    highPriority = mkEnableOption "high priority capability for monado-service"
-      // mkOption { default = true; };
+    highPriority = mkEnableOption "high priority capability for monado-service" // mkOption { default = true; };
   };
 
+  imports = [
+    (mkAliasOptionModule ["services" "monado" "environment"] ["systemd" "user" "services" "monado" "environment"])
+  ];
+
   config = mkIf cfg.enable {
     security.wrappers."monado-service" = mkIf cfg.highPriority {
       setuid = false;
@@ -41,24 +37,12 @@ in
       source = lib.getExe' cfg.package "monado-service";
     };
 
-    services.udev.packages = with pkgs; [ xr-hardware ];
-
     systemd.user = {
       services.monado = {
         description = "Monado XR runtime service module";
         requires = [ "monado.socket" ];
         conflicts = [ "monado-dev.service" ];
-
         unitConfig.ConditionUser = "!root";
-
-        environment = {
-          # Default options
-          # https://gitlab.freedesktop.org/monado/monado/-/blob/4548e1738591d0904f8db4df8ede652ece889a76/src/xrt/targets/service/monado.in.service#L12
-          XRT_COMPOSITOR_LOG = mkDefault "debug";
-          XRT_PRINT_OPTIONS = mkDefault "on";
-          IPC_EXIT_ON_DISCONNECT = mkDefault "off";
-        };
-
         serviceConfig = {
           ExecStart =
             if cfg.highPriority
@@ -66,35 +50,41 @@ in
             else lib.getExe' cfg.package "monado-service";
           Restart = "no";
         };
-
         restartTriggers = [ cfg.package ];
       };
 
       sockets.monado = {
         description = "Monado XR service module connection socket";
         conflicts = [ "monado-dev.service" ];
-
         unitConfig.ConditionUser = "!root";
-
         socketConfig = {
           ListenStream = "%t/monado_comp_ipc";
           RemoveOnStop = true;
-
           # If Monado crashes while starting up, we want to close incoming OpenXR connections
           FlushPending = true;
         };
-
         restartTriggers = [ cfg.package ];
-
         wantedBy = [ "sockets.target" ];
       };
     };
 
-    environment.systemPackages = [ cfg.package ];
-    environment.pathsToLink = [ "/share/openxr" ];
+    services = {
+      monado.environment = {
+        # Default options
+        # https://gitlab.freedesktop.org/monado/monado/-/blob/4548e1738591d0904f8db4df8ede652ece889a76/src/xrt/targets/service/monado.in.service#L12
+        XRT_COMPOSITOR_LOG = mkDefault "debug";
+        XRT_PRINT_OPTIONS = mkDefault "on";
+        IPC_EXIT_ON_DISCONNECT = mkDefault "off";
+      };
+      udev.packages = with pkgs; [ xr-hardware ];
+    };
 
-    environment.etc."xdg/openxr/1/active_runtime.json" = mkIf cfg.defaultRuntime {
-      source = "${cfg.package}/share/openxr/1/openxr_monado.json";
+    environment = {
+      systemPackages = [ cfg.package ];
+      pathsToLink = [ "/share/openxr" ];
+      etc."xdg/openxr/1/active_runtime.json" = mkIf cfg.defaultRuntime {
+        source = "${cfg.package}/share/openxr/1/openxr_monado.json";
+      };
     };
   };
 
