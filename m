From: "Jonas" <git@finkler.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fiji: add wrapGAppsHook
Date: Mon, 09 Dec 2024 13:37:01 +0000
Message-ID: <363577.patch.f67f8eef13f1@nixpkgs.nixlore.dev>
In-Reply-To: <363577@nixpkgs.nixlore.dev>
References: <363577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363577/commits/f67f8eef13f19072316bcf545f8f5dcb7574c04c
X-GitHub-Login: Jonas-Finkler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/fiji/package.nix | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fi/fiji/package.nix b/pkgs/by-name/fi/fiji/package.nix
index 18a2ebb15d21..d63899330b73 100644
--- a/pkgs/by-name/fi/fiji/package.nix
+++ b/pkgs/by-name/fi/fiji/package.nix
@@ -8,6 +8,7 @@
 , copyDesktopItems
 , runtimeShell
 , unzip
+, wrapGAppsHook3
 }:
 
 stdenv.mkDerivation rec {
@@ -21,7 +22,14 @@ stdenv.mkDerivation rec {
 
   dontBuild = true;
 
-  nativeBuildInputs = [ autoPatchelfHook makeWrapper copyDesktopItems unzip ];
+  nativeBuildInputs = [
+    autoPatchelfHook
+    wrapGAppsHook3
+    makeWrapper
+    copyDesktopItems
+    unzip
+  ];
+
   buildInputs = [ (lib.getLib stdenv.cc.cc) ];
 
   desktopItems = [
@@ -40,6 +48,8 @@ stdenv.mkDerivation rec {
     })
   ];
 
+  dontWrapGApps = true;
+
   installPhase = ''
     runHook preInstall
 
@@ -58,7 +68,8 @@ stdenv.mkDerivation rec {
 
     makeWrapper $out/bin/.fiji-launcher-hack $out/bin/fiji \
       --prefix PATH : ${lib.makeBinPath [ jdk11 ]} \
-      --set JAVA_HOME ${jdk11.home}
+      --set JAVA_HOME ${jdk11.home} \
+      ''${gappsWrapperArgs[@]}
 
     ln $out/fiji/images/icon.png $out/share/pixmaps/fiji.png
 
