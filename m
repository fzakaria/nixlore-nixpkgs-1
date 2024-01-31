From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] marktext: build from source
Date: Wed, 31 Jan 2024 17:33:59 +0000
Message-ID: <285320.patch.6e2b344dfae5@nixpkgs.nixlore.dev>
In-Reply-To: <285320@nixpkgs.nixlore.dev>
References: <285320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285320/commits/6e2b344dfae51b5d0547670752cd8d566810d19f
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/marktext/default.nix | 81 ++++++++++++++-------
 1 file changed, 55 insertions(+), 26 deletions(-)

diff --git a/pkgs/applications/misc/marktext/default.nix b/pkgs/applications/misc/marktext/default.nix
index bc9418d57838..59c56468478d 100644
--- a/pkgs/applications/misc/marktext/default.nix
+++ b/pkgs/applications/misc/marktext/default.nix
@@ -1,40 +1,70 @@
-{ appimageTools, fetchurl, lib }:
+{ lib
+, stdenv
+, fetchFromGitHub
+, fetchYarnDeps
+, makeWrapper
+, nodejs
+, prefetch-yarn-deps
+, python3
+, yarn
+, electron
+}:
 
-let
+stdenv.mkDerivation (finalAttrs: {
   pname = "marktext";
   version = "0.17.1";
 
-  src = fetchurl {
-    url = "https://github.com/marktext/marktext/releases/download/v${version}/marktext-x86_64.AppImage";
-    sha256 = "2e2555113e37df830ba3958efcccce7020907b12fd4162368cfd906aeda630b7";
+  src = fetchFromGitHub {
+    owner = "marktext";
+    repo = "marktext";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-kCBF0rIYcnTT8YVH0k4F2UF7eXZ+/gFcFU+q3+1WF8A=";
   };
 
-  appimageContents = appimageTools.extractType2 {
-    inherit pname version src;
+  offlineCache = fetchYarnDeps {
+    yarnLock = "${finalAttrs.src}/yarn.lock";
+    hash = "sha256-Jkq40BXC7wNolIfYbK2eu0U3YH7jH+zEnrOxMFz5AVQ=";
   };
-in
-appimageTools.wrapType2 rec {
-  inherit pname version src;
 
-  profile = ''
-    export LC_ALL=C.UTF-8
+  nativeBuildInputs = [
+    makeWrapper
+    nodejs
+    prefetch-yarn-deps
+    python3
+    yarn
+  ];
+
+  configurePhase = ''
+    runHook preConfigure
+
+    export HOME=$(mktemp -d)
+    yarn config --offline set yarn-offline-mirror $offlineCache
+    fixup-yarn-lock yarn.lock
+    yarn --offline --frozen-lockfile --ignore-platform --ignore-scripts --no-progress --non-interactive install
+    patchShebangs node_modules
+
+    runHook postConfigure
   '';
 
-  multiArch = false; # no 32bit needed
-  extraPkgs = p: (appimageTools.defaultFhsEnvArgs.multiPkgs p) ++ [
-    p.libsecret
-    p.xorg.libxkbfile
-  ];
 
-  extraInstallCommands = ''
-    # Strip version from binary name.
-    mv $out/bin/${pname}-${version} $out/bin/${pname}
+  buildPhase = ''
+    runHook preBuild
+
+    yarn --offline build:dev
+    yarn --offline electron-builder \
+      --dir \
+      -c.electronDist=${electron}/libexec/electron \
+      -c.electronVersion=${electron.version}
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
 
-    install -m 444 -D ${appimageContents}/marktext.desktop $out/share/applications/marktext.desktop
-    substituteInPlace $out/share/applications/marktext.desktop \
-      --replace "Exec=AppRun" "Exec=${pname} --"
+    # TODO
 
-    cp -r ${appimageContents}/usr/share/icons $out/share
+    runHook postInstall
   '';
 
   meta = with lib; {
@@ -42,7 +72,6 @@ appimageTools.wrapType2 rec {
     homepage = "https://marktext.app";
     license = licenses.mit;
     maintainers = with maintainers; [ nh2 eduarrrd ];
-    platforms = [ "x86_64-linux" ];
     mainProgram = "marktext";
   };
-}
+})
