From: "Schweber" <64630479+Schweber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] auto-upgrade.nix: add optional `onFailure` entries
Date: Thu, 23 May 2024 14:03:40 +0000
Message-ID: <313996.patch.46b7ecadbfa4@nixpkgs.nixlore.dev>
In-Reply-To: <313996@nixpkgs.nixlore.dev>
References: <313996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313996/commits/46b7ecadbfa47809e8662abd34179ed4b99d380d
X-GitHub-Login: Schweber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would like to be notified when the auto-upgrade fails. I thus propose this addition.
---
 nixos/modules/tasks/auto-upgrade.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/nixos/modules/tasks/auto-upgrade.nix b/nixos/modules/tasks/auto-upgrade.nix
index e0ee31f716aa..e62eab4b20db 100644
--- a/nixos/modules/tasks/auto-upgrade.nix
+++ b/nixos/modules/tasks/auto-upgrade.nix
@@ -162,6 +162,16 @@ in {
         '';
       };
 
+      onFailure = mkOption {
+        type = types.listOf types.str;
+        default = [ ];
+        example = [
+          "notify.service"
+        ];
+        description = ''
+          (custom) Systemd Service to run when the automatic upgrade fails.
+        '';
+
     };
 
   };
@@ -259,6 +269,8 @@ in {
 
       after = [ "network-online.target" ];
       wants = [ "network-online.target" ];
+
+      onFailure = cfg.onFailure;
     };
 
     systemd.timers.nixos-upgrade = {
