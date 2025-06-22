From: "Tucker Shea" <tucker@tuckershea.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/actual: explicitly create user and group
Date: Sun, 22 Jun 2025 04:15:16 +0000
Message-ID: <418909.patch.16a998488b62@nixpkgs.nixlore.dev>
In-Reply-To: <418909@nixpkgs.nixlore.dev>
References: <418909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418909/commits/16a998488b6206a72d79975981c62e5133ad6261
X-GitHub-Login: NoRePercussions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the user and group are not explicitly created, then they
cannot be used before the service runs e.g. for an impermanence
file or directory. They should be specified such that they are
available on the system along with other system users.
---
 nixos/modules/services/web-apps/actual.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/nixos/modules/services/web-apps/actual.nix b/nixos/modules/services/web-apps/actual.nix
index af15471521f1..1728b9740192 100644
--- a/nixos/modules/services/web-apps/actual.nix
+++ b/nixos/modules/services/web-apps/actual.nix
@@ -64,6 +64,12 @@ in
   config = mkIf cfg.enable {
     networking.firewall.allowedTCPPorts = mkIf cfg.openFirewall [ cfg.settings.port ];
 
+    users.groups."actual" = {};
+    users.users."actual" = {
+      group = "actual";
+      isSystemUser = true;
+    };
+
     systemd.services.actual = {
       description = "Actual server, a local-first personal finance app";
       after = [ "network.target" ];
