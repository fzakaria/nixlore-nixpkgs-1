From: "Femi Agbabiaka" <femi@femiagbabiaka.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fix: update whitespace
Date: Sat, 09 Nov 2024 01:49:09 +0000
Message-ID: <354657.patch.d4083659b231@nixpkgs.nixlore.dev>
In-Reply-To: <354657@nixpkgs.nixlore.dev>
References: <354657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354657/commits/d4083659b23181902203b953771be2300e6fed0f
X-GitHub-Login: femiagbabiaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/plexamp/darwin.nix  | 34 +++++++++------
 pkgs/applications/audio/plexamp/default.nix | 48 ++++++++++++++++++---
 pkgs/applications/audio/plexamp/linux.nix   | 16 ++++++-
 3 files changed, 76 insertions(+), 22 deletions(-)

diff --git a/pkgs/applications/audio/plexamp/darwin.nix b/pkgs/applications/audio/plexamp/darwin.nix
index f3d9447408d0..5680e78124cd 100644
--- a/pkgs/applications/audio/plexamp/darwin.nix
+++ b/pkgs/applications/audio/plexamp/darwin.nix
@@ -1,18 +1,26 @@
-{ lib, stdenv, fetchurl, pname, meta, version, undmg }:
-
+{
+  lib,
+  stdenv,
+  fetchurl,
+  pname,
+  meta,
+  version,
+  undmg,
+}:
 stdenv.mkDerivation {
   inherit pname version;
 
-  src = if stdenv.hostPlatform.isAarch64 then (
-    fetchurl {
-      url = "https://web.archive.org/web/20241108231325/https://plexamp.plex.tv/plexamp.plex.tv/desktop/Plexamp-${version}-arm64.dmg";
-      hash = "sha256-sXVJaL6E0VK0dNm6BBUqApD1HYwlWg+rQTkltMEK0zI=";
-    }) 
-  else (
-    fetchurl {
-      url = "https://web.archive.org/web/20241108231802/https://plexamp.plex.tv/plexamp.plex.tv/desktop/Plexamp-${version}-x64.dmg";
-      hash = "sha256-3O8xcy2hklOHKiFWzuanlq4MeCyS7DKHJysdqLoSl9Q=";
-    });
+  src =
+    if stdenv.hostPlatform.isAarch64 then
+      (fetchurl {
+        url = "https://web.archive.org/web/20241108231325/https://plexamp.plex.tv/plexamp.plex.tv/desktop/Plexamp-${version}-arm64.dmg";
+        hash = "sha256-sXVJaL6E0VK0dNm6BBUqApD1HYwlWg+rQTkltMEK0zI=";
+      })
+    else
+      (fetchurl {
+        url = "https://web.archive.org/web/20241108231802/https://plexamp.plex.tv/plexamp.plex.tv/desktop/Plexamp-${version}-x64.dmg";
+        hash = "sha256-3O8xcy2hklOHKiFWzuanlq4MeCyS7DKHJysdqLoSl9Q=";
+      });
 
   nativeBuildInputs = [ undmg ];
 
@@ -28,6 +36,6 @@ stdenv.mkDerivation {
   '';
 
   meta = meta // {
-    maintainers = with lib.maintainers; [femiagbabiaka];
+    maintainers = with lib.maintainers; [ femiagbabiaka ];
   };
 }
diff --git a/pkgs/applications/audio/plexamp/default.nix b/pkgs/applications/audio/plexamp/default.nix
index 5bd3cc51f9e8..5423ac9b6308 100644
--- a/pkgs/applications/audio/plexamp/default.nix
+++ b/pkgs/applications/audio/plexamp/default.nix
@@ -1,19 +1,53 @@
-{ lib, stdenv, fetchurl, appimageTools, makeWrapper, callPackage, ... }@args:
+{
+  lib,
+  stdenv,
+  fetchurl,
+  appimageTools,
+  makeWrapper,
+  callPackage,
+  ...
+}@args:
 
 let
   pname = "plexamp";
   version = "4.11.2";
-  extraArgs = removeAttrs args ["callPackage"];
+  extraArgs = removeAttrs args [ "callPackage" ];
 
   meta = with lib; {
     description = "Beautiful Plex music player for audiophiles, curators, and hipsters";
     homepage = "https://plexamp.com/";
     changelog = "https://forums.plex.tv/t/plexamp-release-notes/221280/76";
     license = licenses.unfree;
-    maintainers = with maintainers; [ killercup redhawk synthetica ];
-    platforms = [ "x86_64-linux" "x86_64-darwin" "aarch64-darwin"];
+    maintainers = with maintainers; [
+      killercup
+      redhawk
+      synthetica
+    ];
+    platforms = [
+      "x86_64-linux"
+      "x86_64-darwin"
+      "aarch64-darwin"
+    ];
   };
 
-in if stdenv.hostPlatform.isDarwin
-then callPackage ./darwin.nix (removeAttrs extraArgs ["appimageTools" "makeWrapper"] // { inherit pname version meta; })
-else callPackage ./linux.nix (removeAttrs extraArgs ["lib" "stdenv"] // { inherit pname version meta; })
+in
+if stdenv.hostPlatform.isDarwin then
+  callPackage ./darwin.nix (
+    removeAttrs extraArgs [
+      "appimageTools"
+      "makeWrapper"
+    ]
+    // {
+      inherit pname version meta;
+    }
+  )
+else
+  callPackage ./linux.nix (
+    removeAttrs extraArgs [
+      "lib"
+      "stdenv"
+    ]
+    // {
+      inherit pname version meta;
+    }
+  )
diff --git a/pkgs/applications/audio/plexamp/linux.nix b/pkgs/applications/audio/plexamp/linux.nix
index 221817dac094..9f8e9c1cc002 100644
--- a/pkgs/applications/audio/plexamp/linux.nix
+++ b/pkgs/applications/audio/plexamp/linux.nix
@@ -1,4 +1,11 @@
-{ fetchurl, appimageTools, makeWrapper, pname, version, meta }:
+{
+  fetchurl,
+  appimageTools,
+  makeWrapper,
+  pname,
+  version,
+  meta,
+}:
 let
   src = fetchurl {
     url = "https://plexamp.plex.tv/plexamp.plex.tv/desktop/Plexamp-${version}.AppImage";
@@ -11,7 +18,12 @@ let
   };
 in
 appimageTools.wrapType2 {
-  inherit pname version src meta;
+  inherit
+    pname
+    version
+    src
+    meta
+    ;
 
   extraInstallCommands = ''
     install -m 444 -D ${appimageContents}/plexamp.desktop $out/share/applications/plexamp.desktop
