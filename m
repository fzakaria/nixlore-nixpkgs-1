From: "Alex Martens" <alex@thinglab.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/ntpd-rs: harden systemd service
Date: Wed, 08 Jan 2025 02:36:23 +0000
Message-ID: <372009.patch.543db38741cf@nixpkgs.nixlore.dev>
In-Reply-To: <372009@nixpkgs.nixlore.dev>
References: <372009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372009/commits/543db38741cf732c33f0564ee2510305ad4c08e7
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/networking/ntp/ntpd-rs.nix       | 47 ++++++++++++++++++-
 1 file changed, 46 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/ntp/ntpd-rs.nix b/nixos/modules/services/networking/ntp/ntpd-rs.nix
index 557bf05fbc42..0abfeb5e282e 100644
--- a/nixos/modules/services/networking/ntp/ntpd-rs.nix
+++ b/nixos/modules/services/networking/ntp/ntpd-rs.nix
@@ -74,11 +74,56 @@ in
       serviceConfig = {
         User = "";
         Group = "";
-        DynamicUser = true;
         ExecStart = [
           ""
           "${lib.makeBinPath [ cfg.package ]}/ntp-daemon --config=${configFile}"
         ];
+
+        # required to run, without these ntpd-rs reports an error
+        # "Insufficient permissions to interact with the clock"
+        PrivateUsers = false;
+        ProtectClock = false;
+
+        # hardening
+        DynamicUser = true;
+        CapabilityBoundingSet = [
+          "CAP_NET_BIND_SERVICE" # required to bind port 123
+          "CAP_SYS_TIME" # required to set system clock
+        ];
+        AmbientCapabilities = [ "CAP_SYS_TIME" ];
+        RestrictAddressFamilies = [
+          "AF_INET"
+          "AF_INET6"
+          "AF_NETLINK"
+          "AF_UNIX"
+        ];
+        NoNewPrivileges = true;
+        PrivateMounts = true;
+        PrivateTmp = true;
+        ProtectControlGroups = true;
+        ProtectHome = true;
+        ProtectKernelLogs = true;
+        PrivateDevices = true;
+        ProtectKernelModules = true;
+        ProtectKernelTunables = true;
+        ProtectSystem = "strict";
+        MemoryDenyWriteExecute = true;
+        LockPersonality = true;
+        RemoveIPC = true;
+        RestrictNamespaces = true;
+        RestrictRealtime = true;
+        RestrictSUIDSGID = true;
+        SystemCallArchitectures = "native";
+        SystemCallFilter = [
+          "@system-service"
+          "~@privileged"
+          "@clock"
+        ];
+        SystemCallErrorNumber = "EPERM";
+        ProtectHostname = true;
+        ProtectProc = "invisible";
+        ProcSubset = "pid";
+        UMask = "0077";
       };
     };
 
