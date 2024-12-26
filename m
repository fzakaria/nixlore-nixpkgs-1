From: "WxNzEMof" <143541718+WxNzEMof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] playwright-test: Add PLAYWRIGHT_BROWSERS_PATH to build environment
Date: Thu, 26 Dec 2024 18:54:41 +0000
Message-ID: <368391.patch.682e3b71a0c5@nixpkgs.nixlore.dev>
In-Reply-To: <368391@nixpkgs.nixlore.dev>
References: <368391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368391/commits/682e3b71a0c53d9aad6af1f51bc577a67b913c0f
X-GitHub-Login: the-sun-will-rise-tomorrow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows writing self-contained node scripts (using a nix-shell
shebang), without requiring a separate shell.nix which sets
PLAYWRIGHT_BROWSERS_PATH to pkgs.playwright-driver.browsers.
---
 pkgs/development/web/playwright/driver.nix | 19 +++++++++++++++++++
 pkgs/development/web/playwright/test.js    |  8 ++++++++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/development/web/playwright/test.js

diff --git a/pkgs/development/web/playwright/driver.nix b/pkgs/development/web/playwright/driver.nix
index 1058a61d48fb..ad38908c036f 100644
--- a/pkgs/development/web/playwright/driver.nix
+++ b/pkgs/development/web/playwright/driver.nix
@@ -12,6 +12,7 @@
   makeFontsConf,
   makeWrapper,
   runCommand,
+  writeText,
   cacert,
 }:
 let
@@ -191,9 +192,27 @@ let
       runHook postInstall
     '';
 
+    setupHook = writeText "setupHook.sh" ''
+      addBrowsersPath () {
+        if [[ ! -v PLAYWRIGHT_BROWSERS_PATH ]] ; then
+          export PLAYWRIGHT_BROWSERS_PATH="${playwright-core.passthru.browsers}"
+        fi
+      }
+
+      addEnvHooks "$targetOffset" addBrowsersPath
+    '';
+
     meta = playwright.meta // {
       mainProgram = "playwright";
     };
+
+    passthru.tests.env = runCommand "playwright-core-env-test" {
+      buildInputs = [
+        nodejs
+        playwright-core
+        playwright-test
+      ];
+    } "node ${./test.js}";
   });
 
   browsers-mac = stdenv.mkDerivation {
diff --git a/pkgs/development/web/playwright/test.js b/pkgs/development/web/playwright/test.js
new file mode 100644
index 000000000000..2390bfe513b1
--- /dev/null
+++ b/pkgs/development/web/playwright/test.js
@@ -0,0 +1,8 @@
+const playwright = require('playwright');
+const fs = require('fs');
+playwright.chromium.launch()
+    .then((browser) => {
+        console.log('OK');
+        fs.writeFileSync(process.env.out, '');
+        process.exit(0);
+    });
