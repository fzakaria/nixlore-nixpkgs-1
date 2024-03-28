From: "toinux" <26522723+itzwam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chrony: Add support for individual options per server + nixfmt
Date: Thu, 28 Mar 2024 13:53:52 +0000
Message-ID: <299763.patch.7792ad992de5@nixpkgs.nixlore.dev>
In-Reply-To: <299763@nixpkgs.nixlore.dev>
References: <299763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299763/commits/7792ad992de56489d1e59f26626e7d3bfa0d9142
X-GitHub-Login: itzwam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/networking/ntp/chrony.nix        | 173 ++++++++++--------
 1 file changed, 97 insertions(+), 76 deletions(-)

diff --git a/nixos/modules/services/networking/ntp/chrony.nix b/nixos/modules/services/networking/ntp/chrony.nix
index 978b156414a7..d5394119fc7b 100644
--- a/nixos/modules/services/networking/ntp/chrony.nix
+++ b/nixos/modules/services/networking/ntp/chrony.nix
@@ -12,11 +12,14 @@ let
   rtcFile = "${stateDir}/chrony.rtc";
 
   configFile = pkgs.writeText "chrony.conf" ''
-    ${concatMapStringsSep "\n" (server: "server " + server + " " + cfg.serverOption + optionalString (cfg.enableNTS) " nts") cfg.servers}
-
-    ${optionalString
-      (cfg.initstepslew.enabled && (cfg.servers != []))
-      "initstepslew ${toString cfg.initstepslew.threshold} ${concatStringsSep " " cfg.servers}"
+    ${concatMapStringsSep "\n" (
+      server: "server " + server + " " + cfg.serverOption + optionalString (cfg.enableNTS) " nts"
+    ) cfg.servers}
+
+    ${optionalString (cfg.initstepslew.enabled && (cfg.servers != [ ]))
+      "initstepslew ${toString cfg.initstepslew.threshold} ${
+        concatMapStringsSep " " (server: builtins.elemAt (lib.splitString " " server) 0) cfg.servers
+      }"
     }
 
     driftfile ${driftFile}
@@ -55,6 +58,8 @@ in
         type = types.listOf types.str;
         description = ''
           The set of NTP servers from which to synchronise.
+
+          Can add options by appending them at the end of the string
         '';
       };
 
@@ -62,7 +67,7 @@ in
         default = "iburst";
         type = types.enum [ "iburst" "offline" ];
         description = ''
-          Set option for server directives.
+          Set global option for all server directives.
 
           Use "iburst" to rapidly poll on startup. Recommended if your machine
           is consistently online.
@@ -170,90 +175,106 @@ in
 
     users.groups.chrony.gid = config.ids.gids.chrony;
 
-    users.users.chrony =
-      {
-        uid = config.ids.uids.chrony;
-        group = "chrony";
-        description = "chrony daemon user";
-        home = stateDir;
-      };
+    users.users.chrony = {
+      uid = config.ids.uids.chrony;
+      group = "chrony";
+      description = "chrony daemon user";
+      home = stateDir;
+    };
 
     services.timesyncd.enable = mkForce false;
 
     # If chrony controls and tracks the RTC, writing it externally causes clock error.
-    systemd.services.save-hwclock = lib.mkIf cfg.enableRTCTrimming {
-      enable = lib.mkForce false;
-    };
+    systemd.services.save-hwclock = lib.mkIf cfg.enableRTCTrimming { enable = lib.mkForce false; };
 
-    systemd.services.systemd-timedated.environment = { SYSTEMD_TIMEDATED_NTP_SERVICES = "chronyd.service"; };
+    systemd.services.systemd-timedated.environment = {
+      SYSTEMD_TIMEDATED_NTP_SERVICES = "chronyd.service";
+    };
 
     systemd.tmpfiles.rules = [
       "d ${stateDir} 0750 chrony chrony - -"
       "f ${driftFile} 0640 chrony chrony - -"
       "f ${keyFile} 0640 chrony chrony - -"
-    ] ++ lib.optionals cfg.enableRTCTrimming [
-      "f ${rtcFile} 0640 chrony chrony - -"
-    ];
-
-    systemd.services.chronyd =
-      {
-        description = "chrony NTP daemon";
-
-        wantedBy = [ "multi-user.target" ];
-        wants = [ "time-sync.target" ];
-        before = [ "time-sync.target" ];
-        after = [ "network.target" "nss-lookup.target" ];
-        conflicts = [ "ntpd.service" "systemd-timesyncd.service" ];
-
-        path = [ chronyPkg ];
-
-        unitConfig.ConditionCapability = "CAP_SYS_TIME";
-        serviceConfig = {
-          Type = "simple";
-          ExecStart = "${chronyPkg}/bin/chronyd ${builtins.toString chronyFlags}";
-
-          # Proc filesystem
-          ProcSubset = "pid";
-          ProtectProc = "invisible";
-          # Access write directories
-          ReadWritePaths = [ "${stateDir}" ];
-          UMask = "0027";
-          # Capabilities
-          CapabilityBoundingSet = [ "CAP_CHOWN" "CAP_DAC_OVERRIDE" "CAP_NET_BIND_SERVICE" "CAP_SETGID" "CAP_SETUID" "CAP_SYS_RESOURCE" "CAP_SYS_TIME" ];
-          # Device Access
-          DeviceAllow = [ "char-pps rw" "char-ptp rw" "char-rtc rw" ];
-          DevicePolicy = "closed";
-          # Security
-          NoNewPrivileges = true;
-          # Sandboxing
-          ProtectSystem = "full";
-          ProtectHome = true;
-          PrivateTmp = true;
-          PrivateDevices = false;
-          PrivateUsers = false;
-          ProtectHostname = true;
-          ProtectClock = false;
-          ProtectKernelTunables = true;
-          ProtectKernelModules = true;
-          ProtectKernelLogs = true;
-          ProtectControlGroups = true;
-          RestrictAddressFamilies = [ "AF_UNIX" "AF_INET" "AF_INET6" ];
-          RestrictNamespaces = true;
-          LockPersonality = true;
-          MemoryDenyWriteExecute = true;
-          RestrictRealtime = true;
-          RestrictSUIDSGID = true;
-          RemoveIPC = true;
-          PrivateMounts = true;
-          # System Call Filtering
-          SystemCallArchitectures = "native";
-          SystemCallFilter = [ "~@cpu-emulation @debug @keyring @mount @obsolete @privileged @resources" "@clock" "@setuid" "capset" "@chown" ];
-        };
+    ] ++ lib.optionals cfg.enableRTCTrimming [ "f ${rtcFile} 0640 chrony chrony - -" ];
+
+    systemd.services.chronyd = {
+      description = "chrony NTP daemon";
+
+      wantedBy = [ "multi-user.target" ];
+      wants = [ "time-sync.target" ];
+      before = [ "time-sync.target" ];
+      after = [ "network.target" "nss-lookup.target" ];
+      conflicts = [ "ntpd.service" "systemd-timesyncd.service" ];
+
+      path = [ chronyPkg ];
+
+      unitConfig.ConditionCapability = "CAP_SYS_TIME";
+      serviceConfig = {
+        Type = "simple";
+        ExecStart = "${chronyPkg}/bin/chronyd ${builtins.toString chronyFlags}";
+
+        # Proc filesystem
+        ProcSubset = "pid";
+        ProtectProc = "invisible";
+        # Access write directories
+        ReadWritePaths = [ "${stateDir}" ];
+        UMask = "0027";
+        # Capabilities
+        CapabilityBoundingSet = [
+          "CAP_CHOWN"
+          "CAP_DAC_OVERRIDE"
+          "CAP_NET_BIND_SERVICE"
+          "CAP_SETGID"
+          "CAP_SETUID"
+          "CAP_SYS_RESOURCE"
+          "CAP_SYS_TIME"
+        ];
+        # Device Access
+        DeviceAllow = [ "char-pps rw" "char-ptp rw" "char-rtc rw" ];
+        DevicePolicy = "closed";
+        # Security
+        NoNewPrivileges = true;
+        # Sandboxing
+        ProtectSystem = "full";
+        ProtectHome = true;
+        PrivateTmp = true;
+        PrivateDevices = false;
+        PrivateUsers = false;
+        ProtectHostname = true;
+        ProtectClock = false;
+        ProtectKernelTunables = true;
+        ProtectKernelModules = true;
+        ProtectKernelLogs = true;
+        ProtectControlGroups = true;
+        RestrictAddressFamilies = [ "AF_UNIX" "AF_INET" "AF_INET6" ];
+        RestrictNamespaces = true;
+        LockPersonality = true;
+        MemoryDenyWriteExecute = true;
+        RestrictRealtime = true;
+        RestrictSUIDSGID = true;
+        RemoveIPC = true;
+        PrivateMounts = true;
+        # System Call Filtering
+        SystemCallArchitectures = "native";
+        SystemCallFilter = [
+          "~@cpu-emulation @debug @keyring @mount @obsolete @privileged @resources"
+          "@clock"
+          "@setuid"
+          "capset"
+          "@chown"
+        ];
       };
+    };
 
     assertions = [
       {
-        assertion = !(cfg.enableRTCTrimming && builtins.any (line: (builtins.match "^ *rtcsync" line) != null) (lib.strings.splitString "\n" cfg.extraConfig));
+        assertion =
+          !(
+            cfg.enableRTCTrimming
+            && builtins.any (line: (builtins.match "^ *rtcsync" line) != null) (
+              lib.strings.splitString "\n" cfg.extraConfig
+            )
+          );
         message = ''
           The chrony module now configures `rtcfile` and `rtcautotrim` for you.
           These options conflict with `rtcsync` and cause chrony to crash.
