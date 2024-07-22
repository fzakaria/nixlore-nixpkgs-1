From: "PopeRigby" <poperigby@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update nixos/modules/services/monitoring/scrutiny.nix
Date: Mon, 22 Jul 2024 04:14:51 +0000
Message-ID: <329069.patch.958b71b1049a@nixpkgs.nixlore.dev>
In-Reply-To: <329069@nixpkgs.nixlore.dev>
References: <329069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329069/commits/958b71b1049a435267ab82568d752651a1cc8303
X-GitHub-Login: poperigby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: éclairevoyant <848000+eclairevoyant@users.noreply.github.com>
---
 nixos/modules/services/monitoring/scrutiny.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/monitoring/scrutiny.nix b/nixos/modules/services/monitoring/scrutiny.nix
index ab546a829535..c0ead07066ec 100644
--- a/nixos/modules/services/monitoring/scrutiny.nix
+++ b/nixos/modules/services/monitoring/scrutiny.nix
@@ -110,10 +110,9 @@ in
       };
 
       collector = {
-        enable = lib.mkOption {
-          type = bool;
+        enable = mkEnableOption "the Scrutiny metrics collector" // {
           default = cfg.enable;
-          description = "Enable the Scrutiny metrics collector";
+          defaultText = lib.literalExpression "config.services.scrutiny.enable";
         };
 
         package = mkPackageOption pkgs "scrutiny-collector" { };
