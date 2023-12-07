From: "Luflosi" <luflosi@luflosi.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/teeworlds: reduce closure size
Date: Thu, 07 Dec 2023 09:19:45 +0000
Message-ID: <272639.patch.09bb35e02874@nixpkgs.nixlore.dev>
In-Reply-To: <272639@nixpkgs.nixlore.dev>
References: <272639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272639/commits/09bb35e02874d7783f999fbe183736ec3bd8357e
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use `teeworlds-server` instead of `teeworlds`.
We don't need an entire GUI program just to run the server.

(cherry picked from commit efca3c0329531a2bdba8a018dff91434257112a3)
---
 nixos/modules/services/games/teeworlds.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/games/teeworlds.nix b/nixos/modules/services/games/teeworlds.nix
index ffef440330c4..bd0df1ffca57 100644
--- a/nixos/modules/services/games/teeworlds.nix
+++ b/nixos/modules/services/games/teeworlds.nix
@@ -100,7 +100,7 @@ in
 
       serviceConfig = {
         DynamicUser = true;
-        ExecStart = "${pkgs.teeworlds}/bin/teeworlds_srv -f ${teeworldsConf}";
+        ExecStart = "${pkgs.teeworlds-server}/bin/teeworlds_srv -f ${teeworldsConf}";
 
         # Hardening
         CapabilityBoundingSet = false;
