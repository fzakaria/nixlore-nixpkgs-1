From: "Jennifer Graul" <jgraul@relaix.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/peering-manager: fix bgp session poller
Date: Mon, 17 Feb 2025 15:47:17 +0000
Message-ID: <382862.patch.1918e3ced188@nixpkgs.nixlore.dev>
In-Reply-To: <382862@nixpkgs.nixlore.dev>
References: <382862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382862/commits/1918e3ced1882d3a31f3ba0753abe78fa84781e4
X-GitHub-Login: NetaliDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The "--all" flag from poll_bgp_sessions has been removed and is now the
default.
---
 nixos/modules/services/web-apps/peering-manager.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/peering-manager.nix b/nixos/modules/services/web-apps/peering-manager.nix
index b6e079b4eba7..40533ae760e1 100644
--- a/nixos/modules/services/web-apps/peering-manager.nix
+++ b/nixos/modules/services/web-apps/peering-manager.nix
@@ -368,7 +368,7 @@ in
           after = [ "peering-manager.service" ];
           serviceConfig = {
             Type = "oneshot";
-            ExecStart = "${pkg}/bin/peering-manager poll_bgp_sessions --all";
+            ExecStart = "${pkg}/bin/peering-manager poll_bgp_sessions";
           };
         };
       };
