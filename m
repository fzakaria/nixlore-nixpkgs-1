From: "Ronny Chevalier" <ronny@chevalier.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/immich: enable more systemd sandboxing features for the services
Date: Sat, 07 Feb 2026 18:31:12 +0000
Message-ID: <488057.patch.3162d97497fc@nixpkgs.nixlore.dev>
In-Reply-To: <488057@nixpkgs.nixlore.dev>
References: <488057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488057/commits/3162d97497fc21a417c40b9481b55fb5873ba1f3
X-GitHub-Login: ronnychevalier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Immich should only have write access to its media files.
- Users can specify additional library paths using an option.
- Immich services can have a more restricted set of system calls.
- immich-server does not require /proc access

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 .../manual/release-notes/rl-2705.section.md   |  5 ++
 nixos/modules/services/web-apps/immich.nix    | 47 +++++++++++++++++++
 2 files changed, 52 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index f5dfe90c7fbb..6475fa57bfeb 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -33,6 +33,11 @@
   - Values other than booleans, ints, strings, paths or packages will be rejected.
   - `null` values now unset the value instead of producing an empty string.
 
+- `services.immich` is now started with additional systemd sandboxing options.
+  By default, write access to {option}`services.immich.mediaLocation` is
+  allowed. To allow writing to external libraries, use
+  {option}`services.immich.additionalExternalLibraryLocations`.
+
 - `shellhub-agent` was updated to 0.32.0. The agent now refuses a plain `http://` value for [](#opt-services.shellhub-agent.server) on a host that is not loopback. To keep a plain HTTP server, set `systemd.services.shellhub-agent.environment.SHELLHUB_ALLOW_INSECURE_SERVER = "true"`. SFTP for accounts with a restricted shell (for example `nologin` or `git-shell`) now needs `SHELLHUB_SFTP_ALLOW_RESTRICTED_SHELLS = "true"` in the same place.
 
 ## Other Notable Changes {#sec-release-27.05-notable-changes}
diff --git a/nixos/modules/services/web-apps/immich.nix b/nixos/modules/services/web-apps/immich.nix
index 67d0be54b965..a3be50b88d82 100644
--- a/nixos/modules/services/web-apps/immich.nix
+++ b/nixos/modules/services/web-apps/immich.nix
@@ -26,6 +26,7 @@ let
     PrivateTmp = true;
     PrivateDevices = cfg.accelerationDevices == [ ];
     DeviceAllow = mkIf (cfg.accelerationDevices != null) cfg.accelerationDevices;
+    LockPersonality = true;
     PrivateMounts = true;
     ProtectClock = true;
     ProtectControlGroups = true;
@@ -34,6 +35,8 @@ let
     ProtectKernelLogs = true;
     ProtectKernelModules = true;
     ProtectKernelTunables = true;
+    ProtectSystem = "strict";
+    RemoveIPC = true;
     RestrictAddressFamilies = [
       "AF_INET"
       "AF_INET6"
@@ -42,6 +45,11 @@ let
     RestrictNamespaces = true;
     RestrictRealtime = true;
     RestrictSUIDSGID = true;
+    SystemCallFilter = [
+      "@system-service"
+      "~@privileged"
+    ];
+    SystemCallArchitectures = "native";
     UMask = "0077";
   };
   inherit (lib)
@@ -49,6 +57,8 @@ let
     mkIf
     mkOption
     mkEnableOption
+    optionals
+    versionOlder
     ;
 
   immichPostgresExtensions = [
@@ -132,6 +142,31 @@ in
       default = "/var/lib/immich";
       description = "Directory used to store media files. If it is not the default, the directory has to be created manually such that the immich user is able to read and write to it.";
     };
+    additionalExternalLibraryLocations = mkOption {
+      type = with types; nullOr (listOf path);
+      default = if versionOlder config.system.stateVersion "27.05" then null else [ ];
+      defaultText = ''
+        null if system.stateVersion < 27.05
+        [] otherwise
+      '';
+      example = [
+        "/media/immich/external-library"
+      ];
+      description = ''
+        List of additional paths to be used for external libraries within
+        Immich. This will add those paths to systemd's ReadWritePaths field,
+        allowing Immich to actually access these paths.
+
+        This option does not provision these external libraries in Immich
+        itself.
+
+        For systems with {option}`system.stateVersion` older than 27.05 this
+        option defaults to null and will raise a warning about the new
+        behavior. To surpress the warning the value can be set to `[]` if no
+        external libraries are used. Otherwise it should be set to a list of
+        paths for each external library.
+      '';
+    };
     environment = mkOption {
       type = types.submodule { freeformType = types.attrsOf types.str; };
       default = { };
@@ -363,6 +398,10 @@ in
       }
     ];
 
+    warnings = mkIf (cfg.additionalExternalLibraryLocations == null) [
+      "services.immich.additionalExternalLibraryLocations is not set. If you configured external libraries in Immich, they might not be accessible anymore unless you configure this option. To surpress this warning, set its value to []."
+    ];
+
     services.postgresql = mkIf cfg.database.enable {
       enable = true;
       ensureDatabases = mkIf cfg.database.createDB [ cfg.database.name ];
@@ -481,6 +520,14 @@ in
         SupplementaryGroups = mkIf (cfg.redis.enable && isRedisUnixSocket) [
           config.services.redis.servers.immich.group
         ];
+        ProtectProc = "invisible";
+        ProcSubset = "pid";
+        ReadWritePaths = [
+          cfg.mediaLocation
+        ]
+        ++ optionals (
+          cfg.additionalExternalLibraryLocations != null
+        ) cfg.additionalExternalLibraryLocations;
       };
     };
 
