From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/movim: Fix accidental append to module system property
Date: Mon, 31 Mar 2025 09:19:14 +0000
Message-ID: <394852.patch.649391de7edf@nixpkgs.nixlore.dev>
In-Reply-To: <394852@nixpkgs.nixlore.dev>
References: <394852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394852/commits/649391de7edfcfe96fe834e27f1a24f5b5078cd6
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/movim.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-apps/movim.nix b/nixos/modules/services/web-apps/movim.nix
index 5eb7231a1523..17ad55d7e88c 100644
--- a/nixos/modules/services/web-apps/movim.nix
+++ b/nixos/modules/services/web-apps/movim.nix
@@ -579,7 +579,7 @@ in
       };
 
       nginx =
-        mkIf (cfg.nginx != null) {
+        mkIf (cfg.nginx != null) ({
           enable = true;
           recommendedOptimisation = mkDefault true;
           recommendedProxySettings = true;
@@ -677,7 +677,7 @@ in
         }
         // lib.optionalAttrs (cfg.precompressStaticFiles.brotli.enable) {
           recommendedBrotliSettings = mkDefault true;
-        };
+        });
 
       mysql = mkIf (cfg.database.createLocally && cfg.database.type == "mysql") {
         enable = mkDefault true;
