From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/movim: Fix accidental append to module system property
Date: Mon, 31 Mar 2025 10:22:12 +0000
Message-ID: <394861.patch.e12690d530ed@nixpkgs.nixlore.dev>
In-Reply-To: <394861@nixpkgs.nixlore.dev>
References: <394861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394861/commits/e12690d530ed0116a54598e8ea7fcb31870d63ee
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/movim.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/web-apps/movim.nix b/nixos/modules/services/web-apps/movim.nix
index 5eb7231a1523..c651c476d168 100644
--- a/nixos/modules/services/web-apps/movim.nix
+++ b/nixos/modules/services/web-apps/movim.nix
@@ -578,8 +578,8 @@ in
         };
       };
 
-      nginx =
-        mkIf (cfg.nginx != null) {
+      nginx = mkIf (cfg.nginx != null) (
+        {
           enable = true;
           recommendedOptimisation = mkDefault true;
           recommendedProxySettings = true;
@@ -677,7 +677,8 @@ in
         }
         // lib.optionalAttrs (cfg.precompressStaticFiles.brotli.enable) {
           recommendedBrotliSettings = mkDefault true;
-        };
+        }
+      );
 
       mysql = mkIf (cfg.database.createLocally && cfg.database.type == "mysql") {
         enable = mkDefault true;
