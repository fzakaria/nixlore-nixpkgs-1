From: "Pyrox" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] diagnostic-languageserver: remove in-tree package.json
Date: Fri, 28 Jun 2024 22:50:33 +0000
Message-ID: <323255.patch.eb265bf7aae8@nixpkgs.nixlore.dev>
In-Reply-To: <323255@nixpkgs.nixlore.dev>
References: <323255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323255/commits/eb265bf7aae8f85d3800eecfd641b5c90611faa1
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../di/diagnostic-languageserver/package.json | 33 -------------------
 .../di/diagnostic-languageserver/package.nix  |  2 +-
 2 files changed, 1 insertion(+), 34 deletions(-)
 delete mode 100644 pkgs/by-name/di/diagnostic-languageserver/package.json

diff --git a/pkgs/by-name/di/diagnostic-languageserver/package.json b/pkgs/by-name/di/diagnostic-languageserver/package.json
deleted file mode 100644
index 17483d559a2f..000000000000
--- a/pkgs/by-name/di/diagnostic-languageserver/package.json
+++ /dev/null
@@ -1,33 +0,0 @@
-{
-  "name": "diagnostic-languageserver",
-  "version": "1.15.0",
-  "description": "diagnostic language server",
-  "main": "./lib/index.js",
-  "repository": "git@github.com:iamcco/diagnostic-languageserver.git",
-  "author": "iamcco <ooiss@qq.com>",
-  "license": "MIT",
-  "scripts": {
-    "build": "tsc -p ./",
-    "watch": "tsc -w -p ./"
-  },
-  "bin": {
-    "diagnostic-languageserver": "./bin/index.js"
-  },
-  "dependencies": {
-    "commander": "^5.1.0",
-    "find-up": "^4.1.0",
-    "lodash": "^4.17.15",
-    "rxjs": "^6.5.5",
-    "tempy": "^0.7.1",
-    "tslib": "^1.11.2",
-    "vscode-languageserver": "^6.1.1",
-    "vscode-languageserver-textdocument": "^1.0.1",
-    "vscode-uri": "^2.1.1"
-  },
-  "devDependencies": {
-    "@types/lodash": "^4.14.150",
-    "@types/node": "^11.11.3",
-    "ignore": "^5.1.8",
-    "typescript": "^3.8.3"
-  }
-}
diff --git a/pkgs/by-name/di/diagnostic-languageserver/package.nix b/pkgs/by-name/di/diagnostic-languageserver/package.nix
index 81d99c83ac9f..6699dd9c77fd 100644
--- a/pkgs/by-name/di/diagnostic-languageserver/package.nix
+++ b/pkgs/by-name/di/diagnostic-languageserver/package.nix
@@ -15,7 +15,7 @@
     hash = "sha256-EFkvxMvtA5L6ZiDxrZxGnNAphNn/P3ra6ZrslplScZg=";
   };
 
-  packageJSON = ./package.json;
+  packageJSON = "${src}/package.json";
   offlineCache = fetchYarnDeps {
     yarnLock = "${src}/yarn.lock";
     hash = "sha256-T8ppt8EDljtMhGp9i0VleU2Nw3tJexE2ufT6C4EtAz0=";
