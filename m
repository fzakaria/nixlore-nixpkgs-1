From: "Tom Fitzhenry" <tom@tom-fitzhenry.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/spiped: add systemd hardening
Date: Mon, 21 Oct 2024 13:38:28 +0000
Message-ID: <350244.patch.a42436c56b79@nixpkgs.nixlore.dev>
In-Reply-To: <350244@nixpkgs.nixlore.dev>
References: <350244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350244/commits/a42436c56b79979b412c57aae85c290b5cde2a1b
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The intent here is to only allow network access.

This decreases the `systemd-analyse security` risk from "9.2 UNSAFE" to "1.8 OK".
---
 nixos/modules/services/networking/spiped.nix | 24 ++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/nixos/modules/services/networking/spiped.nix b/nixos/modules/services/networking/spiped.nix
index a5188d933995..82a7cb9eeb74 100644
--- a/nixos/modules/services/networking/spiped.nix
+++ b/nixos/modules/services/networking/spiped.nix
@@ -185,6 +185,30 @@ in
       serviceConfig = {
         Restart   = "always";
         User      = "spiped";
+
+        # Hardening. The intent is to permit network access, but deny ~everything else.
+        CapabilityBoundingSet = "CAP_NET_BIND_SERVICE";
+        LockPersonality = true;
+        MemoryDenyWriteExecute = true;
+        NoNewPrivileges = true;
+        PrivateDevices = true;
+        PrivateTmp = true;
+        PrivateUsers = true;
+        ProtectClock = true;
+        ProtectControlGroups = true;
+        ProtectHome = true;
+        ProtectHostname = true;
+        ProtectKernelLogs = true;
+        ProtectKernelModules = true;
+        ProtectKernelTunables = true;
+        ProtectProc = "invisible";
+        ProtectSystem = "strict";
+        RemoveIPC = true;
+        RestrictNamespaces = true;
+        RestrictRealtime = true;
+        RestrictSUIDSGID = true;
+        SystemCallArchitectures = "native";
+        SystemCallFilter = "@system-service";
       };
 
       scriptArgs = "%i";
