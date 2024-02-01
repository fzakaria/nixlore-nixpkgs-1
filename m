From: "Nikita" <50599445+nasrally@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/18] Update xppen module add restartTriggers
Date: Thu, 01 Feb 2024 22:52:03 +0000
Message-ID: <285660.patch.a1873f6dc5dd@nixpkgs.nixlore.dev>
In-Reply-To: <285660@nixpkgs.nixlore.dev>
References: <285660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285660/commits/a1873f6dc5dd0eda5e460b59d060feaafb8a9711
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/xppen.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/programs/xppen.nix b/nixos/modules/programs/xppen.nix
index 90d50d845dfd..78a27aa730fa 100644
--- a/nixos/modules/programs/xppen.nix
+++ b/nixos/modules/programs/xppen.nix
@@ -20,6 +20,7 @@ in
     services.udev.packages = [ cfg.package ];
 
     systemd.services.xppen-create-config-dir = {
+      restartTriggers = [ cfg.package ];
       wantedBy = [ "multi-user.target" ];
       serviceConfig = {
         Type = "oneshot";
