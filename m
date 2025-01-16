From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 098/100] electron-source: copy node_headers.tar to new 'header' output
Date: Thu, 16 Jan 2025 14:36:57 +0000
Message-ID: <374317.patch.80a8e64e7f17@nixpkgs.nixlore.dev>
In-Reply-To: <374317@nixpkgs.nixlore.dev>
References: <374317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374317/commits/80a8e64e7f175dfff9377569b8c1022c8982babe
X-GitHub-Login: roomcays
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e045b360f3515cea97092d9fbdba10da0f953dc0)
---
 pkgs/development/tools/electron/common.nix | 32 ++++++++++------------
 1 file changed, 15 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/tools/electron/common.nix b/pkgs/development/tools/electron/common.nix
index 07367857eccd..005fa53c4a03 100644
--- a/pkgs/development/tools/electron/common.nix
+++ b/pkgs/development/tools/electron/common.nix
@@ -3,7 +3,6 @@
   stdenv,
   chromium,
   nodejs,
-  python3,
   fetchYarnDeps,
   fetchNpmDeps,
   fixup-yarn-lock,
@@ -35,7 +34,15 @@ in
 ((chromium.override { upstream-info = info.chromium; }).mkDerivation (base: {
   packageName = "electron";
   inherit (info) version;
-  buildTargets = [ "electron:electron_dist_zip" ];
+  buildTargets = [
+    "electron:copy_node_headers"
+    "electron:electron_dist_zip"
+  ];
+
+  outputs = [
+    "out"
+    "headers"
+  ];
 
   nativeBuildInputs = base.nativeBuildInputs ++ [
     nodejs
@@ -214,6 +221,12 @@ in
     mkdir -p $libExecPath
     unzip -d $libExecPath out/Release/dist.zip
 
+    # Create reproducible tarball, per instructions at https://reproducible-builds.org/docs/archives/
+    tar --sort=name \
+      --mtime="@$SOURCE_DATE_EPOCH" \
+      --owner=0 --group=0 --numeric-owner \
+      -czf $headers -C out/Release/gen node_headers
+
     runHook postInstall
   '';
 
@@ -239,21 +252,6 @@ in
 
   passthru = {
     inherit info fetchedDeps;
-    headers = stdenv.mkDerivation rec {
-      name = "node-v${info.node}-headers.tar.gz";
-      nativeBuildInputs = [ python3 ];
-      src = fetchedDeps."src/third_party/electron_node";
-      buildPhase = ''
-        runHook preBuild
-        make tar-headers
-        runHook postBuild
-      '';
-      installPhase = ''
-        runHook preInstall
-        mv ${name} $out
-        runHook postInstall
-      '';
-    };
   };
 
   meta = with lib; {
