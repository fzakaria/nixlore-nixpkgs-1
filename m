From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/gancio: fix all defaultText
Date: Tue, 08 Apr 2025 19:14:11 +0000
Message-ID: <397194.patch.b760ece2bfc8@nixpkgs.nixlore.dev>
In-Reply-To: <397194@nixpkgs.nixlore.dev>
References: <397194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397194/commits/b760ece2bfc8d1f1585d5d12569951d7c18a87f9
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise they don't make much context when seen in docs outside of the module
---
 nixos/modules/services/web-apps/gancio.nix | 14 ++++----------
 1 file changed, 4 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/services/web-apps/gancio.nix b/nixos/modules/services/web-apps/gancio.nix
index ea02c7aafd51..c7e10a6e0bf4 100644
--- a/nixos/modules/services/web-apps/gancio.nix
+++ b/nixos/modules/services/web-apps/gancio.nix
@@ -57,7 +57,7 @@ in
             default = "http${
               lib.optionalString config.services.nginx.virtualHosts."${cfg.settings.hostname}".enableACME "s"
             }://${cfg.settings.hostname}";
-            defaultText = lib.literalExpression ''"https://''${cfg.settings.hostname}"'';
+            defaultText = lib.literalExpression ''"https://''${config.services.gancio.settings.hostname}"'';
             example = "https://demo.gancio.org/gancio";
             description = "The full URL under which the server is reachable.";
           };
@@ -89,9 +89,7 @@ in
               readOnly = true;
               type = types.nullOr types.str;
               default = if cfg.settings.db.dialect == "sqlite" then "/var/lib/gancio/db.sqlite" else null;
-              defaultText = ''
-                if cfg.settings.db.dialect == "sqlite" then "/var/lib/gancio/db.sqlite" else null
-              '';
+              defaultText = ''if config.services.gancio.settings.db.dialect == "sqlite" then "/var/lib/gancio/db.sqlite" else null'';
             };
             host = mkOption {
               description = ''
@@ -100,9 +98,7 @@ in
               readOnly = true;
               type = types.nullOr types.str;
               default = if cfg.settings.db.dialect == "postgres" then "/run/postgresql" else null;
-              defaultText = ''
-                if cfg.settings.db.dialect == "postgres" then "/run/postgresql" else null
-              '';
+              defaultText = ''if config.services.gancio.settings.db.dialect == "postgres" then "/run/postgresql" else null'';
             };
             database = mkOption {
               description = ''
@@ -111,9 +107,7 @@ in
               readOnly = true;
               type = types.nullOr types.str;
               default = if cfg.settings.db.dialect == "postgres" then cfg.user else null;
-              defaultText = ''
-                if cfg.settings.db.dialect == "postgres" then cfg.user else null
-              '';
+              defaultText = ''if config.services.gancio.settings.db.dialect == "postgres" then cfg.user else null'';
             };
           };
           log_level = mkOption {
