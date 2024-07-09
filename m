From: "Bruno BELANYI" <bruno@belanyi.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixos/nginx-sso: use 'pkgs.formats'
Date: Tue, 09 Jul 2024 13:18:17 +0000
Message-ID: <325838.patch.873d6a92d693@nixpkgs.nixlore.dev>
In-Reply-To: <325838@nixpkgs.nixlore.dev>
References: <325838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325838/commits/873d6a92d6932d378d2bc11dd9699d7fdd9d6114
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/security/nginx-sso.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/security/nginx-sso.nix b/nixos/modules/services/security/nginx-sso.nix
index 11c5c5dd8e78..c8d11c02d071 100644
--- a/nixos/modules/services/security/nginx-sso.nix
+++ b/nixos/modules/services/security/nginx-sso.nix
@@ -5,7 +5,8 @@ with lib;
 let
   cfg = config.services.nginx.sso;
   pkg = getBin cfg.package;
-  configYml = pkgs.writeText "nginx-sso.yml" (builtins.toJSON cfg.configuration);
+  format = pkgs.formats.yaml { };
+  configYml = format.generate "nginx-sso.yml" cfg.configuration;
 in {
   options.services.nginx.sso = {
     enable = mkEnableOption "nginx-sso service";
@@ -13,7 +14,7 @@ in {
     package = mkPackageOption pkgs "nginx-sso" { };
 
     configuration = mkOption {
-      type = types.attrsOf types.unspecified;
+      type = format.type;
       default = {};
       example = literalExpression ''
         {
