From: "arthsmn" <arthsmn@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] kdePackages.wayqt: 0.2.0 -> 0.3.0
Date: Mon, 21 Apr 2025 20:21:35 +0000
Message-ID: <400619.patch.5e6f63e9f875@nixpkgs.nixlore.dev>
In-Reply-To: <400619@nixpkgs.nixlore.dev>
References: <400619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400619/commits/5e6f63e9f8755a8c2afad9a2804cb237b75dc7c6
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/wayqt/default.nix | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/libraries/wayqt/default.nix b/pkgs/development/libraries/wayqt/default.nix
index 3bed9f6fc7bb..a8c77cb48252 100644
--- a/pkgs/development/libraries/wayqt/default.nix
+++ b/pkgs/development/libraries/wayqt/default.nix
@@ -5,7 +5,6 @@
   replaceVars,
   meson,
   pkg-config,
-  qttools,
   ninja,
   qtbase,
   qtwayland,
@@ -14,13 +13,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "wayqt";
-  version = "0.2.0";
+  version = "0.3.0";
 
   src = fetchFromGitLab {
     owner = "desktop-frameworks";
     repo = "wayqt";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-qlRRkqhKlcsd9lzlqfE0V0gjudELyENu4IH1NfO/+pI=";
+    hash = "sha256-FPyHm96LYCTqMZlPrZoSPMeyocDjaCnaYJETH/nazBU=";
   };
 
   patches = [
@@ -33,7 +32,6 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     meson
     pkg-config
-    qttools
     ninja
   ];
 
@@ -43,10 +41,6 @@ stdenv.mkDerivation (finalAttrs: {
     wayland
   ];
 
-  mesonFlags = [
-    "-Duse_qt_version=qt6"
-  ];
-
   dontWrapQtApps = true;
 
   outputs = [
