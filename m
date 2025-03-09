From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opendungeons: unstable-2023-03-18 -> 0-unstable-2024-07-27
Date: Sun, 09 Mar 2025 18:43:00 +0000
Message-ID: <388503.patch.e0fb8d8f025f@nixpkgs.nixlore.dev>
In-Reply-To: <388503@nixpkgs.nixlore.dev>
References: <388503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388503/commits/e0fb8d8f025f56174988d19f238590918b659a9b
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opendungeons/package.nix | 43 +++++++++++++++---------
 1 file changed, 27 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/op/opendungeons/package.nix b/pkgs/by-name/op/opendungeons/package.nix
index 7478934a259c..d26b29df2f51 100644
--- a/pkgs/by-name/op/opendungeons/package.nix
+++ b/pkgs/by-name/op/opendungeons/package.nix
@@ -1,15 +1,22 @@
 {
   lib,
   stdenv,
+  ogre_13,
+  cegui,
   fetchFromGitHub,
+
+  # nativeBuildInputs
   cmake,
   pkg-config,
-  ogre_13,
-  cegui,
-  boost,
-  sfml,
-  openal,
+
+  # buildInputs
+  boost183,
   ois,
+  openal,
+  sfml,
+
+  # passthru
+  unstableGitUpdater,
 }:
 
 let
@@ -24,13 +31,13 @@ let
 in
 stdenv.mkDerivation {
   pname = "opendungeons";
-  version = "unstable-2023-03-18";
+  version = "0-unstable-2024-07-27";
 
   src = fetchFromGitHub {
     owner = "paroj";
     repo = "OpenDungeons";
-    rev = "974378d75591214dccbe0fb26e6ec8a40c2156e0";
-    hash = "sha256-vz9cT+rNcyKT3W9I9VRKcFol2SH1FhOhOALALjgKfIE=";
+    rev = "2574db9fbe99aeb6a058b7a27bc191da37978c95";
+    hash = "sha256-EeyLwZmaVzzbxPA4PIooVbw12wYb131x+rnIB8n4fgg=";
   };
 
   patches = [
@@ -51,23 +58,27 @@ stdenv.mkDerivation {
   ];
 
   buildInputs = [
-    ogre'
+    boost183
     cegui'
-    boost
-    sfml
-    openal
+    ogre'
     ois
+    openal
+    sfml
   ];
 
   cmakeFlags = [
-    "-DOD_TREAT_WARNINGS_AS_ERRORS=FALSE"
+    (lib.cmakeBool "OD_TREAT_WARNINGS_AS_ERRORS" false)
   ];
 
-  meta = with lib; {
+  passthru = {
+    updateScript = unstableGitUpdater { };
+  };
+
+  meta = {
     description = "Open source, real time strategy game sharing game elements with the Dungeon Keeper series and Evil Genius";
     mainProgram = "opendungeons";
     homepage = "https://opendungeons.github.io";
-    license = with licenses; [
+    license = with lib.licenses; [
       gpl3Plus
       zlib
       mit
@@ -76,6 +87,6 @@ stdenv.mkDerivation {
       ofl
       cc-by-30
     ];
-    platforms = platforms.linux;
+    platforms = lib.platforms.linux;
   };
 }
