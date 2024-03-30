From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/monado: refactor
Date: Sat, 30 Mar 2024 20:29:42 +0000
Message-ID: <299841.rc1545492778@nixpkgs.nixlore.dev>
In-Reply-To: <299841.rc1544353350@nixpkgs.nixlore.dev>
References: <299841@nixpkgs.nixlore.dev> <299841.rc1544353350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299841#discussion_r1545492778
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/monado.nix b/nixos/modules/services/hardware/monado.nix
> @@ -51,12 +63,10 @@ in
> [...]
> -          XRT_COMPOSITOR_LOG = mkDefault "debug";
> -          XRT_PRINT_OPTIONS = mkDefault "on";
> -          IPC_EXIT_ON_DISCONNECT = mkDefault "off";
> +        environment = cfg.environment // {
> +          XRT_COMPOSITOR_LOG = if builtins.hasAttr "XRT_COMPOSITOR_LOG" cfg.environment then cfg.environment.XRT_COMPOSITOR_LOG else "debug";
> +          XRT_PRINT_OPTIONS = if builtins.hasAttr "XRT_PRINT_OPTIONS" cfg.environment then cfg.environment.XRT_PRINT_OPTIONS else "on";
> +          IPC_EXIT_ON_DISCONNECT = if builtins.hasAttr "IPC_EXIT_ON_DISCONNECT" cfg.environment then cfg.environment.IPC_EXIT_ON_DISCONNECT else "off";
>          };

Example diff:

```diff
diff --git a/nixos/modules/services/hardware/monado.nix b/nixos/modules/services/hardware/monado.nix
index 0fb368814d2b..6384df84294e 100644
--- a/nixos/modules/services/hardware/monado.nix
+++ b/nixos/modules/services/hardware/monado.nix
@@ -4,10 +4,9 @@
 , ...
 }:
 let
-  inherit (lib) mkDefault mkEnableOption mkIf mkOption mkPackageOption mdDoc types;
+  inherit (lib) mkAliasOptionModule mkDefault mkEnableOption mkIf mkOption mkPackageOption types;
 
   cfg = config.services.monado;
-
 in
 {
   options.services.monado = {
@@ -29,21 +28,19 @@ in
 
     highPriority = mkEnableOption "high priority capability for monado-service"
       // mkOption { default = true; };
-
-    environment = mkOption {
-      type = with types; attrsOf (nullOr (oneOf [ str path package ]));
-      description = mdDoc "Environment variables passed to Monado.";
-      # Default options
-      # https://gitlab.freedesktop.org/monado/monado/-/blob/4548e1738591d0904f8db4df8ede652ece889a76/src/xrt/targets/service/monado.in.service#L12
-      default = {
-        XRT_COMPOSITOR_LOG = "debug";
-        XRT_PRINT_OPTIONS = "on";
-        IPC_EXIT_ON_DISCONNECT = "off";
-      };
-    };
   };
 
+  imports = [
+    (mkAliasOptionModule ["services" "monado" "environment"] ["systemd" "user" "services" "monado" "environment"])
+  ];
+
   config = mkIf cfg.enable {
+    services.monado.environment = {
+      XRT_COMPOSITOR_LOG = mkDefault "debug";
+      XRT_PRINT_OPTIONS = mkDefault "on";
+      IPC_EXIT_ON_DISCONNECT = mkDefault "off";
+    };
+
     security.wrappers."monado-service" = mkIf cfg.highPriority {
       setuid = false;
       owner = "root";
@@ -63,12 +60,6 @@ in
 
         unitConfig.ConditionUser = "!root";
 
-        environment = {
-          XRT_COMPOSITOR_LOG = "debug";
-          XRT_PRINT_OPTIONS = "on";
-          IPC_EXIT_ON_DISCONNECT = "off";
-        } // cfg.environment;
-
         serviceConfig = {
           ExecStart =
             if cfg.highPriority
```
