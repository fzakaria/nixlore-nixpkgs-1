From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] home-assistant-custom-lovelace-modules.atomic-calendar-revive: init at 10.0.0
Date: Mon, 29 Jul 2024 17:14:34 +0000
Message-ID: <330902.patch.1737d9fa7d79@nixpkgs.nixlore.dev>
In-Reply-To: <330902@nixpkgs.nixlore.dev>
References: <330902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330902/commits/1737d9fa7d790451940e30e6880533a2adf34c9e
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An advanced calendar card for Home Assistant Lovelace.
---
 .../atomic-calendar-revive/default.nix        |  56 +++++++
 .../atomic-calendar-revive/package.json       | 142 ++++++++++++++++++
 .../atomic-calendar-revive/update.sh          |  42 ++++++
 .../custom-lovelace-modules/default.nix       |   2 +
 4 files changed, 242 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/custom-lovelace-modules/atomic-calendar-revive/default.nix
 create mode 100644 pkgs/servers/home-assistant/custom-lovelace-modules/atomic-calendar-revive/package.json
 create mode 100755 pkgs/servers/home-assistant/custom-lovelace-modules/atomic-calendar-revive/update.sh

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/atomic-calendar-revive/default.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/atomic-calendar-revive/default.nix
new file mode 100644
index 000000000000..a9e8e5485c1c
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/atomic-calendar-revive/default.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  mkYarnPackage,
+  fetchYarnDeps,
+  fetchFromGitHub,
+}:
+
+mkYarnPackage rec {
+  pname = "atomic-calendar-revive";
+  version = "10.0.0";
+
+  src = fetchFromGitHub {
+    owner = "totaldebug";
+    repo = "atomic-calendar-revive";
+    rev = "v${version}";
+    hash = "sha256-TaxvxAUcewQH0IMJ0/VjW4+T6squ1tuZIFGn3PE3jhU=";
+  };
+
+  packageJSON = ./package.json;
+
+  offlineCache = fetchYarnDeps {
+    name = "${pname}-yarn-offline-cache";
+    yarnLock = src + "/yarn.lock";
+    hash = "sha256-d3lk3mwgaWMPFl/EDUWH/tUlAC7OfhNycOLbi1GzkfM=";
+  };
+
+  buildPhase = ''
+    runHook preBuild
+
+    yarn run build
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir $out
+    cp ./deps/atomic-calendar-revive/dist/atomic-calendar-revive.js $out
+
+    runHook postInstall
+  '';
+
+  doDist = false;
+
+  passthru.updateScript = ./update.sh;
+
+  meta = with lib; {
+    changelog = "https://github.com/totaldebug/atomic-calendar-revive/releases/tag/v${src.rev}";
+    description = "An advanced calendar card for Home Assistant Lovelace";
+    homepage = "https://github.com/totaldebug/atomic-calendar-revive";
+    license = licenses.mit;
+    maintainers = with maintainers; [ hexa ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/atomic-calendar-revive/package.json b/pkgs/servers/home-assistant/custom-lovelace-modules/atomic-calendar-revive/package.json
new file mode 100644
index 000000000000..c6c7707172b3
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/atomic-calendar-revive/package.json
@@ -0,0 +1,142 @@
+{
+	"name": "atomic-calendar-revive",
+	"version": "10.0.0",
+	"description": "Calendar Card for Home Assistant",
+	"main": "atomic-calendar-revive.js",
+	"scripts": {
+		"lint": "eslint src/*.ts | more ",
+		"lintindex": "eslint src/index.ts | more",
+		"lintindexfix": "eslint src/index.ts --fix",
+		"lintfixall": "eslint src/*.ts --fix",
+		"linteditor": "eslint src/index-editor.ts",
+		"babel": "babel dist/index.js --out-file dist/atomic-calendar-revive.js",
+		"rollup": "rollup -c",
+		"start": "rollup -c --watch --bundleConfigAsCjs",
+		"build": "rollup -c --bundleConfigAsCjs",
+		"watch": "rollup -c rollup-dev.config.mjs  --bundleConfigAsCjs",
+		"commit": "cz"
+	},
+	"repository": {
+		"type": "git",
+		"url": "git+https://github.com/totaldebug/atomic-calendar-revive.git"
+	},
+	"author": "Steven Marks",
+	"license": "ISC",
+	"devDependencies": {
+		"@babel/cli": "^7.24.7",
+		"@babel/core": "^7.24.7",
+		"@babel/plugin-proposal-class-properties": "^7.18.6",
+		"@babel/plugin-proposal-decorators": "^7.24.7",
+		"@babel/plugin-transform-template-literals": "^7.24.7",
+		"@babel/preset-env": "^7.24.7",
+		"@rollup/plugin-babel": "^6.0.4",
+		"@rollup/plugin-commonjs": "^26.0.1",
+		"@rollup/plugin-eslint": "^9.0.5",
+		"@rollup/plugin-json": "^6.1.0",
+		"@rollup/plugin-node-resolve": "^15.2.3",
+		"@rollup/plugin-terser": "^0.4.4",
+		"@semantic-release/changelog": "^6.0.3",
+		"@semantic-release/exec": "^6.0.3",
+		"@semantic-release/git": "^10.0.1",
+		"@typescript-eslint/eslint-plugin": "^7.13.1",
+		"@typescript-eslint/parser": "^7.13.1",
+		"babel-preset-minify": "^0.5.2",
+		"commitizen": "^4.3.0",
+		"conventional-changelog-conventionalcommits": "^8.0.0",
+		"cz-conventional-changelog": "^3.3.0",
+		"eslint": "^9.5.0",
+		"eslint-config-prettier": "^9.1.0",
+		"eslint-import-resolver-typescript": "^3.6.1",
+		"eslint-plugin-import": "^2.29.1",
+		"eslint-plugin-prettier": "^5.1.3",
+		"prettier": "^3.3.2",
+		"rollup": "^4.18.0",
+		"rollup-plugin-serve": "^2.0.3",
+		"rollup-plugin-typescript2": "^0.36.0",
+		"semantic-release": "^24.0.0"
+	},
+	"dependencies": {
+		"@formatjs/icu-messageformat-parser": "^2.7.8",
+		"@lit-labs/scoped-registry-mixin": "^1.0.3",
+		"@lit/reactive-element": "2.0.4",
+		"@material/mwc-formfield": "^0.27.0",
+		"@material/mwc-icon-button": "^0.27.0",
+		"@material/mwc-linear-progress": "^0.27.0",
+		"@material/mwc-list": "^0.27.0",
+		"@material/mwc-menu": "^0.27.0",
+		"@material/mwc-notched-outline": "^0.27.0",
+		"@material/mwc-ripple": "^0.27.0",
+		"@material/mwc-select": "^0.27.0",
+		"@material/mwc-switch": "^0.27.0",
+		"@material/mwc-textfield": "^0.27.0",
+		"@mdi/js": "^7.4.47",
+		"@webcomponents/webcomponentsjs": "^2.8.0",
+		"dayjs": "^1.11.11",
+		"home-assistant-js-websocket": "^9.4.0",
+		"lit": "^3.1.4",
+		"memoize-one": "^6.0.0",
+		"npm": "^10.8.1",
+		"typescript": "^5.5.2"
+	},
+	"resolutions": {
+		"lit": "^3.0.2",
+		"@lit/reactive-element": "2.0.1"
+	},
+	"bugs": {
+		"url": "https://github.com/totaldebug/atomic-calendar-revive/issues"
+	},
+	"homepage": "https://github.com/totaldebug/atomic-calendar-revive#readme",
+	"config": {
+		"commitizen": {
+			"path": "./node_modules/cz-conventional-changelog"
+		}
+	},
+	"release": {
+		"plugins": [
+			[
+				"@semantic-release/commit-analyzer",
+				{
+					"preset": "conventionalcommits"
+				}
+			],
+			[
+				"@semantic-release/release-notes-generator",
+				{
+					"preset": "conventionalcommits"
+				}
+			],
+			[
+				"@semantic-release/npm",
+				{
+					"npmPublish": false
+				}
+			],
+			[
+				"@semantic-release/exec",
+				{
+					"prepareCmd": "yarn run build"
+				}
+			],
+			[
+				"@semantic-release/git",
+				{
+					"assets": [
+						"package.json"
+					],
+					"message": "chore(release): ${nextRelease.version} [skip ci]\n\n${nextRelease.notes}"
+				}
+			],
+			[
+				"@semantic-release/github",
+				{
+					"assets": [
+						{
+							"path": "dist/atomic-calendar-revive.js"
+						}
+					]
+				}
+			],
+			"@semantic-release/changelog"
+		]
+	}
+}
diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/atomic-calendar-revive/update.sh b/pkgs/servers/home-assistant/custom-lovelace-modules/atomic-calendar-revive/update.sh
new file mode 100755
index 000000000000..62d943291b4f
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/atomic-calendar-revive/update.sh
@@ -0,0 +1,42 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p nix-update git
+# shellcheck shell=bash
+
+ROOT=$(git rev-parse --show-toplevel)
+ATTR=home-assistant-custom-lovelace-modules.atomic-calendar-revive
+
+cd "$ROOT" || exit 1
+
+# get current version in nixpkgs
+CURRENT_VERSION=$(nix eval -f ./default.nix --raw "$ATTR")
+
+# get latest release tag
+LATEST_RELEASE=$(curl https://api.github.com/repos/totaldebug/atomic-calendar-revive/releases | jq "[.[] | select(.prerelease == false)][0].tag_name")
+
+# strip version prefix
+LATEST_VERSION=${LATEST_RELEASE//"v"}
+
+# strip quotes
+LATEST_VERSION=${LATEST_VERSION%\"}
+LATEST_VERSION=${LATEST_VERSION#\"}
+
+if [ "$CURRENT_VERSION" = "$LATEST_VERSION" ];
+then
+  echo Already on latest version
+  exit 0
+fi
+
+echo "Updating to ${LATEST_VERSION}"
+
+PKGDIR=$(dirname "$0")
+
+# change to package directory
+cd "$PKGDIR" || exit 1
+
+# update package.json
+echo "https://raw.githubusercontent.com/totaldebug/atomic-calendar-revive/v${LATEST_VERSION}/package.json"
+curl -o ./package.json "https://raw.githubusercontent.com/totaldebug/atomic-calendar-revive/v${LATEST_VERSION}/package.json"
+
+# update package
+cd "$ROOT" || exit 1
+nix-update --version "$LATEST_VERSION" "$ATTR"
diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/default.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/default.nix
index ad49333bbcc8..2613dc80a5a1 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/default.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/default.nix
@@ -6,6 +6,8 @@
 
   apexcharts-card = callPackage ./apexcharts-card { };
 
+  atomic-calendar-revive = callPackage ./atomic-calendar-revive { };
+
   button-card = callPackage ./button-card { };
 
   card-mod = callPackage ./card-mod { };
