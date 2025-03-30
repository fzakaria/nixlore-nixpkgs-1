From: "qvalentin" <valentin.theodor@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/18] nixos/spliit: user DynamicUser
Date: Sun, 30 Mar 2025 14:08:23 +0000
Message-ID: <394621.patch.b9507a0794ad@nixpkgs.nixlore.dev>
In-Reply-To: <394621@nixpkgs.nixlore.dev>
References: <394621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394621/commits/b9507a0794ad603de86abc308deefa3ab1f46a3d
X-GitHub-Login: qvalentin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/spliit.nix | 15 ++-------------
 1 file changed, 2 insertions(+), 13 deletions(-)

diff --git a/nixos/modules/services/web-apps/spliit.nix b/nixos/modules/services/web-apps/spliit.nix
index 01e64b961b12..66183f775b88 100644
--- a/nixos/modules/services/web-apps/spliit.nix
+++ b/nixos/modules/services/web-apps/spliit.nix
@@ -42,7 +42,7 @@ in
 
     configureNginx = mkOption {
       type = types.bool;
-      default = true;
+      default = false;
       description = "Configure nginx as a reverse proxy for Spliit.";
     };
 
@@ -155,6 +155,7 @@ in
         User = cfg.user;
         Group = cfg.group;
         LoadCredential = lib.mkIf (cfg.secretFile != null) "env-secrets:${cfg.secretFile}";
+        DynamicUser = true;
 
         # Hardening
         CapabilityBoundingSet = "";
@@ -229,18 +230,6 @@ in
       };
     };
 
-    users.groups = {
-      ${cfg.group} = { };
-    };
-
-    users.users = {
-      ${cfg.user} = {
-        group = cfg.group;
-        isSystemUser = true;
-        description = "Spliit daemon user";
-      };
-    };
-
     networking.firewall.allowedTCPPorts = lib.mkIf cfg.openFirewall [ cfg.port ];
   };
 
