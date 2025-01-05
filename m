From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] electron-source: copy node_headers.tar to new 'header' output
Date: Sun, 05 Jan 2025 17:08:58 +0000
Message-ID: <371189.patch.e045b360f351@nixpkgs.nixlore.dev>
In-Reply-To: <371189@nixpkgs.nixlore.dev>
References: <371189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371189/commits/e045b360f3515cea97092d9fbdba10da0f953dc0
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/electron/common.nix | 32 ++++++++++------------
 1 file changed, 15 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/tools/electron/common.nix b/pkgs/development/tools/electron/common.nix
index 24b5bfa0f0e8..854055bbed09 100644
--- a/pkgs/development/tools/electron/common.nix
+++ b/pkgs/development/tools/electron/common.nix
@@ -3,7 +3,6 @@
   stdenv,
   chromium,
   nodejs,
-  python3,
   fetchpatch,
   fetchYarnDeps,
   fetchNpmDeps,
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
@@ -247,6 +254,12 @@ in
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
 
@@ -272,21 +285,6 @@ in
 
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
