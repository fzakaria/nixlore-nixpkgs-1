From: "Marcel" <me@m4rc3l.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] nixos/hound: cleanup services.hound.enable
Date: Tue, 25 Jun 2024 22:58:30 +0000
Message-ID: <322508.patch.73e7708bee0b@nixpkgs.nixlore.dev>
In-Reply-To: <322508@nixpkgs.nixlore.dev>
References: <322508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322508/commits/73e7708bee0b468494480533445a2136a83bb121
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/search/hound.nix | 8 +-------
 1 file changed, 1 insertion(+), 7 deletions(-)

diff --git a/nixos/modules/services/search/hound.nix b/nixos/modules/services/search/hound.nix
index 059f514234eb..0a6abc61c134 100644
--- a/nixos/modules/services/search/hound.nix
+++ b/nixos/modules/services/search/hound.nix
@@ -11,13 +11,7 @@ in {
 
   options = {
     services.hound = {
-      enable = mkOption {
-        type = types.bool;
-        default = false;
-        description = ''
-          Whether to enable the hound code search daemon.
-        '';
-      };
+      enable = mkEnableOption "hound";
 
       package = mkPackageOption pkgs "hound" { };
 
