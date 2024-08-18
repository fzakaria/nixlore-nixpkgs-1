From: "Sam" <30577766+Samasaur1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Run nixfmt-rfc-style
Date: Sun, 18 Aug 2024 18:06:10 +0000
Message-ID: <335653.patch.1e49a4d417b5@nixpkgs.nixlore.dev>
In-Reply-To: <335653@nixpkgs.nixlore.dev>
References: <335653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335653/commits/1e49a4d417b565bc156fbd25b7a394a8a12b8894
X-GitHub-Login: Samasaur1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/lubelogger.nix | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/services/web-apps/lubelogger.nix b/nixos/modules/services/web-apps/lubelogger.nix
index d06af1288c94..053399c5e134 100644
--- a/nixos/modules/services/web-apps/lubelogger.nix
+++ b/nixos/modules/services/web-apps/lubelogger.nix
@@ -1,4 +1,9 @@
-{ config, lib, pkgs, ... }:
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
 
 with lib;
 
@@ -82,12 +87,8 @@ in
       };
     };
 
-    users.groups = mkIf (cfg.group == "lubelogger") {
-      lubelogger = { };
-    };
+    users.groups = mkIf (cfg.group == "lubelogger") { lubelogger = { }; };
 
-    networking.firewall = mkIf cfg.openFirewall {
-      allowedTCPPorts = [ cfg.port ];
-    };
+    networking.firewall = mkIf cfg.openFirewall { allowedTCPPorts = [ cfg.port ]; };
   };
 }
