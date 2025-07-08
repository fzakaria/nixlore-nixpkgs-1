From: "ners" <ners@gmx.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/network-interfaces-systemd: fix WoL policy handling
Date: Tue, 08 Jul 2025 08:34:02 +0000
Message-ID: <423429.patch.e801d5894f0f@nixpkgs.nixlore.dev>
In-Reply-To: <423429@nixpkgs.nixlore.dev>
References: <423429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423429/commits/e801d5894f0f6133629872e1c71e95a22f5a74ec
X-GitHub-Login: ners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/network-interfaces-systemd.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/tasks/network-interfaces-systemd.nix b/nixos/modules/tasks/network-interfaces-systemd.nix
index 391303784969..0fcab643aad2 100644
--- a/nixos/modules/tasks/network-interfaces-systemd.nix
+++ b/nixos/modules/tasks/network-interfaces-systemd.nix
@@ -79,7 +79,7 @@ let
       links = mkIf i.wakeOnLan.enable {
         "40-${i.name}" = {
           matchConfig.name = i.name;
-          linkConfig.WakeOnLan = i.wakeOnLan.policy;
+          linkConfig.WakeOnLan = concatStringsSep " " i.wakeOnLan.policy;
         };
       };
       netdevs = mkIf i.virtual {
