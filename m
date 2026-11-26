From: "Pui Yong Qing" <puiyongqing@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] duplicati: 2.4.1.0 -> 2.4.1.2
Date: Thu, 26 Nov 2026 15:23:28 +0000
Message-ID: <593686.patch.2aee0b1c9a1a@nixpkgs.nixlore.dev>
In-Reply-To: <593686@nixpkgs.nixlore.dev>
References: <593686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593686/commits/2aee0b1c9a1aec5b52295eca1757ad42a7be7e7b
X-GitHub-Login: puiyq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/du/duplicati/deps.json   | 13 +++--
 pkgs/by-name/du/duplicati/package.nix | 73 +++++++--------------------
 pkgs/by-name/du/duplicati/update.sh   | 30 ++++-------
 3 files changed, 36 insertions(+), 80 deletions(-)

diff --git a/pkgs/by-name/du/duplicati/deps.json b/pkgs/by-name/du/duplicati/deps.json
index c2993d742a19..4f4f9239399c 100644
--- a/pkgs/by-name/du/duplicati/deps.json
+++ b/pkgs/by-name/du/duplicati/deps.json
@@ -144,6 +144,11 @@
     "version": "2.0.0",
     "hash": "sha256-seyWi9XyRefeldHLUYnX6+AACAwSHq6Yn6Da6ks210A="
   },
+  {
+    "pname": "AWSSDK.SecurityToken",
+    "version": "4.0.100.4",
+    "hash": "sha256-JIeFRw21JYSq6FxWHTaah/iHNlXUzPzlflebgipGVqs="
+  },
   {
     "pname": "Azure.Core",
     "version": "1.53.0",
@@ -221,8 +226,8 @@
   },
   {
     "pname": "Duplicati.StreamUtil",
-    "version": "1.0.5",
-    "hash": "sha256-1+8mCFEbCA6igVMVJW3VMayfxW/Mt72Ukod/+iPbhOw="
+    "version": "1.0.6",
+    "hash": "sha256-5hJwSYSM37EwEgER92UonM3g+SFgnOd+2iRC37jsmEI="
   },
   {
     "pname": "FluentFTP",
@@ -1086,8 +1091,8 @@
   },
   {
     "pname": "SQLite",
-    "version": "3.54.0",
-    "hash": "sha256-gBdMIDIXbX9/wIhXGGgud1QkOd4b8luqs2i0XusKQRU="
+    "version": "3.54.1",
+    "hash": "sha256-oI6hAOAse8alApBfDcdjCmr4zmjfXJbZIDLp77DsUkQ="
   },
   {
     "pname": "sqlite-net-pcl",
diff --git a/pkgs/by-name/du/duplicati/package.nix b/pkgs/by-name/du/duplicati/package.nix
index 81bdc20911ca..4c6acd5835b0 100644
--- a/pkgs/by-name/du/duplicati/package.nix
+++ b/pkgs/by-name/du/duplicati/package.nix
@@ -1,79 +1,41 @@
 {
   lib,
   stdenv,
-  buildNpmPackage,
   buildDotnetModule,
   fetchFromGitHub,
+  fetchurl,
   autoPatchelfHook,
   dotnetCorePackages,
-  npm-lockfile-fix,
-  dart-sass,
   icu,
   openssl,
   krb5,
 }:
 
 let
-  version = "2.4.1.0";
+  version = "2.4.1.2";
   channel = "stable";
-  buildDate = "2026-10-29";
-  ngclientVersion = "0.0.244";
-  ngclientRev = "4c2cb9a067d41e86359e7dcbcb10d8768342dbb5";
-  ngclientHash = "sha256-aeQ6P/SLsQPu2VnIEyouzZa0DHBH91X6kftZ1J0/cDE=";
+  buildDate = "2026-11-30";
+  ngclientVersion = "0.0.251";
+  ngclientHash = "sha512-xfyI0mGJOp2sPqsACky8XVoEMGn1QCYyyLm9ueJXYkyUVVd4GqkR4oCp5qd7NuAKw19FO1YzIyIl27vXP5ImDQ==";
 
-  # from Duplicati/Server/webroot/ngclient/package.json
-  ngclient = buildNpmPackage {
+  ngclient = stdenv.mkDerivation {
     pname = "ngclient";
     version = ngclientVersion;
-    __structuredAttrs = true;
-    strictDeps = true;
-
-    src = fetchFromGitHub {
-      owner = "duplicati";
-      repo = "ngclient";
-      rev = ngclientRev;
+    src = fetchurl {
+      url = "https://registry.npmjs.org/@duplicati/ngclient/-/ngclient-${ngclientVersion}.tgz";
       hash = ngclientHash;
-
-      postFetch = ''
-        ${lib.getExe npm-lockfile-fix} -r $out/package-lock.json
-      '';
     };
 
-    postPatch = ''
-      substituteInPlace package.json \
-        --replace-fail '"build:prod": "bun run gen:font & ng build' \
-                       '"build:prod": "npm run gen:font && ng build' \
-        --replace-fail '"gen:font": "ship-fg' \
-                       '"gen:font": "node node_modules/.bin/ship-fg'
-    '';
-
-    npmDepsHash = "sha256-1Np60bym1z4yTRq/kBgVosqw74b9UFL3ikFqgvGyCWs=";
-
-    npmBuildScript = "build:prod";
-
-    env = {
-      NG_CLI_ANALYTICS = "false";
-      CI = "true";
-    };
-
-    nativeBuildInputs = [ dart-sass ];
+    strictDeps = true;
+    __structuredAttrs = true;
 
-    preBuild = ''
-      # force our dart-sass executable
-      echo "export const compilerCommand = ['dart-sass'];" \
-        > node_modules/sass-embedded/dist/lib/src/compiler-path.js
-    '';
+    dontUnpack = true;
+    dontBuild = true;
+    dontFixup = true;
 
     installPhase = ''
-      runHook preInstall
-
-      mkdir -p $out
-      cp -r dist/ngclient/* $out/
-
-      runHook postInstall
-    '';
-
-    postInstall = ''
+      mkdir -p $out/browser
+      tar --strip-components=1 -xzf "$src" -C "$out/browser"
       substituteInPlace $out/browser/index.html \
           --replace-fail '<base href="/">' '<base href="/ngclient/">'
     '';
@@ -82,13 +44,14 @@ in
 buildDotnetModule {
   pname = "duplicati";
   inherit version channel buildDate;
+  strictDeps = true;
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "duplicati";
     repo = "duplicati";
     tag = "v${version}_${channel}_${buildDate}";
-    hash = "sha256-Hl1NkYona6M3b24PA2C1W1fRgL6+ir5B1P09kgo0Qow=";
+    hash = "sha256-a8Vm7+wX24PamIFBCavmIx6V2v0dC9FuWo7RGiJbL3k=";
     stripRoot = true;
   };
 
@@ -137,7 +100,7 @@ buildDotnetModule {
   ];
 
   postPatch = ''
-    sed -i '/\(Duplicati.ShellExtension\|Duplicati.Library.WindowsModules\|Duplicati.WindowsModulesLoader\).csproj/d' Duplicati.slnx
+    sed -i '/\(Duplicati.ShellExtension\|Duplicati.Library.WindowsModules\|Duplicati.WindowsModulesLoader\|Duplicati.UnitTest\).csproj/d' Duplicati.slnx
 
     rm -rf Duplicati/Server/webroot/ngclient
     ln -s ${ngclient}/browser Duplicati/Server/webroot/ngclient
diff --git a/pkgs/by-name/du/duplicati/update.sh b/pkgs/by-name/du/duplicati/update.sh
index 38101a66a008..dde13086f916 100755
--- a/pkgs/by-name/du/duplicati/update.sh
+++ b/pkgs/by-name/du/duplicati/update.sh
@@ -1,15 +1,13 @@
 #!/usr/bin/env nix-shell
-#!nix-shell -i bash -p curl jq nix-prefetch-github prefetch-npm-deps npm-lockfile-fix
+#!nix-shell -i bash -p curl jq nix-prefetch-github
 
 set -euo pipefail
 
 OWNER=duplicati
 REPO=duplicati
-NGCLIENT_REPO=ngclient
+
 SCRIPT_DIR=$(dirname "$(readlink -f "$0")")
 TARGET="$SCRIPT_DIR/package.nix"
-TMP=$(mktemp -d)
-trap 'rm -rf "$TMP"' EXIT
 
 github_api() {
   if [[ -n ${GITHUB_TOKEN:-} ]]; then
@@ -35,28 +33,18 @@ NGCLIENT_VERSION=$(curl -fsSL \
   "https://raw.githubusercontent.com/$OWNER/$REPO/$TAG/Duplicati/Server/webroot/ngclient/package.json" |
   jq -er '.dependencies["@duplicati/ngclient"]' |
   sed 's/^[^0-9]*//')
-NGCLIENT_REV=$(github_api "https://api.github.com/search/commits?q=repo:$OWNER/$NGCLIENT_REPO+$NGCLIENT_VERSION" |
-  jq -er '.items[0].sha')
-
-NGCLIENT_SRC="$TMP/$NGCLIENT_REPO"
-mkdir -p "$NGCLIENT_SRC"
-curl -fsSL "https://github.com/$OWNER/$NGCLIENT_REPO/archive/$NGCLIENT_REV.tar.gz" |
-  tar -xz -C "$NGCLIENT_SRC" --strip-components=1
-
-npm-lockfile-fix -r "$NGCLIENT_SRC/package-lock.json"
-NGCLIENT_HASH=$(nix hash path --sri "$NGCLIENT_SRC")
-NGCLIENT_NPM_DEPS_HASH=$(prefetch-npm-deps "$NGCLIENT_SRC/package-lock.json")
+NGCLIENT_HASH=$(curl -fsSL \
+  "https://registry.npmjs.org/@duplicati%2fngclient/$NGCLIENT_VERSION" |
+  jq -er '.dist.integrity')
 
-printf 'Duplicati %s (%s, %s)\nngclient %s (%s)\n' \
-  "$VERSION" "$CHANNEL" "$DATE" "$NGCLIENT_VERSION" "$NGCLIENT_REV"
-printf 'Source hash: %s\nngclient hash: %s\nnpmDepsHash: %s\n' \
-  "$HASH" "$NGCLIENT_HASH" "$NGCLIENT_NPM_DEPS_HASH"
+printf 'Duplicati %s (%s, %s)\nngclient %s\n' \
+  "$VERSION" "$CHANNEL" "$DATE" "$NGCLIENT_VERSION"
+printf 'Source hash: %s\nngclient tarball integrity: %s\n' \
+  "$HASH" "$NGCLIENT_HASH"
 
 sed -i \
   -e "/ngclientVersion = /c\  ngclientVersion = \"$NGCLIENT_VERSION\";" \
-  -e "/ngclientRev = /c\  ngclientRev = \"$NGCLIENT_REV\";" \
   -e "/ngclientHash = /c\  ngclientHash = \"$NGCLIENT_HASH\";" \
-  -e "/npmDepsHash = /c\    npmDepsHash = \"$NGCLIENT_NPM_DEPS_HASH\";" \
   -e "/version = \"/c\  version = \"$VERSION\";" \
   -e "/channel = \"/c\  channel = \"$CHANNEL\";" \
   -e "/buildDate = \"/c\  buildDate = \"$DATE\";" \
