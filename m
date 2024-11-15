From: "Justinas Stankevicius" <justinas@justinas.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/teleport: add required utils to path
Date: Fri, 15 Nov 2024 15:38:06 +0000
Message-ID: <356200.patch.487678fa9784@nixpkgs.nixlore.dev>
In-Reply-To: <356200@nixpkgs.nixlore.dev>
References: <356200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356200/commits/487678fa97847899b08f0356e3dbd48f56b563b2
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3fa182e7ec85d325e9b5a3636f5dec86c983095a)
---
 nixos/modules/services/networking/teleport.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/networking/teleport.nix b/nixos/modules/services/networking/teleport.nix
index e656d235e9fb..b29679f43d9a 100644
--- a/nixos/modules/services/networking/teleport.nix
+++ b/nixos/modules/services/networking/teleport.nix
@@ -83,6 +83,7 @@ in
     systemd.services.teleport = {
       wantedBy = [ "multi-user.target" ];
       after = [ "network.target" ];
+      path = with pkgs; [ getent shadow sudo ];
       serviceConfig = {
         ExecStart = ''
           ${cfg.package}/bin/teleport start \
