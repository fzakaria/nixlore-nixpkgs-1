From: "Arnout Engelen" <arnout@bzzt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/nextcloud: test with onlyoffice
Date: Thu, 19 Jun 2025 06:28:17 +0000
Message-ID: <418078.patch.2a8d48f417af@nixpkgs.nixlore.dev>
In-Reply-To: <418078@nixpkgs.nixlore.dev>
References: <418078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418078/commits/2a8d48f417af1f45470223f6e4ec990f9b11104d
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfinished, running into https://gitlab.com/qemu-project/qemu/-/issues/2995
---
 .../modules/services/web-apps/onlyoffice.nix  |   6 ++
 nixos/tests/nextcloud/default.nix             |   1 +
 .../tests/nextcloud/onlyoffice-jwt-secret.txt |   1 +
 nixos/tests/nextcloud/with-onlyoffice.nix     | 100 ++++++++++++++++++
 4 files changed, 108 insertions(+)
 create mode 100644 nixos/tests/nextcloud/onlyoffice-jwt-secret.txt
 create mode 100644 nixos/tests/nextcloud/with-onlyoffice.nix

diff --git a/nixos/modules/services/web-apps/onlyoffice.nix b/nixos/modules/services/web-apps/onlyoffice.nix
index 48e51b13bb39..2b8dbc3e1369 100644
--- a/nixos/modules/services/web-apps/onlyoffice.nix
+++ b/nixos/modules/services/web-apps/onlyoffice.nix
@@ -272,6 +272,12 @@ in
             cp -r ${cfg.package}/etc/onlyoffice/documentserver/* /run/onlyoffice/config/
             chmod u+w /run/onlyoffice/config/default.json
 
+            echo 'XXX'
+            cat /run/onlyoffice/config/default.json
+            echo 'YYY'
+            cat /run/onlyoffice/config/production-linux.json
+            echo 'ZZZ'
+
             # Allow members of the onlyoffice group to serve files under /var/lib/onlyoffice/documentserver/App_Data
             chmod g+x /var/lib/onlyoffice/documentserver
 
diff --git a/nixos/tests/nextcloud/default.nix b/nixos/tests/nextcloud/default.nix
index dc0bd933f21d..17444f0e3d43 100644
--- a/nixos/tests/nextcloud/default.nix
+++ b/nixos/tests/nextcloud/default.nix
@@ -135,6 +135,7 @@ let
       ./with-mysql-and-memcached.nix
       ./with-postgresql-and-redis.nix
       ./with-objectstore.nix
+      ./with-onlyoffice.nix
     ];
 in
 listToAttrs (
diff --git a/nixos/tests/nextcloud/onlyoffice-jwt-secret.txt b/nixos/tests/nextcloud/onlyoffice-jwt-secret.txt
new file mode 100644
index 000000000000..4909f9be41cb
--- /dev/null
+++ b/nixos/tests/nextcloud/onlyoffice-jwt-secret.txt
@@ -0,0 +1 @@
+blegh
diff --git a/nixos/tests/nextcloud/with-onlyoffice.nix b/nixos/tests/nextcloud/with-onlyoffice.nix
new file mode 100644
index 000000000000..fc5bdb1616f8
--- /dev/null
+++ b/nixos/tests/nextcloud/with-onlyoffice.nix
@@ -0,0 +1,100 @@
+{
+  name,
+  pkgs,
+  testBase,
+  system,
+  ...
+}:
+
+with import ../../lib/testing-python.nix { inherit system pkgs; };
+runTest (
+  { config, lib, ... }:
+  {
+    inherit name;
+    meta = {
+      maintainers = lib.teams.nextcloud.members;
+    };
+
+    imports = [ testBase ];
+
+    nodes = {
+      nextcloud =
+        { config, pkgs, ... }:
+        {
+          nixpkgs.config.allowUnfreePredicate = pkg: builtins.elem (lib.getName pkg) [
+            "corefonts"
+          ];
+
+          environment.systemPackages = [
+            pkgs.firefox-unwrapped
+          ];
+
+          systemd.tmpfiles.rules = [
+            "d /var/lib/nextcloud-data 0750 nextcloud nginx - -"
+          ];
+
+          services.nextcloud = {
+            enable = true;
+            config.dbtype = "sqlite";
+            datadir = "/var/lib/nextcloud-data";
+            #autoUpdateApps = {
+            #  enable = true;
+            #  startAt = "20:00";
+            #};
+            phpExtraExtensions = all: [ all.bz2 ];
+            extraApps = with config.services.nextcloud.package.packages.apps; {
+              inherit onlyoffice;
+            };
+          };
+          services.onlyoffice = {
+            enable = true;
+            port = 8001;
+            hostname = "onlyoffice.localhost";
+            jwtSecretFile = "${./onlyoffice-jwt-secret.txt}";
+          };
+        };
+    };
+
+    test-helpers.extraTests =
+      { nodes, ... }:
+      let
+        seleniumScript = pkgs.writers.writePython3Bin "selenium-script"
+          {
+            libraries = with pkgs.python3Packages; [ selenium ];
+          }
+          ''
+            # from sys import stderr
+            # from time import time
+            from selenium import webdriver
+            from selenium.webdriver.common.by import By
+            from selenium.webdriver.firefox.options import Options
+            # from selenium.webdriver.support.ui import WebDriverWait
+            # from selenium.webdriver.support import expected_conditions as EC
+      
+            options = Options()
+            options.add_argument("--headless")
+            service = webdriver.FirefoxService(executable_path="${lib.getExe pkgs.geckodriver}")  # noqa: E501
+      
+            driver = webdriver.Firefox(options=options, service=service)
+            driver.implicitly_wait(10)
+            driver.get("https://nextcloud")
+            driver.find_element(By.PARTIAL_LINK_TEXT, "Login").click()
+      
+            driver.close()
+          '';
+      in
+      ''
+        print('XXXX')
+        # import subprocess
+        # subprocess.run(["cat", "/nix/store/jqaxxkl2xnp74sb1r3vj8z921r7c7fhl-onlyoffice-documentserver-8.3.2/etc/onlyoffice/documentserver/default.json"])
+
+        nextcloud.wait_for_unit("onlyoffice-converter.service")
+        nextcloud.wait_for_unit("onlyoffice-docservice.service")
+
+        with subtest("File is in proper nextcloud home"):
+            nextcloud.succeed("test -f ${nodes.nextcloud.services.nextcloud.datadir}/data/root/files/test-shared-file")
+
+        nextcloud.succeed("${lib.getExe seleniumScript}")
+      '';
+  }
+)
