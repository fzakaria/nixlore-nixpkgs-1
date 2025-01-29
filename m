From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/acpid: add systemd service hardening
Date: Wed, 29 Jan 2025 18:10:10 +0000
Message-ID: <377786.patch.3238e0eacdb8@nixpkgs.nixlore.dev>
In-Reply-To: <377786@nixpkgs.nixlore.dev>
References: <377786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377786/commits/3238e0eacdb82453aed4ecd27b7a9983edcb0161
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Acpid is used to register hooks to run on specific hardware events.
This implies the requirement for hardware access. The service will spawn child processes to handle the hooked events.
These child processes can request higher privileges than the service itself due to NoNewPriviliges not being enforced.
---
 nixos/modules/services/hardware/acpid.nix | 31 +++++++++++++++++++++++
 1 file changed, 31 insertions(+)

diff --git a/nixos/modules/services/hardware/acpid.nix b/nixos/modules/services/hardware/acpid.nix
index 0f0b1c141062..488f947a2535 100644
--- a/nixos/modules/services/hardware/acpid.nix
+++ b/nixos/modules/services/hardware/acpid.nix
@@ -148,6 +148,37 @@ in
           ]
           ++ lib.optional cfg.logEvents "--logevents"
         );
+
+        # hardening
+        CapabilityBoundingSet = [
+          ""
+        ];
+        RestrictNamespaces = true;
+        ProtectControlGroups = true;
+        ProtectKernelModules = true;
+        ProtectKernelTunables = true;
+        MemoryDenyWriteExecute = true;
+        RestrictSUIDSGID = true;
+        SystemCallArchitectures = "native";
+        SystemCallFilter = "@system-service";
+        LockPersonality = true;
+        ProtectSystem = "strict";
+        PrivateUsers = true;
+        RestrictRealtime = true;
+        PrivateTmp = true;
+        ProtectHome = true;
+        ProtectProc = "invisible";
+        ProtectKernelLogs = true;
+        IPAddressAllow = [ ];
+
+        PrivateDevices = false; # acpi needs device access
+        PrivateNetwork = false; # required for netlink to work properly
+        NoNewPrivileges = false; # custom hooks might want to execute things at higher/different access
+        ProcSubset = "all"; # requires access to /proc/acpi
+        RestrictAddressFamilies = [
+          "AF_NETLINK"
+          "AF_UNIX"
+        ];
       };
       unitConfig = {
         ConditionVirtualization = "!systemd-nspawn";
