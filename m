From: "PopeRigby" <poperigby@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] Update nixos/modules/services/networking/rustical.nix
Date: Fri, 11 Jul 2025 00:00:46 +0000
Message-ID: <424188.patch.f6f694ab4eb2@nixpkgs.nixlore.dev>
In-Reply-To: <424188@nixpkgs.nixlore.dev>
References: <424188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424188/commits/f6f694ab4eb2c07bc996a254fc9de8d563c08cce
X-GitHub-Login: poperigby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: h7x4 <h7x4@nani.wtf>
---
 nixos/modules/services/networking/rustical.nix | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/rustical.nix b/nixos/modules/services/networking/rustical.nix
index 9baf19753eab..eca7b7edddd0 100644
--- a/nixos/modules/services/networking/rustical.nix
+++ b/nixos/modules/services/networking/rustical.nix
@@ -139,7 +139,10 @@ in
           Group = cfg.group;
           Restart = "on-failure";
           # Hardening
-          SystemCallFilter = "@system-service";
+          SystemCallFilter = [
+            "@system-service"
+            "~@privileged @resources"
+          ];
           SystemCallErrorNumber = "EPERM";
           ProtectSystem = "strict";
           ProtectHome = "yes";
@@ -156,6 +159,18 @@ in
           ReadWritePaths = cfg.dataDir;
           ProtectHostname = "yes";
           ProtectClock = "yes";
+          RestrictRealtime = "yes";
+          RestrictNamespaces = "";
+          LockPersonality = "yes";
+          MemoryDenyWriteExecute = "yes";
+          ProtectKernelLogs = "yes";
+          RemoveIPC = "yes";
+          DeviceAllow = "";
+          UMask = "0027";
+          RestrictAddressFamilies = [
+            "AF_INET"
+            "AF_INET6"
+          ];
         };
       };
       tmpfiles.settings.rustical."${cfg.dataDir}".d = mkIf (cfg.dataDir != "/var/lib/rustical") {
