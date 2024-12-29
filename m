From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] duplicati: 2.0.8.1 -> 2.1.0.2
Date: Sun, 29 Dec 2024 08:28:49 +0000
Message-ID: <369028.patch.737f5c975072@nixpkgs.nixlore.dev>
In-Reply-To: <369028@nixpkgs.nixlore.dev>
References: <369028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369028/commits/737f5c975072c33e7943c475b4970ec0af34769e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3f74154fa125e6edc5a45f843771e04feafe4d84)
---
 pkgs/by-name/du/duplicati/package.nix | 34 ++++++++++++++-------------
 1 file changed, 18 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/du/duplicati/package.nix b/pkgs/by-name/du/duplicati/package.nix
index 83b32d450dd6..aaef3d602b0d 100644
--- a/pkgs/by-name/du/duplicati/package.nix
+++ b/pkgs/by-name/du/duplicati/package.nix
@@ -7,14 +7,16 @@
   makeWrapper,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "duplicati";
-  version = "2.0.8.1";
+  version = "2.1.0.2";
   channel = "beta";
-  build_date = "2024-05-07";
+  build_date = "2024-11-29";
 
   src = fetchzip {
-    url = "https://github.com/duplicati/duplicati/releases/download/v${version}-${version}_${channel}_${build_date}/duplicati-${version}_${channel}_${build_date}.zip";
+    url =
+      with finalAttrs;
+      "https://github.com/duplicati/duplicati/releases/download/v${version}-${version}_${channel}_${build_date}/duplicati-${version}_${channel}_${build_date}.zip";
     hash = "sha256-LmW6yGutxP33ghFqyOLKrGDNCQdr8DDFn/IHigsLpzA=";
     stripRoot = false;
   };
@@ -22,17 +24,17 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ makeWrapper ];
 
   installPhase = ''
-    mkdir -p $out/{bin,share/${pname}-${version}}
-    cp -r * $out/share/${pname}-${version}
-    makeWrapper "${mono}/bin/mono" $out/bin/duplicati-cli \
-      --add-flags "$out/share/${pname}-${version}/Duplicati.CommandLine.exe" \
+    mkdir -p $out/{bin,share/duplicati-${finalAttrs.version}}
+    cp -r * $out/share/duplicati-${finalAttrs.version}
+    makeWrapper "${lib.getExe mono}" $out/bin/duplicati-cli \
+      --add-flags "$out/share/duplicati-${finalAttrs.version}/Duplicati.CommandLine.exe" \
       --prefix LD_LIBRARY_PATH : ${
         lib.makeLibraryPath [
           sqlite
         ]
       }
-    makeWrapper "${mono}/bin/mono" $out/bin/duplicati-server \
-      --add-flags "$out/share/${pname}-${version}/Duplicati.Server.exe" \
+    makeWrapper "${lib.getExe mono}" $out/bin/duplicati-server \
+      --add-flags "$out/share/duplicati-${finalAttrs.version}/Duplicati.Server.exe" \
       --prefix LD_LIBRARY_PATH : ${
         lib.makeLibraryPath [
           sqlite
@@ -40,15 +42,15 @@ stdenv.mkDerivation rec {
       }
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Free backup client that securely stores encrypted, incremental, compressed backups on cloud storage services and remote file servers";
     homepage = "https://www.duplicati.com/";
-    license = licenses.lgpl21;
-    maintainers = with maintainers; [
+    license = lib.licenses.lgpl21;
+    maintainers = with lib.maintainers; [
       nyanloutre
       bot-wxt1221
     ];
-    sourceProvenance = with sourceTypes; [ binaryBytecode ];
-    platforms = platforms.all;
+    sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
+    platforms = lib.platforms.all;
   };
-}
+})
