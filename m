From: "macronova" <trivial@invariantspace.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/12] Add CMake flag to find Qt6
Date: Fri, 16 Aug 2024 00:53:49 +0000
Message-ID: <334984.patch.35f153ec6e33@nixpkgs.nixlore.dev>
In-Reply-To: <334984@nixpkgs.nixlore.dev>
References: <334984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334984/commits/35f153ec6e334db49ab4252767d8b5956224c442
X-GitHub-Login: Sicheng-Pan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/third-party/wallpaper-engine-plugin/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/kde/third-party/wallpaper-engine-plugin/default.nix b/pkgs/kde/third-party/wallpaper-engine-plugin/default.nix
index 17038ce429d8..6296c19b5124 100644
--- a/pkgs/kde/third-party/wallpaper-engine-plugin/default.nix
+++ b/pkgs/kde/third-party/wallpaper-engine-plugin/default.nix
@@ -1,7 +1,6 @@
 {
   extra-cmake-modules,
   fetchFromGitHub,
-  full,
   kpackage,
   libplasma,
   lib,
@@ -10,6 +9,7 @@
   mpv,
   pkg-config,
   python3,
+  qtbase,
 }:
 mkKdeDerivation {
   pname = "wallpaper-engine-kde-plugin";
@@ -32,13 +32,15 @@ mkKdeDerivation {
 
   extraBuildInputs = [
     extra-cmake-modules
-    full
     libplasma
     lz4
     mpv
   ];
 
-  extraCmakeFlags = [ "-DUSE_PLASMAPKG=ON" ];
+  extraCmakeFlags = [
+    "-DQt6_DIR=${qtbase}/lib/cmake/Qt6"
+    "-DUSE_PLASMAPKG=ON"
+  ];
 
   postInstall =
     let
