From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/nezha-agent: add options for new features
Date: Sun, 24 Nov 2024 10:05:04 +0000
Message-ID: <358660.patch.b84c7c214ee1@nixpkgs.nixlore.dev>
In-Reply-To: <358660@nixpkgs.nixlore.dev>
References: <358660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358660/commits/b84c7c214ee16d46d41ce0097455d26a2eb222a6
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 - servives.nezha-agent.disableNat: Disable NAT penetration
 - servives.nezha-agent.disableSendQuery: Disable sending TCP/ICMP/HTTP requests
---
 .../modules/services/monitoring/nezha-agent.nix  | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/nixos/modules/services/monitoring/nezha-agent.nix b/nixos/modules/services/monitoring/nezha-agent.nix
index e51328e48795..035485a939b8 100644
--- a/nixos/modules/services/monitoring/nezha-agent.nix
+++ b/nixos/modules/services/monitoring/nezha-agent.nix
@@ -52,6 +52,20 @@ in
           Disable executing the command from dashboard.
         '';
       };
+      disableNat = lib.mkOption {
+        type = lib.types.bool;
+        default = false;
+        description = ''
+          Disable NAT penetration.
+        '';
+      };
+      disableSendQuery = lib.mkOption {
+        type = lib.types.bool;
+        default = false;
+        description = ''
+          Disable sending TCP/ICMP/HTTP requests.
+        '';
+      };
       skipConnection = lib.mkOption {
         type = lib.types.bool;
         default = false;
@@ -125,6 +139,8 @@ in
         ]
         ++ lib.optional cfg.debug "--debug"
         ++ lib.optional cfg.disableCommandExecute "--disable-command-execute"
+        ++ lib.optional cfg.disableNat "--disable-nat"
+        ++ lib.optional cfg.disableSendQuery "--disable-send-query"
         ++ lib.optional (cfg.reportDelay != null) "--report-delay ${toString cfg.reportDelay}"
         ++ lib.optional (cfg.server != null) "--server ${cfg.server}"
         ++ lib.optional cfg.skipConnection "--skip-conn"
