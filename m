From: "Technosophist" <technosophist@thoughtfull.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tlp: fix NetworkManager RDW dispatcher script location (again)
Date: Thu, 05 Dec 2024 18:38:14 +0000
Message-ID: <362161.patch.c063a288356a@nixpkgs.nixlore.dev>
In-Reply-To: <362161@nixpkgs.nixlore.dev>
References: <362161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362161/commits/c063a288356a8ae52ad7d1ad0a7a5de4abf28617
X-GitHub-Login: technosophist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a result of #350268, the tlp NetworkManager dispatch script no longer worked.  It creates a broken
link to `/usr/lib/NetworkManager/dispatcher.d/99tlp-rdw-nm`.

This removes the `/usr/` prefix so the script is pointing to the right file.
---
 nixos/modules/services/hardware/tlp.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/hardware/tlp.nix b/nixos/modules/services/hardware/tlp.nix
index 7eeb3836ced0..4d2d866cb226 100644
--- a/nixos/modules/services/hardware/tlp.nix
+++ b/nixos/modules/services/hardware/tlp.nix
@@ -70,7 +70,7 @@ in
       "tlp.conf".text = (mkTlpConfig cfg.settings) + cfg.extraConfig;
     } // lib.optionalAttrs enableRDW {
       "NetworkManager/dispatcher.d/99tlp-rdw-nm".source =
-        "${cfg.package}/usr/lib/NetworkManager/dispatcher.d/99tlp-rdw-nm";
+        "${cfg.package}/lib/NetworkManager/dispatcher.d/99tlp-rdw-nm";
     };
 
     environment.systemPackages = [ cfg.package ];
