From: =?utf-8?q?=E0=B9=82=E0=B8=97=E0=B8=AA=E0=B8=BA=E0=B8=95=E0=B8=B1=E0=B8=A5?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/13] nixos/h2o: remove mode option as a potential footgun
Date: Wed, 19 Feb 2025 09:04:40 +0000
Message-ID: <383282.patch.1deab8b46662@nixpkgs.nixlore.dev>
In-Reply-To: <383282@nixpkgs.nixlore.dev>
References: <383282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383282/commits/1deab8b4666206495e69640c8ad3bce4087d418f
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/web-servers/h2o/default.nix      | 28 ++++---------------
 1 file changed, 6 insertions(+), 22 deletions(-)

diff --git a/nixos/modules/services/web-servers/h2o/default.nix b/nixos/modules/services/web-servers/h2o/default.nix
index 5470748911f8..3455ed5c9358 100644
--- a/nixos/modules/services/web-servers/h2o/default.nix
+++ b/nixos/modules/services/web-servers/h2o/default.nix
@@ -123,19 +123,6 @@ in
         example = 8443;
       };
 
-      mode = mkOption {
-        type =
-          with types;
-          nullOr (enum [
-            "daemon"
-            "master"
-            "worker"
-            "test"
-          ]);
-        default = "master";
-        description = "Operating mode of H2O";
-      };
-
       settings = mkOption {
         type = settingsFormat.type;
         default = { };
@@ -246,15 +233,12 @@ in
 
       script =
         let
-          args =
-            [
-              "--conf"
-              "${h2oConfig}"
-            ]
-            ++ lib.optionals (cfg.mode != null) [
-              "--mode"
-              cfg.mode
-            ];
+          args = [
+            "--conf"
+            "${h2oConfig}"
+            "--mode"
+            "master"
+          ];
         in
         ''
           ${lib.getExe cfg.package} ${lib.strings.escapeShellArgs args}
