From: "Pyrox" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] gramma: remove in-tree package.json
Date: Fri, 28 Jun 2024 22:50:35 +0000
Message-ID: <323255.patch.e8dc0a92e6c7@nixpkgs.nixlore.dev>
In-Reply-To: <323255@nixpkgs.nixlore.dev>
References: <323255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323255/commits/e8dc0a92e6c77978a6ce4a4d1df8c74b5f7bbde7
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/gramma/package.json | 84 -----------------------------
 pkgs/by-name/gr/gramma/package.nix  |  2 +-
 2 files changed, 1 insertion(+), 85 deletions(-)
 delete mode 100644 pkgs/by-name/gr/gramma/package.json

diff --git a/pkgs/by-name/gr/gramma/package.json b/pkgs/by-name/gr/gramma/package.json
deleted file mode 100644
index 5aa4d87333b0..000000000000
--- a/pkgs/by-name/gr/gramma/package.json
+++ /dev/null
@@ -1,84 +0,0 @@
-{
-  "name": "gramma",
-  "version": "1.6.0",
-  "license": "ISC",
-  "repository": "https://github.com/caderek/gramma",
-  "homepage": "https://caderek.github.io/gramma/",
-  "description": "Command line grammar checker",
-  "main": "src/index.js",
-  "bin": "src/cli.js",
-  "exports": {
-    ".": "./src/index.js",
-    "./esm": "./bundle/gramma.esm.js",
-    "./esm-min": "./bundle/gramma.esm.min.js",
-    "./iife": "./bundle/gramma.min.js"
-  },
-  "types": "src/index.d.ts",
-  "scripts": {
-    "build": "rm -rf bin; yarn run build:win64; yarn run build:macos; yarn run build:linux64; yarn run build:zip; yarn run build:bundles",
-    "build:win64": "pkg -c package.json -t node16-win-x64 --out-path bin/windows64 src/cli.js",
-    "build:macos": "pkg -c package.json -t node16-macos-x64 --out-path bin/macos src/cli.js",
-    "build:linux64": "pkg -c package.json -t node16-linux-x64 --out-path bin/linux64 src/cli.js",
-    "build:bundles": "yarn run build:esm; yarn run build:esm-min; yarn run build:iife",
-    "build:esm": "esbuild src/index.js --bundle --outfile=bundle/gramma.esm.js --format=esm",
-    "build:esm-min": "esbuild src/index.js --bundle --outfile=bundle/gramma.esm.min.js --format=esm --minify",
-    "build:iife": "esbuild src/index.js --bundle --outfile=bundle/gramma.min.js --format=iife --minify --global-name=gramma",
-    "build:zip": "node scripts/zipBinaries.js",
-    "format": "prettier --write \"src/**/*.js\"",
-    "lint": "eslint src/**",
-    "test": "jest",
-    "test:ci": "jest --coverage && cat ./coverage/lcov.info | codacy-coverage",
-    "check:langs": "node scripts/checkLanguagesSupport.js",
-    "prepare": "husky install",
-    "definitions": "tsc"
-  },
-  "keywords": [
-    "grammar",
-    "command-line",
-    "checker"
-  ],
-  "author": "Maciej Cąderek | maciej.caderek@gmail.com",
-  "dependencies": {
-    "cli-progress": "^3.9.1",
-    "decompress": "^4.2.1",
-    "decompress-unzip": "^4.0.1",
-    "dotenv": "^10.0.0",
-    "intercept-stdout": "^0.1.2",
-    "isomorphic-fetch": "^3.0.0",
-    "kleur": "^4.1.4",
-    "portfinder": "^1.0.28",
-    "progress-stream": "^2.0.0",
-    "prompts": "^2.4.1",
-    "query-string": "^7.0.1",
-    "rimraf": "^3.0.2",
-    "tcp-port-used": "^1.0.2",
-    "yargs": "^17.2.1"
-  },
-  "devDependencies": {
-    "@types/jest": "^27.0.2",
-    "codacy-coverage": "^3.4.0",
-    "esbuild": "^0.13.4",
-    "eslint": "^7.32.0",
-    "eslint-config-airbnb": "^18.2.1",
-    "eslint-config-prettier": "^8.3.0",
-    "eslint-plugin-import": "^2.24.2",
-    "eslint-plugin-jsx-a11y": "^6.4.1",
-    "eslint-plugin-react": "^7.26.1",
-    "gramma": "^1.5.0",
-    "husky": "^7.0.0",
-    "jest": "^27.2.4",
-    "pkg": "^5.3.3",
-    "prettier": "^2.4.1",
-    "shelljs": "^0.8.4",
-    "typescript": "^4.4.3"
-  },
-  "jest": {
-    "verbose": true,
-    "testMatch": [
-      "**/?(*.)(spec|test).?(m)js"
-    ]
-  },
-  "engines": {
-    "node": ">=12.0.0"
-  }
-}
diff --git a/pkgs/by-name/gr/gramma/package.nix b/pkgs/by-name/gr/gramma/package.nix
index d5ba331d0003..f07406bee444 100644
--- a/pkgs/by-name/gr/gramma/package.nix
+++ b/pkgs/by-name/gr/gramma/package.nix
@@ -15,7 +15,7 @@
     hash = "sha256-gfBwKpsttdhjD/Opn8251qskURpwLX2S5NSbpwP3hFg=";
   };
 
-  packageJSON = ./package.json;
+  packageJSON = "${src}/package.json";
   offlineCache = fetchYarnDeps {
     yarnLock = "${src}/yarn.lock";
     hash = "sha256-FuR6wUhAaej/vMgjAlICMEj1pPf+7PFrdu2lTFshIkg=";
