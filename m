From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/sing-box: unset deprecated geoip and geosite options by default
Date: Mon, 23 Sep 2024 14:43:08 +0000
Message-ID: <343976.patch.3a661055bb03@nixpkgs.nixlore.dev>
In-Reply-To: <343976@nixpkgs.nixlore.dev>
References: <343976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343976/commits/3a661055bb0378c79e6d2989619968c7b03c88ef
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/networking/sing-box.nix  | 20 -------------------
 1 file changed, 20 deletions(-)

diff --git a/nixos/modules/services/networking/sing-box.nix b/nixos/modules/services/networking/sing-box.nix
index becf8b62eb7e..f5ab12537e96 100644
--- a/nixos/modules/services/networking/sing-box.nix
+++ b/nixos/modules/services/networking/sing-box.nix
@@ -24,26 +24,6 @@ in
       settings = lib.mkOption {
         type = lib.types.submodule {
           freeformType = settingsFormat.type;
-          options = {
-            route = {
-              geoip.path = lib.mkOption {
-                type = lib.types.path;
-                default = "${pkgs.sing-geoip}/share/sing-box/geoip.db";
-                defaultText = lib.literalExpression "\${pkgs.sing-geoip}/share/sing-box/geoip.db";
-                description = ''
-                  The path to the sing-geoip database.
-                '';
-              };
-              geosite.path = lib.mkOption {
-                type = lib.types.path;
-                default = "${pkgs.sing-geosite}/share/sing-box/geosite.db";
-                defaultText = lib.literalExpression "\${pkgs.sing-geosite}/share/sing-box/geosite.db";
-                description = ''
-                  The path to the sing-geosite database.
-                '';
-              };
-            };
-          };
         };
         default = { };
         description = ''
