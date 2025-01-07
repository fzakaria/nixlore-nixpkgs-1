From: "Florian Agbuya" <fa@m-labs.ph>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mattermost: build webapp from source
Date: Tue, 07 Jan 2025 07:33:01 +0000
Message-ID: <371709.patch.af48e73f2f2c@nixpkgs.nixlore.dev>
In-Reply-To: <371709@nixpkgs.nixlore.dev>
References: <371709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371709/commits/af48e73f2f2c5a0b97dbd38d5baec7e3402f2f14
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 99947385e7c2a9dc9e5b2870958f1267738b3646)
---
 pkgs/by-name/ma/mattermost/package.nix | 125 ++++++++++++++++++++-----
 1 file changed, 99 insertions(+), 26 deletions(-)

diff --git a/pkgs/by-name/ma/mattermost/package.nix b/pkgs/by-name/ma/mattermost/package.nix
index 8e66e0ebe11d..87bbe8402713 100644
--- a/pkgs/by-name/ma/mattermost/package.nix
+++ b/pkgs/by-name/ma/mattermost/package.nix
@@ -1,9 +1,14 @@
-{ lib
-, buildGoModule
-, fetchFromGitHub
-, nix-update-script
-, fetchurl
-, nixosTests
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  buildNpmPackage,
+  nix-update-script,
+  npm-lockfile-fix,
+  fetchNpmDeps,
+  diffutils,
+  jq,
+  nixosTests,
 }:
 
 buildGoModule rec {
@@ -18,28 +23,82 @@ buildGoModule rec {
     owner = "mattermost";
     repo = "mattermost";
     rev = "v${version}";
-    hash = "sha256-5nUzUnVWVBnQErbMJeSe2ZxCcdcHSmT34JXjFlRMW/s=";
+    hash = "sha256-G9RYktnnVXdhNWp8q+bNbdlHB9ZOGtnESnZVOA7lDvE=";
+    postFetch = ''
+      cd $out/webapp
+
+      # Remove "+..." suffixes on versions.
+      ${lib.getExe jq} '
+        def desuffix(version): version | gsub("^(?<prefix>[^\\+]+)\\+.*$"; "\(.prefix)");
+        .packages |= map_values(if has("version") then .version = desuffix(.version) else . end)
+      ' < package-lock.json > package-lock.fixed.json
+      ${lib.getExe npm-lockfile-fix} package-lock.fixed.json
+
+      rm -f package-lock.json
+      mv package-lock.fixed.json package-lock.json
+    '';
   };
 
   # Needed because buildGoModule does not support go workspaces yet.
   # We use go 1.22's workspace vendor command, which is not yet available
   # in the default version of go used in nixpkgs, nor is it used by upstream:
   # https://github.com/mattermost/mattermost/issues/26221#issuecomment-1945351597
-  overrideModAttrs = (_: {
+  overrideModAttrs = (
+    _: {
+      buildPhase = ''
+        make setup-go-work
+        go work vendor -e
+      '';
+    }
+  );
+
+  npmDeps = fetchNpmDeps {
+    inherit src;
+    sourceRoot = "${src.name}/webapp";
+    hash = "sha256-ysz38ywGxJ5DXrrcDmcmezKbc5Y7aug9jOWUzHRAs/0=";
+    makeCacheWritable = true;
+    forceGitDeps = true;
+  };
+
+  webapp = buildNpmPackage rec {
+    pname = "mattermost-webapp";
+    inherit version src;
+
+    sourceRoot = "${src.name}/webapp";
+
+    # Remove deprecated image-webpack-loader causing build failures
+    # See: https://github.com/tcoopman/image-webpack-loader#deprecated
+    postPatch = ''
+      substituteInPlace channels/webpack.config.js \
+        --replace-fail 'options: {}' 'options: { disable: true }'
+    '';
+
+    npmDepsHash = npmDeps.hash;
+    makeCacheWritable = true;
+    forceGitDeps = true;
+
+    npmRebuildFlags = [ "--ignore-scripts" ];
+
     buildPhase = ''
-      make setup-go-work
-      go work vendor -e
+      runHook preBuild
+
+      npm run build --workspace=platform/types
+      npm run build --workspace=platform/client
+      npm run build --workspace=platform/components
+      npm run build --workspace=channels
+
+      runHook postBuild
     '';
-  });
 
-  webapp = fetchurl {
-    url = "https://releases.mattermost.com/${version}/mattermost-${version}-linux-amd64.tar.gz";
-    hash = "sha256-yG5GDeuCHv95e+b2xi/UYiCGkV+I3aqj13Qh/YbyOWQ=";
-  };
+    installPhase = ''
+      runHook preInstall
 
-  # Makes nix-update-script pick up the fetchurl for the webapp.
-  # https://github.com/Mic92/nix-update/blob/1.3.1/nix_update/eval.py#L179
-  offlineCache = webapp;
+      mkdir -p $out
+      cp -r channels/dist/* $out
+
+      runHook postInstall
+    '';
+  };
 
   vendorHash = "sha256-Gwv6clnq7ihoFC8ox8iEM5xp/us9jWUrcmqA9/XbxBE=";
 
@@ -64,16 +123,21 @@ buildGoModule rec {
   ];
 
   postInstall = ''
-    tar --strip 1 --directory $out -xf $webapp \
-      mattermost/{client,i18n,fonts,templates,config}
-
-    # For some reason a bunch of these files are executable
-    find $out/{client,i18n,fonts,templates,config} -type f -exec chmod -x {} \;
+    mkdir -p $out/{client,i18n,fonts,templates,config}
+    cp -r ${webapp}/* $out/client/
+    cp -r ${src}/server/i18n/* $out/i18n/
+    cp -r ${src}/server/fonts/* $out/fonts/
+    cp -r ${src}/server/templates/* $out/templates/
+    OUTPUT_CONFIG=$out/config/config.json \
+      go run -tags production ./scripts/config_generator
   '';
 
   passthru = {
     updateScript = nix-update-script {
-      extraArgs = [ "--version-regex" "^v(9\\.11\\.[0-9]+)$" ];
+      extraArgs = [
+        "--version-regex"
+        "^v(9\.11\.[0-9]+)$"
+      ];
     };
     tests.mattermost = nixosTests.mattermost;
   };
@@ -81,8 +145,17 @@ buildGoModule rec {
   meta = with lib; {
     description = "Mattermost is an open source platform for secure collaboration across the entire software development lifecycle";
     homepage = "https://www.mattermost.org";
-    license = with licenses; [ agpl3Only asl20 ];
-    maintainers = with maintainers; [ ryantm numinit kranzes mgdelacroix ];
+    license = with licenses; [
+      agpl3Only
+      asl20
+    ];
+    maintainers = with maintainers; [
+      ryantm
+      numinit
+      kranzes
+      mgdelacroix
+      fsagbuya
+    ];
     mainProgram = "mattermost";
   };
 }
