From: "arcnmx" <git@git.arcn.mx>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/phpfpm: quote string config values
Date: Fri, 10 May 2024 15:16:27 +0000
Message-ID: <310616.patch.8bbf84c1a4b6@nixpkgs.nixlore.dev>
In-Reply-To: <310616@nixpkgs.nixlore.dev>
References: <310616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310616/commits/8bbf84c1a4b68eba0b8dffc2a3f56b8065c908e4
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Avoid treating strings such as `"yes"` or `"false"` as keywords:
https://bugs.php.net/bug.php?id=69851
---
 .../services/web-servers/phpfpm/default.nix   |  2 ++
 nixos/tests/php/fpm.nix                       | 19 ++++++++++++++++++-
 2 files changed, 20 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-servers/phpfpm/default.nix b/nixos/modules/services/web-servers/phpfpm/default.nix
index ca77a0838f55..5d76661f6232 100644
--- a/nixos/modules/services/web-servers/phpfpm/default.nix
+++ b/nixos/modules/services/web-servers/phpfpm/default.nix
@@ -10,6 +10,8 @@ let
   toStr = value:
     if true == value then "yes"
     else if false == value then "no"
+    # escape according to https://www.php.net/manual/en/function.parse-ini-file.php
+    else if isString value then ''"${escape [ "\"" "\\" "$" ] value}"''
     else toString value;
 
   fpmCfgFile = pool: poolOpts: pkgs.writeText "phpfpm-${pool}.conf" ''
diff --git a/nixos/tests/php/fpm.nix b/nixos/tests/php/fpm.nix
index 64b61a377e28..cc1f6ad818e9 100644
--- a/nixos/tests/php/fpm.nix
+++ b/nixos/tests/php/fpm.nix
@@ -10,7 +10,15 @@ import ../make-test-python.nix ({ pkgs, lib, php, ... }: {
 
       virtualHosts."phpfpm" =
         let
-          testdir = pkgs.writeTextDir "web/index.php" "<?php phpinfo();";
+          testdir = pkgs.writeTextDir "web/index.php" ''
+            <?php
+              phpinfo();
+              $envNames = [ 'keyword', 'characters', 'quoted' ];
+              foreach ($envNames as $env) {
+                echo "<!-- $env=''${_SERVER[$env]} -->";
+              }
+            ?>
+          '';
         in
         {
           root = "${testdir}/web";
@@ -41,6 +49,12 @@ import ../make-test-python.nix ({ pkgs, lib, php, ... }: {
         "pm.min_spare_servers" = 1;
         "pm.start_servers" = 2;
       };
+      phpEnv = {
+        # check that keywords and special characters are escaped properly
+        keyword = "false";
+        characters = "^ \${hi} \\";
+        quoted = "\"'";
+      };
     };
   };
   testScript = { ... }: ''
@@ -50,6 +64,9 @@ import ../make-test-python.nix ({ pkgs, lib, php, ... }: {
     # Check so we get an evaluated PHP back
     response = machine.succeed("curl -fvvv -s http://127.0.0.1:80/")
     assert "PHP Version ${php.version}" in response, "PHP version not detected"
+    assert "keyword=false --" in response, "phpEnv.keyword not detected"
+    assert "characters=^ ''${hi} \\ --" in response, "phpEnv.characters not detected"
+    assert "quoted=\"' --" in response, "phpEnv.quoted not detected"
 
     # Check so we have database and some other extensions loaded
     for ext in ["json", "opcache", "pdo_mysql", "pdo_pgsql", "pdo_sqlite", "apcu"]:
