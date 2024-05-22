From: "tcmal" <me@aria.rip>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/akkoma: dont disable protectsystem in confinement mode
Date: Wed, 22 May 2024 21:50:13 +0000
Message-ID: <313794.patch.7952d92b82e3@nixpkgs.nixlore.dev>
In-Reply-To: <313794@nixpkgs.nixlore.dev>
References: <313794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313794/commits/7952d92b82e3cd88e343cc49d5af5753174a76d1
X-GitHub-Login: tcmal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this works fine since #289593
---
 nixos/modules/services/web-apps/akkoma.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/akkoma.nix b/nixos/modules/services/web-apps/akkoma.nix
index ab19611c93f6..338e7c738338 100644
--- a/nixos/modules/services/web-apps/akkoma.nix
+++ b/nixos/modules/services/web-apps/akkoma.nix
@@ -1072,7 +1072,7 @@ in {
 
         ProtectProc = "noaccess";
         ProcSubset = "pid";
-        ProtectSystem = mkIf (!isConfined) "strict";
+        ProtectSystem = "strict";
         ProtectHome = true;
         PrivateTmp = true;
         PrivateDevices = true;
