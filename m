From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nextcloudXXPackages.apps.recognize: use lib.{getExe,getDev},
Date: Wed, 18 Dec 2024 18:31:57 +0000
Message-ID: <366247.patch.28765958d2d4@nixpkgs.nixlore.dev>
In-Reply-To: <366247@nixpkgs.nixlore.dev>
References: <366247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366247/commits/28765958d2d4aeb14a6687b60d2ffa735b816e6f
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fix typo
---
 .../nextcloud/packages/apps/recognize.nix     | 22 ++++++++++---------
 1 file changed, 12 insertions(+), 10 deletions(-)

diff --git a/pkgs/servers/nextcloud/packages/apps/recognize.nix b/pkgs/servers/nextcloud/packages/apps/recognize.nix
index d72fb41600dd..86d648447959 100644
--- a/pkgs/servers/nextcloud/packages/apps/recognize.nix
+++ b/pkgs/servers/nextcloud/packages/apps/recognize.nix
@@ -3,6 +3,8 @@
   fetchurl,
   lib,
   nodejs,
+  node-pre-gyp,
+  node-gyp,
   python3,
   util-linux,
   ffmpeg,
@@ -36,7 +38,7 @@ let
 in
 stdenv.mkDerivation rec {
 
-  pname = "nextcloud-app-recognise";
+  pname = "nextcloud-app-recognize";
   version = currentVersionInfo.version;
 
   srcs =
@@ -80,11 +82,11 @@ stdenv.mkDerivation rec {
     # Replace all occurences of node (and check that we actually remved them all)
     test "$(grep "get[a-zA-Z]*('node_binary'" recognize/lib/**/*.php | wc -l)" -gt 0
     substituteInPlace recognize/lib/**/*.php \
-      --replace-quiet "\$this->settingsService->getSetting('node_binary')" "'${nodejs}/bin/node'" \
-      --replace-quiet "\$this->config->getAppValueString('node_binary', '""')" "'${nodejs}/bin/node'" \
-      --replace-quiet "\$this->config->getAppValueString('node_binary')" "'${nodejs}/bin/node'" \
-      --replace-quiet "\$this->config->getAppValue('node_binary', '""')" "'${nodejs}/bin/node'" \
-      --replace-quiet "\$this->config->getAppValue('node_binary')" "'${nodejs}/bin/node'"
+      --replace-quiet "\$this->settingsService->getSetting('node_binary')" "'${lib.getExe nodejs}'" \
+      --replace-quiet "\$this->config->getAppValueString('node_binary', '""')" "'${lib.getExe nodejs}'" \
+      --replace-quiet "\$this->config->getAppValueString('node_binary')" "'${lib.getExe nodejs}'" \
+      --replace-quiet "\$this->config->getAppValue('node_binary', '""')" "'${lib.getExe nodejs}'" \
+      --replace-quiet "\$this->config->getAppValue('node_binary')" "'${lib.getExe nodejs}'"
     test "$(grep "get[a-zA-Z]*('node_binary'" recognize/lib/**/*.php | wc -l)" -eq 0
 
 
@@ -92,13 +94,13 @@ stdenv.mkDerivation rec {
     # Skip trying to install it... (less warnings in the log)
     sed  -i '/public function run/areturn ; //skip' recognize/lib/Migration/InstallDeps.php
 
-    ln -s ${ffmpeg}/bin/ffmpeg recognize/node_modules/ffmpeg-static/ffmpeg
+    ln -s ${lib.getExe ffmpeg} recognize/node_modules/ffmpeg-static/ffmpeg
   '';
 
   nativeBuildInputs = lib.optionals useLibTensorflow [
     nodejs
-    nodejs.pkgs.node-pre-gyp
-    nodejs.pkgs.node-gyp
+    node-pre-gyp
+    node-gyp
     python3
     util-linux
   ];
@@ -107,7 +109,7 @@ stdenv.mkDerivation rec {
     cd recognize
 
     # Install tfjs dependency
-    export CPPFLAGS="-I${nodejs}/include/node -Ideps/include"
+    export CPPFLAGS="-I${lib.getDev nodejs}/include/node -Ideps/include"
     cd node_modules/@tensorflow/tfjs-node
     node-pre-gyp install --prefer-offline --build-from-source --nodedir=${nodejs}/include/node
     cd -
