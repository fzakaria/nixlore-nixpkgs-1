From: "eymeric" <hatchchien@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/16] nixos/mautrix: harden bridge systemd services
Date: Fri, 11 Dec 2026 22:13:00 +0000
Message-ID: <601053.patch.de5296a6b0d6@nixpkgs.nixlore.dev>
In-Reply-To: <601053@nixpkgs.nixlore.dev>
References: <601053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601053/commits/de5296a6b0d60d406034d1b48059c036bd2b52f1
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Kimi Code (Kimi for Coding)
Assisted-by: OpenCode (GPT-6.2 Sol)
---
 .../services/matrix/mautrix/common.nix        | 22 +++++--
 .../modules/services/matrix/mautrix/meta.nix  |  1 -
 nixos/tests/matrix/mautrix.nix                | 61 ++++++++++++++++++-
 3 files changed, 77 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/services/matrix/mautrix/common.nix b/nixos/modules/services/matrix/mautrix/common.nix
index 836813be6568..b333937b3338 100644
--- a/nixos/modules/services/matrix/mautrix/common.nix
+++ b/nixos/modules/services/matrix/mautrix/common.nix
@@ -14,10 +14,12 @@ let
   };
 
   sandbox = {
+    CapabilityBoundingSet = "";
     LockPersonality = true;
     NoNewPrivileges = true;
     PrivateDevices = true;
     PrivateTmp = true;
+    ProcSubset = "pid";
     ProtectClock = true;
     ProtectControlGroups = true;
     ProtectHome = true;
@@ -25,7 +27,11 @@ let
     ProtectKernelLogs = true;
     ProtectKernelModules = true;
     ProtectKernelTunables = true;
+    ProtectProc = "invisible";
     ProtectSystem = "strict";
+    RemoveIPC = true;
+    RestrictAddressFamilies = [ "AF_UNIX" ];
+    RestrictNamespaces = true;
     RestrictRealtime = true;
     RestrictSUIDSGID = true;
     SystemCallArchitectures = "native";
@@ -352,7 +358,6 @@ let
       description,
       optionPath ? "services.${serviceName}",
       extraPackages ? [ ],
-      memoryDenyWriteExecute ? false,
       extraAssertions ? [ ],
       extraWarnings ? [ ],
     }:
@@ -379,6 +384,16 @@ let
           User = unit;
           Group = unit;
           WorkingDirectory = dataDir;
+          RestrictAddressFamilies = [
+            "AF_UNIX"
+            "AF_INET"
+            "AF_INET6"
+          ];
+          SystemCallFilter = [
+            "@system-service"
+            "~@resources"
+            "~@privileged"
+          ];
         }
         // (
           if managedDataDir then
@@ -541,6 +556,7 @@ let
             EnvironmentFile = envFiles;
             Type = "oneshot";
             RemainAfterExit = true;
+            PrivateNetwork = true;
             ExecStart = lib.escapeShellArgs [
               (lib.getExe generateRegistration)
               configFile
@@ -587,7 +603,7 @@ let
             EnvironmentFile = lib.mkIf useNativeEnvironment envFiles;
             Type = "simple";
             PrivateUsers = true;
-            MemoryDenyWriteExecute = lib.mkIf memoryDenyWriteExecute true;
+            MemoryDenyWriteExecute = true;
             Restart = "on-failure";
             RestartSec = "30s";
             ExecStart = lib.escapeShellArgs [
@@ -650,7 +666,6 @@ let
       settingsExample ? null,
       settingsDefaultText ? null,
       extraPackages ? [ ],
-      memoryDenyWriteExecute ? false,
       extraAssertions ? [ ],
       extraWarnings ? [ ],
       meta,
@@ -698,7 +713,6 @@ let
                 executable
                 description
                 extraPackages
-                memoryDenyWriteExecute
                 extraAssertions
                 extraWarnings
                 ;
diff --git a/nixos/modules/services/matrix/mautrix/meta.nix b/nixos/modules/services/matrix/mautrix/meta.nix
index 2265b2f08ea7..540a75c75dfd 100644
--- a/nixos/modules/services/matrix/mautrix/meta.nix
+++ b/nixos/modules/services/matrix/mautrix/meta.nix
@@ -162,7 +162,6 @@ in
             executable = executableForMode instanceCfg.settings.network.mode;
             description = "Mautrix-Meta bridge (${name})";
             optionPath = "services.mautrix-meta.instances.${name}";
-            memoryDenyWriteExecute = true;
             extraAssertions = [
               {
                 assertion = builtins.elem instanceCfg.settings.network.mode [
diff --git a/nixos/tests/matrix/mautrix.nix b/nixos/tests/matrix/mautrix.nix
index 5bd49a6d2594..e80ec8c889de 100644
--- a/nixos/tests/matrix/mautrix.nix
+++ b/nixos/tests/matrix/mautrix.nix
@@ -52,7 +52,7 @@ in
           MAUTRIX_${lib.toUpper bridgeType}_BRIDGE_LOGIN_SHARED_SECRET=as_token:double-puppet-test-secret
           TELEGRAM_API_ID=123456
           TELEGRAM_API_HASH=0123456789abcdef0123456789abcdef
-          TGCFG_APPSERVICE__PORT=29317
+          TGCFG_APPSERVICE__PORT_FILE=${pkgs.writeText "mautrix-test-port" "29317\n"}
         '')
       ]
       ++ lib.optional (bridgeType == "whatsapp") rotationEnv;
@@ -76,6 +76,33 @@ in
       };
     };
 
+    systemd.services.${unit}.serviceConfig.ExecStartPost = [
+      (lib.escapeShellArgs [
+        "${pkgs.ffmpeg-headless}/bin/ffmpeg"
+        "-v"
+        "error"
+        "-f"
+        "lavfi"
+        "-i"
+        "color=size=16x16:duration=0.1"
+        "-frames:v"
+        "1"
+        "-f"
+        "null"
+        "-"
+      ])
+    ]
+    ++ lib.optional (bridgeType == "telegram") (
+      lib.escapeShellArgs [
+        "${lib.getExe pkgs.lottieconverter}"
+        "${pkgs.writeText "mautrix-test.lottie.json" ''{"v":"5.7.4","fr":30,"ip":0,"op":10,"w":16,"h":16,"nm":"Comp 1","ddd":0,"assets":[],"layers":[]}''}"
+        "-"
+        "gif"
+        "16x16"
+        "10"
+      ]
+    );
+
     systemd.tmpfiles.rules =
       lib.optionals (bridgeType == "signal") [
         "d ${dataDir} 0750 ${unit} ${unit} -"
@@ -147,6 +174,36 @@ in
           assert as_token and hs_token
           ping_bridge()
 
+      with subtest("systemd sandboxing"):
+          assert machine.succeed("systemctl show -p PrivateNetwork --value ${unit}-registration.service").strip() == "yes"
+          assert machine.succeed("systemctl show -p PrivateNetwork --value ${unit}.service").strip() == "no"
+          registration_hardening = machine.succeed(
+              "systemctl show ${unit}-registration.service -p CapabilityBoundingSet -p ProtectProc "
+              "-p ProcSubset -p RemoveIPC -p RestrictAddressFamilies -p RestrictNamespaces"
+          ).splitlines()
+          expected_registration_hardening = [
+              "CapabilityBoundingSet=",
+              "ProtectProc=invisible",
+              "ProcSubset=pid",
+              "RemoveIPC=yes",
+              "RestrictAddressFamilies=AF_UNIX",
+              "RestrictNamespaces=yes",
+          ]
+          assert all(line in registration_hardening for line in expected_registration_hardening), registration_hardening
+          daemon_hardening = machine.succeed(
+              "systemctl show ${unit}.service -p MemoryDenyWriteExecute -p ProtectProc -p ProcSubset -p RemoveIPC "
+              "-p RestrictAddressFamilies -p RestrictNamespaces"
+          ).splitlines()
+          expected_daemon_hardening = [
+              "MemoryDenyWriteExecute=yes",
+              "ProtectProc=invisible",
+              "ProcSubset=pid",
+              "RemoveIPC=yes",
+              "RestrictAddressFamilies=AF_INET AF_INET6 AF_UNIX",
+              "RestrictNamespaces=yes",
+          ]
+          assert all(line in daemon_hardening for line in expected_daemon_hardening), daemon_hardening
+
       with subtest("tokens, environment files, and registration permissions"):
           registration = json.loads(machine.succeed("yq . ${registrationFile}"))
           assert registration["as_token"] == as_token
@@ -163,7 +220,7 @@ in
           pid = machine.succeed("systemctl show -p MainPID --value ${unit}.service").strip()
           env_entries = f"tr '\\0' '\\n' </proc/{pid}/environ"
           if "${bridgeType}" == "telegram":
-              machine.succeed(env_entries + " | grep -q '^TGCFG_APPSERVICE__PORT=29317$'")
+              machine.succeed(env_entries + " | grep -q '^TGCFG_APPSERVICE__PORT_FILE='")
           else:
               machine.fail(env_entries + " | grep -q '^BOT_DISPLAYNAME='")
               machine.fail(env_entries + " | grep -q '^MAUTRIX_.*BRIDGE_LOGIN_SHARED_SECRET='")
