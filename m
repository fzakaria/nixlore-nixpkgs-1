From: "Keaton Hasse" <git@keatonhasse.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] jellyseerr: 1.9.2 -> 2.0.1
Date: Thu, 31 Oct 2024 04:24:46 +0000
Message-ID: <352533.patch.9f026257ddfd@nixpkgs.nixlore.dev>
In-Reply-To: <352533@nixpkgs.nixlore.dev>
References: <352533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352533/commits/9f026257ddfd464e9134cd063924b90ee089a9e6
X-GitHub-Login: keatonhasse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/jellyseerr.nix |  4 +-
 pkgs/servers/jellyseerr/default.nix        | 89 ++++++++++------------
 2 files changed, 43 insertions(+), 50 deletions(-)

diff --git a/nixos/modules/services/misc/jellyseerr.nix b/nixos/modules/services/misc/jellyseerr.nix
index e09de7aec50b..ccdcef2951f1 100644
--- a/nixos/modules/services/misc/jellyseerr.nix
+++ b/nixos/modules/services/misc/jellyseerr.nix
@@ -31,10 +31,10 @@ in
       serviceConfig = {
         Type = "exec";
         StateDirectory = "jellyseerr";
-        WorkingDirectory = "${cfg.package}/libexec/jellyseerr/deps/jellyseerr";
+        WorkingDirectory = "${cfg.package}/libexec";
         DynamicUser = true;
         ExecStart = lib.getExe cfg.package;
-        BindPaths = [ "/var/lib/jellyseerr/:${cfg.package}/libexec/jellyseerr/deps/jellyseerr/config/" ];
+        BindPaths = [ "/var/lib/jellyseerr/:${cfg.package}/libexec/config/" ];
         Restart = "on-failure";
         ProtectHome = true;
         ProtectSystem = "strict";
diff --git a/pkgs/servers/jellyseerr/default.nix b/pkgs/servers/jellyseerr/default.nix
index 42f258da608a..79093e90398a 100644
--- a/pkgs/servers/jellyseerr/default.nix
+++ b/pkgs/servers/jellyseerr/default.nix
@@ -1,8 +1,8 @@
 {
   lib,
-  mkYarnPackage,
+  stdenv,
   fetchFromGitHub,
-  fetchYarnDeps,
+  pnpm,
   makeWrapper,
   node-pre-gyp,
   nodejs,
@@ -10,69 +10,62 @@
   sqlite,
 }:
 
-mkYarnPackage rec {
+stdenv.mkDerivation (finalAttrs: rec {
   pname = "jellyseerr";
-  version = "1.9.2";
+  version = "2.0.1";
 
   src = fetchFromGitHub {
     owner = "Fallenbagel";
     repo = "jellyseerr";
     rev = "v${version}";
-    hash = "sha256-TXe/k/pb7idu7G1wGu6TZksnoFQ5/PN0voVlve3k1UI=";
+    hash = "sha256-ZqHm8GeougFGfOeHXit2+2dRMeQrGgt3kFlm7pUxWpg=";
   };
 
-  packageJSON = ./package.json;
-
-  offlineCache = fetchYarnDeps {
-    yarnLock = "${src}/yarn.lock";
-    hash = "sha256-2iRxguxEI+YKm8ddhRgZMvfZuUgQmCK5ER4jMCFJQMQ=";
+  pnpmDeps = pnpm.fetchDeps {
+    inherit (finalAttrs) pname version src;
+    hash = "sha256-F3XjSzPkCersgYgll0trODf4xNbu55PrRXzZjtvWUQw=";
   };
 
   nativeBuildInputs = [
     nodejs
     makeWrapper
+    pnpm.configHook
   ];
 
-  # Fixes "SQLite package has not been found installed" at launch
-  pkgConfig.sqlite3 = {
-    nativeBuildInputs = [
-      node-pre-gyp
-      python3
-      sqlite
-    ];
-    postInstall = ''
-      export CPPFLAGS="-I${nodejs}/include/node"
-      node-pre-gyp install --prefer-offline --build-from-source --nodedir=${nodejs}/include/node --sqlite=${sqlite.dev}
-      rm -r build-tmp-napi-v6
-    '';
-  };
-
-  pkgConfig.bcrypt = {
-    nativeBuildInputs = [
-      node-pre-gyp
-      python3
-    ];
-    postInstall = ''
-      export CPPFLAGS="-I${nodejs}/include/node"
-      node-pre-gyp install --prefer-offline --build-from-source --nodedir=${nodejs}/include/node
-    '';
-  };
+  buildInputs = [
+    node-pre-gyp
+    python3
+    sqlite
+  ];
 
   buildPhase = ''
     runHook preBuild
-    (
-      shopt -s dotglob
-      cd deps/jellyseerr
-      rm -r config/*
-      yarn build
-      rm -r .next/cache
-    )
+    pnpm build
+    pnpm --ignore-scripts prune --prod
     runHook postBuild
   '';
 
+  postBuild = ''
+    export CPPFLAGS="-I${nodejs}/include/node"
+    pushd node_modules/sqlite3
+    node-pre-gyp install --prefer-offline --build-from-source --nodedir=${nodejs}/include/node --sqlite=${sqlite.dev}
+    rm -r build-tmp-napi-v6
+    popd
+    pushd node_modules/bcrypt
+    node-pre-gyp install --prefer-offline --build-from-source --nodedir=${nodejs}/include/node
+    popd
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/{bin,libexec}
+    cp -r {.next,config,dist,node_modules,overseerr-api.yml,package.json,public} $out/libexec
+    runHook postInstall
+  '';
+
   postInstall = ''
     makeWrapper '${nodejs}/bin/node' "$out/bin/jellyseerr" \
-      --add-flags "$out/libexec/jellyseerr/deps/jellyseerr/dist/index.js" \
+      --add-flags "$out/libexec/dist/index.js" \
       --set NODE_ENV production
   '';
 
@@ -80,17 +73,17 @@ mkYarnPackage rec {
 
   passthru.updateScript = ./update.sh;
 
-  meta = with lib; {
+  meta = {
     description = "Fork of overseerr for jellyfin support";
     homepage = "https://github.com/Fallenbagel/jellyseerr";
     longDescription = ''
       Jellyseerr is a free and open source software application for managing
-      requests for your media library. It is a a fork of Overseerr built to
+      requests for your media library. It is a fork of Overseerr built to
       bring support for Jellyfin & Emby media servers!
     '';
-    license = licenses.mit;
-    maintainers = with maintainers; [ camillemndn ];
-    platforms = platforms.linux;
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ camillemndn ];
+    platforms = lib.platforms.linux;
     mainProgram = "jellyseerr";
   };
-}
+})
