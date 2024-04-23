From: "vindard" <17693119+vindard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tilt: 0.33.10 -> 0.33.12
Date: Tue, 23 Apr 2024 17:43:53 +0000
Message-ID: <306333.patch.7a8746e0926d@nixpkgs.nixlore.dev>
In-Reply-To: <306333@nixpkgs.nixlore.dev>
References: <306333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306333/commits/7a8746e0926d5c9c14d976837fe99d8233dffa0a
X-GitHub-Login: vindard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/cluster/tilt/assets.nix        | 26 +++++++-----
 .../networking/cluster/tilt/default.nix       |  4 +-
 .../networking/cluster/tilt/yarn.nix          | 41 +++++++++++++++++++
 3 files changed, 59 insertions(+), 12 deletions(-)
 create mode 100644 pkgs/applications/networking/cluster/tilt/yarn.nix

diff --git a/pkgs/applications/networking/cluster/tilt/assets.nix b/pkgs/applications/networking/cluster/tilt/assets.nix
index 8fafcf666d8d..189c359c339f 100644
--- a/pkgs/applications/networking/cluster/tilt/assets.nix
+++ b/pkgs/applications/networking/cluster/tilt/assets.nix
@@ -1,8 +1,8 @@
 { lib
 , stdenvNoCC
 , version, src
-, fetchYarnDeps
-, fixup-yarn-lock, yarn, nodejs
+, yarn-berry, callPackage
+, nodejs
 }:
 
 stdenvNoCC.mkDerivation rec {
@@ -10,11 +10,16 @@ stdenvNoCC.mkDerivation rec {
 
   inherit src version;
 
-  nativeBuildInputs = [ fixup-yarn-lock yarn nodejs ];
+  nativeBuildInputs = [ yarn-berry nodejs ];
 
-  yarnOfflineCache = fetchYarnDeps {
-    yarnLock = "${src}/web/yarn.lock";
-    hash = "sha256-0JpoAQKRmU7P1bzYNR/vqtPjOOSw8wSlNjXl2f6uBrw=";
+  /*
+  Introduced as a temporary hack until 'fetchYarnDeps' is fixed to
+  accommodate yarn berry lockfiles:
+  https://github.com/NixOS/nixpkgs/issues/254369
+  */
+  yarnOfflineCache = callPackage ./yarn.nix {
+    inherit src;
+    hash = "sha256-Z5sTVFyfSVw5soLj7mGjYMWT+51KVqjeaVqKsVD5IUg=";
   };
 
   configurePhase = ''
@@ -24,11 +29,12 @@ stdenvNoCC.mkDerivation rec {
   buildPhase = ''
     runHook preBuild
 
-    yarn config --offline set yarn-offline-mirror $yarnOfflineCache
-
     cd web
-    fixup-yarn-lock yarn.lock
-    yarn install --offline --frozen-lockfile --ignore-engines
+
+    export YARN_ENABLE_TELEMETRY=0
+    ln -sf $yarnOfflineCache /build/source/web/.yarn/cache
+    yarn install --immutable --immutable-cache
+
     patchShebangs node_modules
     export PATH=$PWD/node_modules/.bin:$PATH
     ./node_modules/.bin/react-scripts build
diff --git a/pkgs/applications/networking/cluster/tilt/default.nix b/pkgs/applications/networking/cluster/tilt/default.nix
index 819d3dbc5095..b15c9f1950b2 100644
--- a/pkgs/applications/networking/cluster/tilt/default.nix
+++ b/pkgs/applications/networking/cluster/tilt/default.nix
@@ -5,13 +5,13 @@ let args = rec {
       /* Do not use "dev" as a version. If you do, Tilt will consider itself
         running in development environment and try to serve assets from the
         source tree, which is not there once build completes.  */
-      version = "0.33.10";
+      version = "0.33.12";
 
       src = fetchFromGitHub {
         owner = "tilt-dev";
         repo = "tilt";
         rev = "v${version}";
-        hash = "sha256-LPb2tC3xIGhjiLYkTU+NBIUoqiicO2ORM6Nt1eTnwQs=";
+        hash = "sha256-gZD99wu8RxqWOdIDz3L/OEFvYIS0r2xIpecB4sTRzqg=";
       };
     };
 
diff --git a/pkgs/applications/networking/cluster/tilt/yarn.nix b/pkgs/applications/networking/cluster/tilt/yarn.nix
new file mode 100644
index 000000000000..bba8f6f679ba
--- /dev/null
+++ b/pkgs/applications/networking/cluster/tilt/yarn.nix
@@ -0,0 +1,41 @@
+/*
+Introduced as a temporary hack until 'fetchYarnDeps' is fixed to
+accommodate yarn berry lockfiles:
+https://github.com/NixOS/nixpkgs/issues/254369
+*/
+{
+  stdenvNoCC,
+  yarn-berry,
+  cacert,
+  src,
+  hash,
+}:
+stdenvNoCC.mkDerivation {
+  name = "yarn-deps";
+  nativeBuildInputs = [yarn-berry cacert];
+  inherit src;
+
+  dontInstall = true;
+
+  NODE_EXTRA_CA_CERTS = "${cacert}/etc/ssl/certs/ca-bundle.crt";
+
+  buildPhase = ''
+    cd web
+    mkdir -p $out
+
+    export HOME=$(mktemp -d)
+    echo $HOME
+
+    export YARN_ENABLE_TELEMETRY=0
+    export YARN_COMPRESSION_LEVEL=mixed
+
+    cache="$(yarn config get cacheFolder)"
+    yarn install --immutable --mode skip-build
+
+    cp -r $cache/* $out/
+  '';
+
+  outputHashAlgo = "sha256";
+  outputHash = hash;
+  outputHashMode = "recursive";
+}
