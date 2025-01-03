From: "aucub" <78630225+aucub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fritzing: 1.0.2 -> 1.0.4
Date: Fri, 03 Jan 2025 00:12:19 +0000
Message-ID: <370429.patch.3a209347c292@nixpkgs.nixlore.dev>
In-Reply-To: <370429@nixpkgs.nixlore.dev>
References: <370429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370429/commits/3a209347c2920bcbf11a5a37c69ed6d365f1438d
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/electronics/fritzing/default.nix  | 39 ++++++++++---------
 1 file changed, 21 insertions(+), 18 deletions(-)

diff --git a/pkgs/applications/science/electronics/fritzing/default.nix b/pkgs/applications/science/electronics/fritzing/default.nix
index 1821ac63a4eb..f0d98e7a823c 100644
--- a/pkgs/applications/science/electronics/fritzing/default.nix
+++ b/pkgs/applications/science/electronics/fritzing/default.nix
@@ -21,33 +21,33 @@
 let
   # SHA256 of the fritzing-parts HEAD on the master branch,
   # which contains the latest stable parts definitions
-  partsSha = "015626e6cafb1fc7831c2e536d97ca2275a83d32";
+  partsSha = "76235099ed556e52003de63522fdd74e61d53a36";
 
   parts = fetchFromGitHub {
     owner = "fritzing";
     repo = "fritzing-parts";
     rev = partsSha;
-    hash = "sha256-5jw56cqxpT/8bf1q551WG53J6Lw5pH0HEtRUoNNMc+A=";
+    hash = "sha256-1QVcPbRBOSYnNFsp7B2OyPXYuPaINRv9yEqGZFd662Y=";
   };
 
   # Header-only library
   svgpp = fetchFromGitHub {
     owner = "svgpp";
     repo = "svgpp";
-    rev = "v1.3.0";
-    hash = "sha256-kJEVnMYnDF7bThDB60bGXalYgpn9c5/JCZkRSK5GoE4=";
+    tag = "v1.3.1";
+    hash = "sha256-nW0ns06XWfUi22nOKZzFKgAOHVIlQqChW8HxUDOFMh4=";
   };
 in
 
 stdenv.mkDerivation {
   pname = "fritzing";
-  version = "1.0.2";
+  version = "1.0.4";
 
   src = fetchFromGitHub {
     owner = "fritzing";
     repo = "fritzing-app";
-    rev = "dbdbe34c843677df721c7b3fc3e32c0f737e7e95";
-    hash = "sha256-Xi5sPU2RGkqh7T+EOvwxJJKKYDhJfccyEZ8LBBTb2s4=";
+    rev = "a8c6ef7cf66f7a42b9b233d6137f1b70a9573a25";
+    hash = "sha256-a/bWAUeDPj3g8BECOlXuqyCi4JgGLLs1605m380Drt0=";
   };
 
   nativeBuildInputs = [
@@ -56,6 +56,7 @@ stdenv.mkDerivation {
     qttools
     wrapQtAppsHook
   ];
+
   buildInputs =
     [
       qtbase
@@ -90,12 +91,14 @@ stdenv.mkDerivation {
     cp -a ${parts}/* parts/
   '';
 
-  env.NIX_CFLAGS_COMPILE = lib.concatStringsSep " " [
-    "-I${lib.getDev quazip}/include/QuaZip-Qt${lib.versions.major qtbase.version}-${quazip.version}"
-    "-I${svgpp}/include"
-    "-I${clipper}/include/polyclipping"
-  ];
-  env.NIX_LDFLAGS = "-lquazip1-qt${lib.versions.major qtbase.version}";
+  env = {
+    NIX_CFLAGS_COMPILE = lib.concatStringsSep " " [
+      "-I${lib.getDev quazip}/include/QuaZip-Qt${lib.versions.major qtbase.version}-${quazip.version}"
+      "-I${svgpp}/include"
+      "-I${clipper}/include/polyclipping"
+    ];
+    NIX_LDFLAGS = "-lquazip1-qt${lib.versions.major qtbase.version}";
+  };
 
   qmakeFlags = [
     "phoenix.pro"
@@ -116,18 +119,18 @@ stdenv.mkDerivation {
       -folder "$out/share/fritzing"
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Open source prototyping tool for Arduino-based projects";
-    homepage = "https://fritzing.org/";
-    license = with licenses; [
+    homepage = "https://fritzing.org";
+    license = with lib.licenses; [
       gpl3
       cc-by-sa-30
     ];
-    maintainers = with maintainers; [
+    maintainers = with lib.maintainers; [
       robberer
       muscaln
     ];
-    platforms = platforms.unix;
+    platforms = lib.platforms.unix;
     mainProgram = "Fritzing";
   };
 }
