From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] nixos/signald: drop
Date: Sun, 18 May 2025 19:45:46 +0000
Message-ID: <408483.patch.ed59c106c753@nixpkgs.nixlore.dev>
In-Reply-To: <408483@nixpkgs.nixlore.dev>
References: <408483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408483/commits/ed59c106c753000955ea01b85f3c35b631442476
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9958792cae52b1b607157697bedc0f4ddbf42b12)
---
 nixos/modules/module-list.nix           |   1 -
 nixos/modules/rename.nix                |   4 +
 nixos/modules/services/misc/signald.nix | 116 ------------------------
 3 files changed, 4 insertions(+), 117 deletions(-)
 delete mode 100644 nixos/modules/services/misc/signald.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 773022fb1373..983aa16c9557 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -903,7 +903,6 @@
   ./services/misc/servarr/whisparr.nix
   ./services/misc/serviio.nix
   ./services/misc/sickbeard.nix
-  ./services/misc/signald.nix
   ./services/misc/siproxd.nix
   ./services/misc/snapper.nix
   ./services/misc/soft-serve.nix
diff --git a/nixos/modules/rename.nix b/nixos/modules/rename.nix
index 94cf7428e09d..bd2036e194b8 100644
--- a/nixos/modules/rename.nix
+++ b/nixos/modules/rename.nix
@@ -318,6 +318,10 @@ in
       The conduwuit project has been discontinued by upstream.
       See https://github.com/NixOS/nixpkgs/pull/397902 for more information.
     '')
+    (mkRemovedOptionModule [ "services" "signald" ] ''
+      The signald project is unmaintained and has long been incompatible with the
+      official Signal servers.
+    '')
 
     # Do NOT add any option renames here, see top of the file
   ];
diff --git a/nixos/modules/services/misc/signald.nix b/nixos/modules/services/misc/signald.nix
deleted file mode 100644
index 90b184401917..000000000000
--- a/nixos/modules/services/misc/signald.nix
+++ /dev/null
@@ -1,116 +0,0 @@
-{
-  config,
-  lib,
-  pkgs,
-  ...
-}:
-let
-  cfg = config.services.signald;
-  dataDir = "/var/lib/signald";
-  defaultUser = "signald";
-in
-{
-  options.services.signald = {
-    enable = lib.mkEnableOption "signald, the unofficial daemon for interacting with Signal";
-
-    user = lib.mkOption {
-      type = lib.types.str;
-      default = defaultUser;
-      description = "User under which signald runs.";
-    };
-
-    group = lib.mkOption {
-      type = lib.types.str;
-      default = defaultUser;
-      description = "Group under which signald runs.";
-    };
-
-    socketPath = lib.mkOption {
-      type = lib.types.str;
-      default = "/run/signald/signald.sock";
-      description = "Path to the signald socket";
-    };
-  };
-
-  config = lib.mkIf cfg.enable {
-    users.users = lib.optionalAttrs (cfg.user == defaultUser) {
-      ${defaultUser} = {
-        group = cfg.group;
-        isSystemUser = true;
-      };
-    };
-
-    users.groups = lib.optionalAttrs (cfg.group == defaultUser) {
-      ${defaultUser} = { };
-    };
-
-    systemd.services.signald = {
-      description = "A daemon for interacting with the Signal Private Messenger";
-      wants = [ "network.target" ];
-      wantedBy = [ "multi-user.target" ];
-      after = [ "network.target" ];
-
-      serviceConfig = {
-        User = cfg.user;
-        Group = cfg.group;
-        ExecStart = "${pkgs.signald}/bin/signald -d ${dataDir} -s ${cfg.socketPath}";
-        ExecStartPre = "${pkgs.signald}/bin/signald -d ${dataDir} -s ${cfg.socketPath} --migrate-data";
-        Restart = "on-failure";
-        StateDirectory = "signald";
-        RuntimeDirectory = "signald";
-        StateDirectoryMode = "0750";
-        RuntimeDirectoryMode = "0750";
-
-        BindReadOnlyPaths = [
-          "/nix/store"
-          "-/etc/resolv.conf"
-          "-/etc/nsswitch.conf"
-          "-/etc/hosts"
-          "-/etc/localtime"
-        ];
-        CapabilityBoundingSet = "";
-        # ProtectClock= adds DeviceAllow=char-rtc r
-        DeviceAllow = "";
-        # Use a static user so other applications can access the files
-        #DynamicUser = true;
-        LockPersonality = true;
-        # Needed for java
-        #MemoryDenyWriteExecute = true;
-        NoNewPrivileges = true;
-        PrivateDevices = true;
-        PrivateMounts = true;
-        # Needs network access
-        #PrivateNetwork = true;
-        PrivateTmp = true;
-        PrivateUsers = true;
-        ProcSubset = "pid";
-        ProtectClock = true;
-        ProtectHome = true;
-        ProtectHostname = true;
-        # Would re-mount paths ignored by temporary root
-        #ProtectSystem = "strict";
-        ProtectControlGroups = true;
-        ProtectKernelLogs = true;
-        ProtectKernelModules = true;
-        ProtectKernelTunables = true;
-        ProtectProc = "invisible";
-        RestrictAddressFamilies = [
-          "AF_INET"
-          "AF_INET6"
-          "AF_UNIX"
-        ];
-        RestrictNamespaces = true;
-        RestrictRealtime = true;
-        RestrictSUIDSGID = true;
-        SystemCallArchitectures = "native";
-        SystemCallFilter = [
-          "@system-service"
-          "~@privileged @resources @setuid @keyring"
-        ];
-        TemporaryFileSystem = "/:ro";
-        # Does not work well with the temporary root
-        #UMask = "0066";
-      };
-    };
-  };
-}
