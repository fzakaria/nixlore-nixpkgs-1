From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] featherpad: 1.4.1 -> 1.6.1
Date: Mon, 21 Apr 2025 23:17:05 +0000
Message-ID: <400684.patch.e59b8ef3397b@nixpkgs.nixlore.dev>
In-Reply-To: <400684@nixpkgs.nixlore.dev>
References: <400684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400684/commits/e59b8ef3397b433efa81c8f5fd2484dfa95d92fb
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tsujan/FeatherPad/compare/V1.4.1...V1.6.1
---
 .../editors/featherpad/default.nix            | 36 +++++++++----------
 pkgs/top-level/all-packages.nix               |  2 +-
 2 files changed, 18 insertions(+), 20 deletions(-)

diff --git a/pkgs/applications/editors/featherpad/default.nix b/pkgs/applications/editors/featherpad/default.nix
index 72fd7d1dac87..76bb4b510fc1 100644
--- a/pkgs/applications/editors/featherpad/default.nix
+++ b/pkgs/applications/editors/featherpad/default.nix
@@ -1,44 +1,42 @@
 {
   lib,
-  mkDerivation,
+  stdenv,
+  fetchFromGitHub,
   cmake,
+  qt6,
   hunspell,
   pkg-config,
-  qttools,
-  qtbase,
-  qtsvg,
-  qtx11extras,
-  fetchFromGitHub,
 }:
 
-mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "featherpad";
-  version = "1.4.1";
+  version = "1.6.1";
 
   src = fetchFromGitHub {
     owner = "tsujan";
     repo = "FeatherPad";
-    rev = "V${version}";
-    sha256 = "sha256-8IT/PxLz6BsLHzY5pM0bTlAO0xvfC7/aI7+Gbw2LyME=";
+    tag = "V${finalAttrs.version}";
+    hash = "sha256-uI/XKBBoKsbABQWvTQbqFLStXFeiJI2u0DA+Injxon0=";
   };
 
   nativeBuildInputs = [
     cmake
     pkg-config
-    qttools
+    qt6.qttools
+    qt6.wrapQtAppsHook
   ];
+
   buildInputs = [
     hunspell
-    qtbase
-    qtsvg
-    qtx11extras
+    qt6.qtbase
+    qt6.qtsvg
   ];
 
-  meta = with lib; {
+  meta = {
     description = "Lightweight Qt5 Plain-Text Editor for Linux";
     homepage = "https://github.com/tsujan/FeatherPad";
-    platforms = platforms.linux;
-    maintainers = [ maintainers.flosse ];
-    license = licenses.gpl3Plus;
+    platforms = lib.platforms.linux;
+    maintainers = [ lib.maintainers.flosse ];
+    license = lib.licenses.gpl3Plus;
   };
-}
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ff5ca45f8a92..e8433d1111c0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3371,7 +3371,7 @@ with pkgs;
 
   fcitx5-table-other = callPackage ../tools/inputmethods/fcitx5/fcitx5-table-other.nix { };
 
-  featherpad = qt5.callPackage ../applications/editors/featherpad { };
+  featherpad = callPackage ../applications/editors/featherpad { };
 
   ffsend = callPackage ../tools/misc/ffsend {
     inherit (darwin.apple_sdk.frameworks) Security AppKit;
