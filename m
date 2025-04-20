From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/24] CuboCore.corefm: 4.5.0 -> 5.0.0
Date: Sun, 20 Apr 2025 01:21:52 +0000
Message-ID: <400220.patch.4a9574916ddc@nixpkgs.nixlore.dev>
In-Reply-To: <400220@nixpkgs.nixlore.dev>
References: <400220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400220/commits/4a9574916ddc136301acf77fb7f40264f358f1ca
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.com/cubocore/coreapps/corefm/-/compare/v4.5.0...v5.0.0
---
 .../misc/cubocore-packages/corefm/default.nix | 27 ++++++++++---------
 pkgs/top-level/cubocore-packages.nix          |  2 +-
 2 files changed, 15 insertions(+), 14 deletions(-)

diff --git a/pkgs/applications/misc/cubocore-packages/corefm/default.nix b/pkgs/applications/misc/cubocore-packages/corefm/default.nix
index 1bdf0f104dee..43407b104869 100644
--- a/pkgs/applications/misc/cubocore-packages/corefm/default.nix
+++ b/pkgs/applications/misc/cubocore-packages/corefm/default.nix
@@ -1,42 +1,43 @@
 {
-  mkDerivation,
   lib,
+  stdenv,
   fetchFromGitLab,
-  qtbase,
+  qt6,
   cmake,
   ninja,
   libcprime,
   libcsys,
 }:
 
-mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "corefm";
-  version = "4.5.0";
+  version = "5.0.0";
 
   src = fetchFromGitLab {
     owner = "cubocore/coreapps";
-    repo = pname;
-    rev = "v${version}";
-    hash = "sha256-mCFFT/vHzfC4jl1I8SkgaX8qu+AFNNcwUZx4eJeE+i4=";
+    repo = "corefm";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-VsnbWknkMJp/2MDXbJuEQomotGqTXhZcUvu+ODJOjdM=";
   };
 
   nativeBuildInputs = [
     cmake
     ninja
+    qt6.wrapQtAppsHook
   ];
 
   buildInputs = [
-    qtbase
+    qt6.qtbase
     libcprime
     libcsys
   ];
 
-  meta = with lib; {
+  meta = {
     description = "Lightwight filemanager from the C Suite";
     mainProgram = "corefm";
     homepage = "https://gitlab.com/cubocore/coreapps/corefm";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ dan4ik605743 ];
-    platforms = platforms.linux;
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ dan4ik605743 ];
+    platforms = lib.platforms.linux;
   };
-}
+})
diff --git a/pkgs/top-level/cubocore-packages.nix b/pkgs/top-level/cubocore-packages.nix
index 79397e844dc8..fbb6a23fbdd8 100644
--- a/pkgs/top-level/cubocore-packages.nix
+++ b/pkgs/top-level/cubocore-packages.nix
@@ -23,7 +23,7 @@ let
         inherit libcprime libcsys;
       };
 
-      corefm = libsForQt5.callPackage ../applications/misc/cubocore-packages/corefm {
+      corefm = callPackage ../applications/misc/cubocore-packages/corefm {
         inherit libcprime libcsys;
       };
 
