From: =?utf-8?q?Fabian_M=C3=B6ller?= <fabianm88@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/containers: Reload container service when possible
Date: Tue, 30 Apr 2024 08:28:51 +0000
Message-ID: <307951.patch.981510986c47@nixpkgs.nixlore.dev>
In-Reply-To: <307951@nixpkgs.nixlore.dev>
References: <307951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307951/commits/981510986c47e49f9d7696b7ec2e9943bff7c6e8
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By removing the container `path` from all service attributes, which cause a
restart during a `switch-to-configuration`, the container service can be
reloaded (using `switch-to-configuration test`) when only the system `path`
changes.

The separation is achieved by introducing a new configuration file, which
contains all the settings that don't affect the host or the container setup
process.
---
 .../virtualisation/nixos-containers.nix       | 29 +++++++++++++++----
 1 file changed, 23 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/virtualisation/nixos-containers.nix b/nixos/modules/virtualisation/nixos-containers.nix
index 8892f2f15464..b6cb72e73245 100644
--- a/nixos/modules/virtualisation/nixos-containers.nix
+++ b/nixos/modules/virtualisation/nixos-containers.nix
@@ -260,7 +260,10 @@ let
 
     SyslogIdentifier = "container %i";
 
-    EnvironmentFile = "-${configurationDirectory}/%i.conf";
+    EnvironmentFile = [
+      "-${configurationDirectory}/%i.conf"
+      "-${configurationDirectory}/%i.system"
+    ];
 
     Type = "notify";
 
@@ -661,6 +664,9 @@ in
               description = ''
                 Whether the container should be restarted during a NixOS
                 configuration switch if its definition has changed.
+
+                If only the container {option}`path` is changed, the container
+                is reloaded instead, to activate the new configuration.
               '';
             };
 
@@ -844,10 +850,14 @@ in
                 wantedBy = [ "machines.target" ];
                 wants = [ "network.target" ];
                 after = [ "network.target" ];
+                # restart container if any of the host side settings change
                 restartTriggers = [
-                  containerConfig.path
                   config.environment.etc."${configurationDirectoryName}/${name}.conf".source
                 ];
+                # perform a reload when only the container content changes
+                reloadTriggers = [
+                  config.environment.etc."${configurationDirectoryName}/${name}.system".source
+                ];
                 restartIfChanged = containerConfig.restartIfChanged;
               }
             )
@@ -857,12 +867,12 @@ in
       # Generate a configuration file in /etc/nixos-containers for each
       # container so that container@.target can get the container
       # configuration.
-      environment.etc =
-        let mkPortStr = p: p.protocol + ":" + (toString p.hostPort) + ":" + (if p.containerPort == null then toString p.hostPort else toString p.containerPort);
+      environment.etc = mkMerge [
+        # file containing settings which influence the container setup or host configuration.
+        (let mkPortStr = p: p.protocol + ":" + (toString p.hostPort) + ":" + (if p.containerPort == null then toString p.hostPort else toString p.containerPort);
         in mapAttrs' (name: cfg: nameValuePair "${configurationDirectoryName}/${name}.conf"
         { text =
             ''
-              SYSTEM_PATH=${cfg.path}
               ${optionalString cfg.privateNetwork ''
                 PRIVATE_NETWORK=1
                 ${optionalString (cfg.hostBridge != null) ''
@@ -893,7 +903,14 @@ in
                 optionalString (cfg.extraFlags != [])
                   (" " + concatStringsSep " " cfg.extraFlags)}"
             '';
-        }) config.containers;
+        }) config.containers)
+        # file containing settings which influence container interal state (they dont affect the host).
+        (mapAttrs' (name: cfg: nameValuePair "${configurationDirectoryName}/${name}.system"
+        { text = ''
+            SYSTEM_PATH=${cfg.path}
+          '';
+        }) config.containers)
+      ];
 
       # Generate /etc/hosts entries for the containers.
       networking.extraHosts = concatStrings (mapAttrsToList (name: cfg: optionalString (cfg.localAddress != null)
