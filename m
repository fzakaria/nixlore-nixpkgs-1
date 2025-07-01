From: "Ivan Mincik" <ivan.mincik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nominatim-ui: revert back to mkDerivation
Date: Tue, 01 Jul 2025 10:49:00 +0000
Message-ID: <421464.patch.a5c0272928b6@nixpkgs.nixlore.dev>
In-Reply-To: <421464@nixpkgs.nixlore.dev>
References: <421464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421464/commits/a5c0272928b61a2d9b9b58b1818c38e4656173b2
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Revert from using mkYarnPackage back to mkDerivation due to following
issues:

* couln't make it working with finalAttrs
* required local copy of package.json or did IFD
---
 pkgs/by-name/no/nominatim-ui/package.json | 48 ----------------------
 pkgs/by-name/no/nominatim-ui/package.nix  | 49 +++++++++++++++--------
 2 files changed, 33 insertions(+), 64 deletions(-)
 delete mode 100644 pkgs/by-name/no/nominatim-ui/package.json

diff --git a/pkgs/by-name/no/nominatim-ui/package.json b/pkgs/by-name/no/nominatim-ui/package.json
deleted file mode 100644
index 05d40eb226e0..000000000000
--- a/pkgs/by-name/no/nominatim-ui/package.json
+++ /dev/null
@@ -1,48 +0,0 @@
-{
-    "name": "nominatim-ui",
-    "description": "Debug web interface for Nominatim geocoder",
-    "version": "3.7.1",
-    "license": "GPL-2.0",
-    "scripts": {
-        "build": "rollup -c",
-        "dev": "rollup -c -w",
-        "lint": "eslint --quiet *.js src/ test/",
-        "lint:fix": "eslint --fix *.js src/ test/",
-        "test": "rollup -c && mocha --recursive test/",
-        "start": "static-server dist"
-    },
-    "devDependencies": {
-        "@eslint/eslintrc": "^3.1.0",
-        "@eslint/js": "^9.12.0",
-        "@rollup/plugin-commonjs": "^28.0",
-        "@rollup/plugin-node-resolve": "^16.0",
-        "eslint": "^9.0",
-        "eslint-config-prettier": "^10.1.2",
-        "eslint-plugin-import": "^2.22.1",
-        "eslint-plugin-mocha": "^11.0",
-        "eslint-plugin-prettier": "^5.2.6",
-        "eslint-plugin-security": "^3.0.1",
-        "eslint-plugin-svelte": "^3.5.0",
-        "fs-extra": "^11.0.0",
-        "globals": "^16.0.0",
-        "http": "^0.0.1-security",
-        "http-proxy": "^1.18.1",
-        "mocha": "^11.0",
-        "puppeteer": "^24.0",
-        "rollup": "^4.22.4",
-        "rollup-plugin-css-only": "^4.3.0",
-        "rollup-plugin-livereload": "^2.0.0",
-        "rollup-plugin-svelte": "^7.0.0",
-        "rollup-plugin-terser": "^7.0.0",
-        "static-server": "^2.2.1",
-        "svelte": "^5.0.0"
-    },
-    "dependencies": {
-        "bootstrap": "^5.0.0",
-        "escape-html": "^1.0.3",
-        "leaflet": "1.9.4",
-        "leaflet-minimap": "^3.6.1",
-        "timeago.js": "^4.0.2"
-    },
-    "type": "module"
-}
diff --git a/pkgs/by-name/no/nominatim-ui/package.nix b/pkgs/by-name/no/nominatim-ui/package.nix
index 2563b8d8ed54..323be48ae2cc 100644
--- a/pkgs/by-name/no/nominatim-ui/package.nix
+++ b/pkgs/by-name/no/nominatim-ui/package.nix
@@ -1,21 +1,21 @@
 {
   lib,
+  stdenv,
   fetchFromGitHub,
   fetchYarnDeps,
-  mkYarnPackage,
+  writableTmpDirAsHomeHook,
   writeText,
 
+  fixup-yarn-lock,
+  nodejs,
+  yarn,
+
   # Custom application configuration placed to theme/config.theme.js file
   # For the list of available configuration options see
   # https://github.com/osm-search/nominatim-ui/blob/master/dist/config.defaults.js
   customConfig ? null,
 }:
 
-# Notes for the upgrade:
-# * Download the tarball of the new version to use.
-# * Replace new `package.json` here.
-# * Update `version`+`hash` and rebuild.
-
 let
   configFile =
     if customConfig != null then
@@ -26,23 +26,42 @@ let
         Nominatim_Config.Nominatim_API_Endpoint='https://127.0.0.1/';
       '';
 in
-mkYarnPackage rec {
+
+stdenv.mkDerivation (finalAttrs: {
   pname = "nominatim-ui";
   version = "3.7.1";
 
   src = fetchFromGitHub {
     owner = "osm-search";
     repo = "nominatim-ui";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-TliTWDKdIp7Z0uYw5P65i06NQAUNwNymUsSYrihVZFE=";
   };
 
   offlineCache = fetchYarnDeps {
-    yarnLock = "${src}/yarn.lock";
+    yarnLock = "${finalAttrs.src}/yarn.lock";
     hash = "sha256-IqwsXEd9RSJhkA4BONTJT4xYMTyG9+zddIpD47v6AFc=";
   };
 
-  packageJSON = ./package.json;
+  nativeBuildInputs = [
+    writableTmpDirAsHomeHook
+
+    fixup-yarn-lock
+    nodejs
+    yarn
+  ];
+
+  configurePhase = ''
+    runHook preConfigure
+
+    yarn config --offline set yarn-offline-mirror $offlineCache
+    fixup-yarn-lock yarn.lock
+
+    yarn install --offline --frozen-lockfile --frozen-engines --ignore-scripts
+    patchShebangs node_modules
+
+    runHook postConfigure
+  '';
 
   buildPhase = ''
     runHook preBuild
@@ -53,19 +72,17 @@ mkYarnPackage rec {
   '';
 
   preInstall = ''
-    ln --symbolic ${configFile} deps/nominatim-ui/dist/theme/config.theme.js
+    ln --symbolic ${configFile} dist/theme/config.theme.js
   '';
 
   installPhase = ''
     runHook preInstall
 
-    cp --archive deps/nominatim-ui/dist $out
+    cp --archive dist $out
 
     runHook postInstall
   '';
 
-  doDist = false;
-
   meta = {
     description = "Debugging user interface for Nominatim geocoder";
     homepage = "https://github.com/osm-search/nominatim-ui";
@@ -74,6 +91,6 @@ mkYarnPackage rec {
       geospatial
       ngi
     ];
-    changelog = "https://github.com/osm-search/nominatim-ui/releases/tag/v${version}";
+    changelog = "https://github.com/osm-search/nominatim-ui/releases/tag/v${finalAttrs.version}";
   };
-}
+})
