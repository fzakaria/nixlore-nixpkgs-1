From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/13] nixos/searx: fix lsp findings
Date: Sun, 06 Oct 2024 02:01:19 +0000
Message-ID: <346777.patch.fe8e665cc3f0@nixpkgs.nixlore.dev>
In-Reply-To: <346777@nixpkgs.nixlore.dev>
References: <346777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346777/commits/fe8e665cc3f0078a555a93a21d034eff7e74efda
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/searx.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/networking/searx.nix b/nixos/modules/services/networking/searx.nix
index cc3f11f719e0..8fe160707962 100644
--- a/nixos/modules/services/networking/searx.nix
+++ b/nixos/modules/services/networking/searx.nix
@@ -194,7 +194,7 @@ in
       };
 
       uwsgiConfig = mkOption {
-        type = options.services.uwsgi.instance.type;
+        inherit (options.services.uwsgi.instance) type;
         default = {
           http = ":8080";
         };
@@ -257,7 +257,7 @@ in
             "SEARXNG_SETTINGS_PATH=${cfg.settingsFile}"
           ];
           buffer-size = 32768;
-          pythonPackages = self: [ cfg.package ];
+          pythonPackages = _: [ cfg.package ];
         } // cfg.uwsgiConfig;
       };
     };
@@ -274,7 +274,7 @@ in
             RuntimeDirectoryMode = "750";
           }
           // optionalAttrs (cfg.environmentFile != null) {
-            EnvironmentFile = builtins.toPath cfg.environmentFile;
+            EnvironmentFile = cfg.environmentFile;
           };
         script = generateConfig;
       };
@@ -294,7 +294,7 @@ in
             ExecStart = lib.getExe cfg.package;
           }
           // optionalAttrs (cfg.environmentFile != null) {
-            EnvironmentFile = builtins.toPath cfg.environmentFile;
+            EnvironmentFile = cfg.environmentFile;
           };
         environment = {
           SEARXNG_SETTINGS_PATH = cfg.settingsFile;
