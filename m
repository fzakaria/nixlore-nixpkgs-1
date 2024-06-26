From: "Evyatar Stalinsky" <evyatar@stalinsky.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] nixos/mpd: Fix multiple bind_to_address settings
Date: Wed, 26 Jun 2024 22:44:54 +0000
Message-ID: <322766.patch.6c7f76ae8bac@nixpkgs.nixlore.dev>
In-Reply-To: <322766@nixpkgs.nixlore.dev>
References: <322766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322766/commits/6c7f76ae8bac58c3081898413f54ede6e7e9d691
X-GitHub-Login: evyatark2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/audio/mpd.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/audio/mpd.nix b/nixos/modules/services/audio/mpd.nix
index 7487586546cc..ab81747ee6f3 100644
--- a/nixos/modules/services/audio/mpd.nix
+++ b/nixos/modules/services/audio/mpd.nix
@@ -222,7 +222,7 @@ in {
       };
 
       settings = mkOption {
-        type = with types; nullOr (attrsOf (oneOf [ baseType (attrsOf baseType) (listOf (attrsOf baseType)) ]));
+        type = with types; nullOr (attrsOf (oneOf [ baseType (listOf baseType) (attrsOf baseType) (listOf (attrsOf baseType)) ]));
         default = null;
         description = ''
           Manages the configuration file declaratively.
