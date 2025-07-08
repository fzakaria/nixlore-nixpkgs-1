From: "BouleJaune" <amthierry81@live.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/grafana-to-ntfy: added nullOr type to ntfyBAuthPass
Date: Tue, 08 Jul 2025 20:03:34 +0000
Message-ID: <423598.patch.c22664d51be2@nixpkgs.nixlore.dev>
In-Reply-To: <423598@nixpkgs.nixlore.dev>
References: <423598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423598/commits/c22664d51be2918dff5f5dee95f6d1bf8824d511
X-GitHub-Login: BouleJaune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/monitoring/grafana-to-ntfy.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/monitoring/grafana-to-ntfy.nix b/nixos/modules/services/monitoring/grafana-to-ntfy.nix
index 66e338d7b2c6..63c540ffeeb5 100644
--- a/nixos/modules/services/monitoring/grafana-to-ntfy.nix
+++ b/nixos/modules/services/monitoring/grafana-to-ntfy.nix
@@ -33,7 +33,7 @@ in
         };
 
         ntfyBAuthPass = lib.mkOption {
-          type = lib.types.path;
+          type = lib.types.nullOr lib.types.path;
           description = ''
             The path to the password for the specified ntfy-sh user.
             Setting this option is required when using a ntfy-sh instance with access control enabled.
