From: "WxNzEMof" <143541718+WxNzEMof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.playwright: Add PLAYWRIGHT_BROWSERS_PATH to build environment
Date: Thu, 26 Dec 2024 18:54:42 +0000
Message-ID: <368391.patch.a1952a6083d1@nixpkgs.nixlore.dev>
In-Reply-To: <368391@nixpkgs.nixlore.dev>
References: <368391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368391/commits/a1952a6083d1f4d66c24dd813083e2530d2d7611
X-GitHub-Login: the-sun-will-rise-tomorrow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows writing self-contained Python scripts (using a nix-shell
shebang), without requiring a separate shell.nix which sets
PLAYWRIGHT_BROWSERS_PATH to pkgs.playwright-driver.browsers.
---
 .../python-modules/playwright/default.nix        | 16 ++++++++++++++++
 .../python-modules/playwright/test.py            | 10 ++++++++++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/development/python-modules/playwright/test.py

diff --git a/pkgs/development/python-modules/playwright/default.nix b/pkgs/development/python-modules/playwright/default.nix
index 08462f56a616..c137b8f66bce 100644
--- a/pkgs/development/python-modules/playwright/default.nix
+++ b/pkgs/development/python-modules/playwright/default.nix
@@ -13,6 +13,9 @@
   setuptools-scm,
   playwright-driver,
   nixosTests,
+  writeText,
+  runCommand,
+  pythonPackages,
   nodejs,
 }:
 
@@ -86,6 +89,16 @@ buildPythonPackage rec {
     pyee
   ];
 
+  setupHook = writeText "setupHook.sh" ''
+    addBrowsersPath () {
+      if [[ ! -v PLAYWRIGHT_BROWSERS_PATH ]] ; then
+        export PLAYWRIGHT_BROWSERS_PATH="${playwright-driver.browsers}"
+      fi
+    }
+
+    addEnvHooks "$targetOffset" addBrowsersPath
+  '';
+
   postInstall = ''
     ln -s ${driver} $out/${python.sitePackages}/playwright/driver
   '';
@@ -101,6 +114,9 @@ buildPythonPackage rec {
       {
         driver = playwright-driver;
         browsers = playwright-driver.browsers;
+        env = runCommand "playwright-env-test" {
+          buildInputs = [ pythonPackages.playwright ];
+        } "python ${./test.py}";
       }
       // lib.optionalAttrs stdenv.hostPlatform.isLinux {
         inherit (nixosTests) playwright-python;
diff --git a/pkgs/development/python-modules/playwright/test.py b/pkgs/development/python-modules/playwright/test.py
new file mode 100644
index 000000000000..3ef73acfdd41
--- /dev/null
+++ b/pkgs/development/python-modules/playwright/test.py
@@ -0,0 +1,10 @@
+import os
+import sys
+
+from playwright.sync_api import sync_playwright
+
+with sync_playwright() as p:
+    browser = p.chromium.launch()
+    context = browser.new_context()
+with open(os.environ["out"], "w") as f:
+    f.write("OK")
