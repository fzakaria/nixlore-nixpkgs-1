From: "Alexander Sieg" <alex@xanderio.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/knot: add missing CLIs to wrapper
Date: Mon, 02 Dec 2024 16:15:50 +0000
Message-ID: <361139.patch.46402be06066@nixpkgs.nixlore.dev>
In-Reply-To: <361139@nixpkgs.nixlore.dev>
References: <361139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361139/commits/46402be06066aa0e36a47ae82f3bac7d23ea3f82
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/knot.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/knot.nix b/nixos/modules/services/networking/knot.nix
index d174edb0fc93..a992fd99694e 100644
--- a/nixos/modules/services/networking/knot.nix
+++ b/nixos/modules/services/networking/knot.nix
@@ -158,7 +158,11 @@ let
         --add-flags "--socket=${socketFile}"
       makeWrapper ${cfg.package}/bin/keymgr "$out/bin/keymgr" \
         --add-flags "--config=${configFile}"
-      for executable in kdig khost kjournalprint knsec3hash knsupdate kzonecheck
+      makeWrapper ${cfg.package}/bin/kzonesign "$out/bin/kzonesign" \
+        --add-flags "--config=${configFile}"
+      makeWrapper ${cfg.package}/bin/kcatalogprint "$out/bin/kcatalogprint" \
+        --add-flags "--config=${configFile}"
+      for executable in kdig khost kjournalprint knsec3hash knsupdate kzonecheck kxdpgun
       do
         ln -s "${cfg.package}/bin/$executable" "$out/bin/$executable"
       done
