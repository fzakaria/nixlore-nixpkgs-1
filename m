From: "Eric Roberts" <eric@ericroberts.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] karakeep: cleanup
Date: Sat, 26 Apr 2025 20:31:40 +0000
Message-ID: <402123.patch.48da61808086@nixpkgs.nixlore.dev>
In-Reply-To: <402123@nixpkgs.nixlore.dev>
References: <402123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402123/commits/48da6180808685429956911efce2e751cee6f8b2
X-GitHub-Login: three
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/karakeep/helpers/karakeep     |  2 +-
 pkgs/by-name/ka/karakeep/helpers/migrate      |  3 +-
 pkgs/by-name/ka/karakeep/helpers/start-web    |  2 +-
 .../by-name/ka/karakeep/helpers/start-workers |  4 +-
 pkgs/by-name/ka/karakeep/package.nix          | 81 +++++++++++--------
 5 files changed, 54 insertions(+), 38 deletions(-)

diff --git a/pkgs/by-name/ka/karakeep/helpers/karakeep b/pkgs/by-name/ka/karakeep/helpers/karakeep
index a749bbdd0b1f..c8a6326e9019 100755
--- a/pkgs/by-name/ka/karakeep/helpers/karakeep
+++ b/pkgs/by-name/ka/karakeep/helpers/karakeep
@@ -2,4 +2,4 @@
 set -eu -o pipefail
 KARAKEEP_LIB_PATH=
 NODEJS=
-exec "$NODEJS/bin/node" "$KARAKEEP_LIB_PATH/apps/cli/dist/index.mjs" "$@"
+exec "$NODEJS/bin/node" "$KARAKEEP_LIB_PATH/cli/index.mjs" "$@"
diff --git a/pkgs/by-name/ka/karakeep/helpers/migrate b/pkgs/by-name/ka/karakeep/helpers/migrate
index 92f4705e5cd7..e842067564cb 100755
--- a/pkgs/by-name/ka/karakeep/helpers/migrate
+++ b/pkgs/by-name/ka/karakeep/helpers/migrate
@@ -2,9 +2,10 @@
 set -eu -o pipefail
 KARAKEEP_LIB_PATH=
 RELEASE=
+NODEJS=
 NODE_ENV=production
 
 [[ -d "$DATA_DIR" ]]	# Ensure DATA_DIR is defined and exists
 
 export RELEASE NODE_ENV
-exec "$KARAKEEP_LIB_PATH/node_modules/.bin/tsx" "$KARAKEEP_LIB_PATH/packages/db/migrate.ts" "$@"
+exec "$NODEJS/bin/node" "$KARAKEEP_LIB_PATH/db_migrations/index.js"
diff --git a/pkgs/by-name/ka/karakeep/helpers/start-web b/pkgs/by-name/ka/karakeep/helpers/start-web
index daa6a93167b3..a69cc7cb0575 100755
--- a/pkgs/by-name/ka/karakeep/helpers/start-web
+++ b/pkgs/by-name/ka/karakeep/helpers/start-web
@@ -8,4 +8,4 @@ NODE_ENV=production
 [[ -d "$DATA_DIR" ]]	# Ensure DATA_DIR is defined and exists
 
 export RELEASE NODE_ENV
-exec "$NODEJS/bin/node" "$KARAKEEP_LIB_PATH/apps/web/.next/standalone/apps/web/server.js"
+exec "$NODEJS/bin/node" "$KARAKEEP_LIB_PATH/web/apps/web/server.js"
diff --git a/pkgs/by-name/ka/karakeep/helpers/start-workers b/pkgs/by-name/ka/karakeep/helpers/start-workers
index 9bb764f6ed3c..4c37af66ff37 100755
--- a/pkgs/by-name/ka/karakeep/helpers/start-workers
+++ b/pkgs/by-name/ka/karakeep/helpers/start-workers
@@ -3,9 +3,9 @@ set -eu -o pipefail
 KARAKEEP_LIB_PATH=
 RELEASE=
 NODE_ENV=production
-NODE_PATH="$KARAKEEP_LIB_PATH/apps/workers"
+NODE_PATH="$KARAKEEP_LIB_PATH/workers"
 
 [[ -d "$DATA_DIR" ]]	# Ensure DATA_DIR is defined and exists
 
 export RELEASE NODE_ENV NODE_PATH
-exec "$KARAKEEP_LIB_PATH/node_modules/.bin/tsx" "$KARAKEEP_LIB_PATH/apps/workers/index.ts"
+exec "$KARAKEEP_LIB_PATH/node_modules/.bin/tsx" "$KARAKEEP_LIB_PATH/workers/index.ts"
diff --git a/pkgs/by-name/ka/karakeep/package.nix b/pkgs/by-name/ka/karakeep/package.nix
index bb9df1978dbd..7ca2a2d4ea3b 100644
--- a/pkgs/by-name/ka/karakeep/package.nix
+++ b/pkgs/by-name/ka/karakeep/package.nix
@@ -9,6 +9,7 @@
   srcOnly,
   removeReferencesTo,
   pnpm_9,
+  ncc,
 }:
 let
   pnpm = pnpm_9;
@@ -35,15 +36,16 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   nativeBuildInputs = [
+    pnpm.configHook
+
     python3
     nodejs
     node-gyp
-    pnpm.configHook
+    ncc
   ];
+
   pnpmDeps = pnpm.fetchDeps {
     inherit (finalAttrs) pname version;
-
-    # We need to pass the patched source code, so pnpm sees the patched version
     src = stdenv.mkDerivation {
       name = "${finalAttrs.pname}-patched-source";
       inherit (finalAttrs) src patches;
@@ -51,52 +53,68 @@ stdenv.mkDerivation (finalAttrs: {
         cp -pr --reflink=auto -- . $out
       '';
     };
-
     hash = "sha256-HZb11CAbnlGSmP/Gxyjncd/RuIWkPv3GvwYs9QZ12Ss=";
   };
-  buildPhase = ''
-    runHook preBuild
-
-    # Based on matrix-appservice-discord
-    pushd node_modules/better-sqlite3
-    npm run build-release --offline "--nodedir=${srcOnly nodejs}"
-    find build -type f -exec ${removeReferencesTo}/bin/remove-references-to -t "${srcOnly nodejs}" {} \;
-    popd
 
+  buildPhase = ''
     export CI=true
+    export NEXT_TELEMETRY_DISABLED=1
+    export PUPPETEER_SKIP_DOWNLOAD=true
 
-    echo "Compiling apps/web..."
-    pushd apps/web
-    pnpm run build
-    popd
+    (
+      # Based on matrix-appservice-discord
+      cd node_modules/better-sqlite3
+      npm run build-release --offline "--nodedir=${srcOnly nodejs}"
+      find build -type f -exec ${removeReferencesTo}/bin/remove-references-to -t "${srcOnly nodejs}" {} \;
+    )
 
-    echo "Building apps/cli"
-    pushd apps/cli
-    pnpm run build
-    popd
+    ( cd apps/web; pnpm run build )
+    ( cd apps/cli; pnpm run build )
+    ( cd packages/db; ncc build migrate.ts -o ./db_migrations )
 
     runHook postBuild
   '';
 
+  preInstall = ''
+    # Remove dev dependencies
+    pnpm --ignore-scripts --prod prune
+
+    # Remove large dependencies that are not necessary during runtime
+    rm -rf node_modules/{@next,next,@swc,react-native,monaco-editor,faker,@typescript-eslint,@microsoft,@typescript-eslint,pdfjs-dist,@hoarder/prettier-config}
+
+    # Remove broken symlinks
+    find . -type l ! -exec test -e {} \; -delete
+  '';
+
   installPhase = ''
     runHook preInstall
 
     mkdir -p $out/share/doc/karakeep
     cp README.md LICENSE $out/share/doc/karakeep
 
-    # Copy necessary files into lib/karakeep while keeping the directory structure
-    LIB_TO_COPY="node_modules apps/web/.next/standalone apps/cli/dist apps/workers packages/db packages/shared packages/trpc"
     KARAKEEP_LIB_PATH="$out/lib/karakeep"
-    for DIR in $LIB_TO_COPY; do
-      mkdir -p "$KARAKEEP_LIB_PATH/$DIR"
-      cp -a $DIR/{.,}* "$KARAKEEP_LIB_PATH/$DIR"
-      chmod -R u+w "$KARAKEEP_LIB_PATH/$DIR"
-    done
+    mkdir -p "$KARAKEEP_LIB_PATH"
+
+    # Shared node_modules (needed for Workers)
+    cp -a ./node_modules "$KARAKEEP_LIB_PATH/node_modules"
+    chmod -R u+w "$KARAKEEP_LIB_PATH/node_modules"
 
-    # NextJS requires static files are copied in a specific way
+    # Workers
+    cp -a ./apps/workers "$KARAKEEP_LIB_PATH/workers"
+    chmod -R u+w "$KARAKEEP_LIB_PATH/workers"
+
+    # Migrations
+    mv ./packages/db/db_migrations "$KARAKEEP_LIB_PATH/db_migrations"
+
+    # Web
     # https://nextjs.org/docs/pages/api-reference/config/next-config-js/output#automatically-copying-traced-files
-    cp -r ./apps/web/public "$KARAKEEP_LIB_PATH/apps/web/.next/standalone/apps/web/"
-    cp -r ./apps/web/.next/static "$KARAKEEP_LIB_PATH/apps/web/.next/standalone/apps/web/.next/"
+    mv ./apps/web/.next/standalone "$KARAKEEP_LIB_PATH/web"
+    cp -r ./apps/web/public "$KARAKEEP_LIB_PATH/web/apps/web/"
+    cp -r ./apps/web/.next/static "$KARAKEEP_LIB_PATH/web/apps/web/.next/"
+
+    # CLI
+    mkdir -p "$KARAKEEP_LIB_PATH/cli"
+    mv apps/cli/dist/index.mjs "$KARAKEEP_LIB_PATH/cli/index.mjs"
 
     # Copy and patch helper scripts
     for HELPER_SCRIPT in ${./helpers}/*; do
@@ -118,9 +136,6 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   postFixup = ''
-    # Remove large dependencies that are not necessary during runtime
-    rm -rf $out/lib/karakeep/node_modules/{@next,next,@swc,react-native,monaco-editor,faker,@typescript-eslint,@microsoft,@typescript-eslint,pdfjs-dist}
-
     # Remove broken symlinks
     find $out -type l ! -exec test -e {} \; -delete
   '';
