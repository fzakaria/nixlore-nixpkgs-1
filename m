From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/18] solarus: 1.6.4 -> 2.0.0
Date: Tue, 27 May 2025 16:22:40 +0000
Message-ID: <411457.patch.73dd253079c6@nixpkgs.nixlore.dev>
In-Reply-To: <411457@nixpkgs.nixlore.dev>
References: <411457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411457/commits/73dd253079c63b08fbea81295584a047499bbeff
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/games/solarus/default.nix  | 29 ++++++++++++++++-------------
 pkgs/top-level/all-packages.nix |  2 +-
 2 files changed, 17 insertions(+), 14 deletions(-)

diff --git a/pkgs/games/solarus/default.nix b/pkgs/games/solarus/default.nix
index 90b988de4796..a2b7bb295a39 100644
--- a/pkgs/games/solarus/default.nix
+++ b/pkgs/games/solarus/default.nix
@@ -1,8 +1,10 @@
 {
   lib,
-  mkDerivation,
+  stdenv,
   fetchFromGitLab,
+  fetchpatch,
   cmake,
+  ninja,
   luajit,
   SDL2,
   SDL2_image,
@@ -12,21 +14,27 @@
   openal,
   libmodplug,
   libvorbis,
-  qtbase,
-  qttools,
 }:
 
-mkDerivation rec {
+stdenv.mkDerivation rec {
   pname = "solarus";
-  version = "1.6.4";
+  version = "2.0.0";
 
   src = fetchFromGitLab {
     owner = "solarus-games";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sbdlf+R9OskDQ5U5rqUX2gF8l/fj0sDJv6BL7H1I1Ng=";
+    sha256 = "sha256-Kfg4pFZrEhsIU4RQlOox3hMpk2PXbOzrkwDElPGnDjA=";
   };
 
+  patches = [
+    # https://gitlab.com/solarus-games/solarus/-/merge_requests/1570
+    (fetchpatch {
+      url = "https://gitlab.com/solarus-games/solarus/-/commit/8e1eee51cbfa5acf2511b059739153065b0ba21d.patch";
+      hash = "sha256-KevGavtUhpHRt85WLh9ApmZ8a+NeWB1zDDHKGT08yhQ=";
+    })
+  ];
+
   outputs = [
     "out"
     "lib"
@@ -35,7 +43,7 @@ mkDerivation rec {
 
   nativeBuildInputs = [
     cmake
-    qttools
+    ninja
   ];
   buildInputs = [
     luajit
@@ -46,19 +54,14 @@ mkDerivation rec {
     openal
     libmodplug
     libvorbis
-    qtbase
     glm
   ];
 
   cmakeFlags = [
     (lib.cmakeFeature "CMAKE_CXX_FLAGS" "-DGLM_ENABLE_EXPERIMENTAL")
+    (lib.cmakeFeature "CMAKE_INSTALL_DATADIR" "${placeholder "lib"}/share")
   ];
 
-  preFixup = ''
-    mkdir $lib/
-    mv $out/lib $lib
-  '';
-
   meta = with lib; {
     description = "Zelda-like ARPG game engine";
     longDescription = ''
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a47316c3b36d..5e3e59e68269 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15290,7 +15290,7 @@ with pkgs;
   };
 
   # solarus and solarus-quest-editor must use the same version of Qt.
-  solarus = libsForQt5.callPackage ../games/solarus { };
+  solarus = callPackage ../games/solarus { };
   solarus-quest-editor = libsForQt5.callPackage ../development/tools/solarus-quest-editor { };
 
   # You still can override by passing more arguments.
