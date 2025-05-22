From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/dex: add `package` option
Date: Thu, 22 May 2025 16:22:23 +0000
Message-ID: <409820.patch.68ac9fc75741@nixpkgs.nixlore.dev>
In-Reply-To: <409820@nixpkgs.nixlore.dev>
References: <409820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409820/commits/68ac9fc75741bf39b59418fd6f7c00deb0937955
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/dex.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-apps/dex.nix b/nixos/modules/services/web-apps/dex.nix
index 37b27ae8f1cd..392a2f5b16b5 100644
--- a/nixos/modules/services/web-apps/dex.nix
+++ b/nixos/modules/services/web-apps/dex.nix
@@ -47,6 +47,8 @@ in
   options.services.dex = {
     enable = mkEnableOption "the OpenID Connect and OAuth2 identity provider";
 
+    package = mkPackageOption pkgs "dex-oidc" { };
+
     environmentFile = mkOption {
       type = types.nullOr types.path;
       default = null;
@@ -84,7 +86,7 @@ in
       '';
       description = ''
         The available options can be found in
-        [the example configuration](https://github.com/dexidp/dex/blob/v${pkgs.dex-oidc.version}/config.yaml.dist).
+        [the example configuration](https://github.com/dexidp/dex/blob/v${cfg.package.version}/config.yaml.dist).
 
         It's also possible to refer to environment variables (defined in [services.dex.environmentFile](#opt-services.dex.environmentFile))
         using the syntax `$VARIABLE_NAME`.
@@ -103,7 +105,7 @@ in
       restartTriggers = restartTriggers;
       serviceConfig =
         {
-          ExecStart = "${pkgs.dex-oidc}/bin/dex serve /run/dex/config.yaml";
+          ExecStart = "${cfg.package}/bin/dex serve /run/dex/config.yaml";
           ExecStartPre = [
             "${pkgs.coreutils}/bin/install -m 600 ${configFile} /run/dex/config.yaml"
             "+${startPreScript}"
