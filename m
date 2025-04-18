From: "Anton Mosich" <anton@mosich.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] karma-runner: 6.4.2 -> 6.4.4
Date: Fri, 18 Apr 2025 00:18:15 +0000
Message-ID: <399624.patch.ac30d44b2c78@nixpkgs.nixlore.dev>
In-Reply-To: <399624@nixpkgs.nixlore.dev>
References: <399624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399624/commits/ac30d44b2c7862b9c3be73d5bc6f60801741a18d
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also fixes the currently-broken build
---
 .../ka/karma-runner/fix-package-lock.patch    | 53 -------------------
 pkgs/by-name/ka/karma-runner/package.nix      | 18 ++++---
 2 files changed, 10 insertions(+), 61 deletions(-)
 delete mode 100644 pkgs/by-name/ka/karma-runner/fix-package-lock.patch

diff --git a/pkgs/by-name/ka/karma-runner/fix-package-lock.patch b/pkgs/by-name/ka/karma-runner/fix-package-lock.patch
deleted file mode 100644
index c1a835382513..000000000000
--- a/pkgs/by-name/ka/karma-runner/fix-package-lock.patch
+++ /dev/null
@@ -1,53 +0,0 @@
-diff --git a/package-lock.json b/package-lock.json
-index 413cf4d1..1d03d9f5 100644
---- a/package-lock.json
-+++ b/package-lock.json
-@@ -5226,36 +5226,6 @@
-       "integrity": "sha512-ApcjaOdVTJ7y4r08xI5wIqpvwS48Q0PBG4DJROcEkH1f8MdAiNFyFxz3xoL0LWAVwjrwPYZdVHHxhRHcx/uGLA==",
-       "dev": true
-     },
--    "karma": {
--      "version": "file:",
--      "dev": true,
--      "requires": {
--        "@colors/colors": "1.5.0",
--        "body-parser": "^1.19.0",
--        "braces": "^3.0.2",
--        "chokidar": "^3.5.1",
--        "connect": "^3.7.0",
--        "di": "^0.0.1",
--        "dom-serialize": "^2.2.1",
--        "glob": "^7.1.7",
--        "graceful-fs": "^4.2.6",
--        "http-proxy": "^1.18.1",
--        "isbinaryfile": "^4.0.8",
--        "lodash": "^4.17.21",
--        "log4js": "^6.4.1",
--        "mime": "^2.5.2",
--        "minimatch": "^3.0.4",
--        "mkdirp": "^0.5.5",
--        "qjobs": "^1.2.0",
--        "range-parser": "^1.2.1",
--        "rimraf": "^3.0.2",
--        "socket.io": "^4.4.1",
--        "source-map": "^0.6.1",
--        "tmp": "^0.2.1",
--        "ua-parser-js": "^0.7.30",
--        "yargs": "^16.1.1"
--      }
--    },
-     "karma-browserify": {
-       "version": "7.0.0",
-       "resolved": "https://registry.npmjs.org/karma-browserify/-/karma-browserify-7.0.0.tgz",
-diff --git a/package.json b/package.json
-index 347d9e95..90f6d036 100644
---- a/package.json
-+++ b/package.json
-@@ -471,7 +471,6 @@
-     "eslint-plugin-standard": "^4.0.1",
-     "http2": "^3.3.6",
-     "jasmine-core": "^3.6.0",
--    "karma": ".",
-     "karma-browserify": "^7.0.0",
-     "karma-browserstack-launcher": "^1.6.0",
-     "karma-chai": "^0.1.0",
diff --git a/pkgs/by-name/ka/karma-runner/package.nix b/pkgs/by-name/ka/karma-runner/package.nix
index 594267f143ca..7621c6c94350 100644
--- a/pkgs/by-name/ka/karma-runner/package.nix
+++ b/pkgs/by-name/ka/karma-runner/package.nix
@@ -2,27 +2,29 @@
   lib,
   buildNpmPackage,
   fetchFromGitHub,
+  versionCheckHook,
 }:
 
 buildNpmPackage rec {
   pname = "karma";
-  version = "6.4.2";
+  version = "6.4.4";
 
   src = fetchFromGitHub {
     owner = "karma-runner";
     repo = "karma";
-    rev = "v${version}";
-    hash = "sha256-v6IiLz65NS8GwM/FPqRxR5qcFDDu7EqloR0SIensdDI=";
+    tag = "v${version}";
+    hash = "sha256-RfEmzUMzgOY6YG0MBheCgwmwOU3C5G8hybH40gLmsr4=";
   };
 
-  patches = [
-    ./fix-package-lock.patch
-  ];
-
-  npmDepsHash = "sha256-nX4/96WdPEDZ6DASp+AOBbBbHyq+p2zIh2dZUbtmIPI=";
+  npmDepsHash = "sha256-bGtiGLwr9Bmi3Jx2DImpyLhPnxUo7q6YcMCxoxqOkGY=";
 
   env.PUPPETEER_SKIP_CHROMIUM_DOWNLOAD = true;
 
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  doInstallCheck = true;
+
   meta = {
     description = "Spectacular Test Runner for JavaScript";
     homepage = "http://karma-runner.github.io/";
