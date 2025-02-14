From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "playwright-test: Add PLAYWRIGHT_BROWSERS_PATH to build environment"
Date: Fri, 14 Feb 2025 08:05:11 +0000
Message-ID: <381977.patch.95f49597d76f@nixpkgs.nixlore.dev>
In-Reply-To: <381977@nixpkgs.nixlore.dev>
References: <381977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381977/commits/95f49597d76febdae4c77280565616cc4e38b23c
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/playwright/default.nix     | 16 ----------------
 .../python-modules/playwright/test.py         | 10 ----------
 pkgs/development/web/playwright/driver.nix    | 19 -------------------
 pkgs/development/web/playwright/test.js       |  8 --------
 4 files changed, 53 deletions(-)
 delete mode 100644 pkgs/development/python-modules/playwright/test.py
 delete mode 100644 pkgs/development/web/playwright/test.js

diff --git a/pkgs/development/python-modules/playwright/default.nix b/pkgs/development/python-modules/playwright/default.nix
index aea64bd48a2e..610e9c58b5ce 100644
--- a/pkgs/development/python-modules/playwright/default.nix
+++ b/pkgs/development/python-modules/playwright/default.nix
@@ -13,9 +13,6 @@
   setuptools-scm,
   playwright-driver,
   nixosTests,
-  writeText,
-  runCommand,
-  pythonPackages,
   nodejs,
 }:
 
@@ -84,16 +81,6 @@ buildPythonPackage rec {
     pyee
   ];
 
-  setupHook = writeText "setupHook.sh" ''
-    addBrowsersPath () {
-      if [[ ! -v PLAYWRIGHT_BROWSERS_PATH ]] ; then
-        export PLAYWRIGHT_BROWSERS_PATH="${playwright-driver.browsers}"
-      fi
-    }
-
-    addEnvHooks "$targetOffset" addBrowsersPath
-  '';
-
   postInstall = ''
     ln -s ${driver} $out/${python.sitePackages}/playwright/driver
   '';
@@ -109,9 +96,6 @@ buildPythonPackage rec {
       {
         driver = playwright-driver;
         browsers = playwright-driver.browsers;
-        env = runCommand "playwright-env-test" {
-          buildInputs = [ pythonPackages.playwright ];
-        } "python ${./test.py}";
       }
       // lib.optionalAttrs stdenv.hostPlatform.isLinux {
         inherit (nixosTests) playwright-python;
diff --git a/pkgs/development/python-modules/playwright/test.py b/pkgs/development/python-modules/playwright/test.py
deleted file mode 100644
index 3ef73acfdd41..000000000000
--- a/pkgs/development/python-modules/playwright/test.py
+++ /dev/null
@@ -1,10 +0,0 @@
-import os
-import sys
-
-from playwright.sync_api import sync_playwright
-
-with sync_playwright() as p:
-    browser = p.chromium.launch()
-    context = browser.new_context()
-with open(os.environ["out"], "w") as f:
-    f.write("OK")
diff --git a/pkgs/development/web/playwright/driver.nix b/pkgs/development/web/playwright/driver.nix
index 3cbb71599b01..ab0638768a08 100644
--- a/pkgs/development/web/playwright/driver.nix
+++ b/pkgs/development/web/playwright/driver.nix
@@ -12,7 +12,6 @@
   makeFontsConf,
   makeWrapper,
   runCommand,
-  writeText,
   cacert,
 }:
 let
@@ -189,27 +188,9 @@ let
       runHook postInstall
     '';
 
-    setupHook = writeText "setupHook.sh" ''
-      addBrowsersPath () {
-        if [[ ! -v PLAYWRIGHT_BROWSERS_PATH ]] ; then
-          export PLAYWRIGHT_BROWSERS_PATH="${playwright-core.passthru.browsers}"
-        fi
-      }
-
-      addEnvHooks "$targetOffset" addBrowsersPath
-    '';
-
     meta = playwright.meta // {
       mainProgram = "playwright";
     };
-
-    passthru.tests.env = runCommand "playwright-core-env-test" {
-      buildInputs = [
-        nodejs
-        playwright-core
-        playwright-test
-      ];
-    } "node ${./test.js}";
   });
 
   browsers = lib.makeOverridable (
diff --git a/pkgs/development/web/playwright/test.js b/pkgs/development/web/playwright/test.js
deleted file mode 100644
index 2390bfe513b1..000000000000
--- a/pkgs/development/web/playwright/test.js
+++ /dev/null
@@ -1,8 +0,0 @@
-const playwright = require('playwright');
-const fs = require('fs');
-playwright.chromium.launch()
-    .then((browser) => {
-        console.log('OK');
-        fs.writeFileSync(process.env.out, '');
-        process.exit(0);
-    });
