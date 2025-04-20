From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/24] libarchive-qt: use qt6
Date: Sun, 20 Apr 2025 01:21:51 +0000
Message-ID: <400220.patch.818e61aad032@nixpkgs.nixlore.dev>
In-Reply-To: <400220@nixpkgs.nixlore.dev>
References: <400220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400220/commits/818e61aad032624bf6a556e72826cc3278d07d62
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/libarchive-qt/default.nix       | 23 +++++++++++--------
 pkgs/top-level/all-packages.nix               |  2 +-
 2 files changed, 15 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/libraries/libarchive-qt/default.nix b/pkgs/development/libraries/libarchive-qt/default.nix
index 1ed4e92e5b9b..74b7f79a11d1 100644
--- a/pkgs/development/libraries/libarchive-qt/default.nix
+++ b/pkgs/development/libraries/libarchive-qt/default.nix
@@ -1,6 +1,6 @@
 {
-  mkDerivation,
   lib,
+  stdenv,
   fetchFromGitLab,
   libarchive,
   xz,
@@ -9,16 +9,17 @@
   meson,
   pkg-config,
   ninja,
+  qt6,
 }:
 
-mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "libarchive-qt";
   version = "2.0.8";
 
   src = fetchFromGitLab {
     owner = "marcusbritanicus";
-    repo = pname;
-    rev = "v${version}";
+    repo = "libarchive-qt";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-31a6DsxObSJWyLfT6mVtyjloT26IwFHpH53iuyC2mco=";
   };
 
@@ -26,6 +27,7 @@ mkDerivation rec {
     meson
     ninja
     pkg-config
+    qt6.wrapQtAppsNoGuiHook
   ];
 
   buildInputs = [
@@ -33,14 +35,17 @@ mkDerivation rec {
     bzip2
     zlib
     xz
+    qt6.qtbase
   ];
 
-  meta = with lib; {
+  mesonFlags = [ "-Duse_qt_version=qt6" ];
+
+  meta = {
     description = "Qt based archiving solution with libarchive backend";
     mainProgram = "archiver";
     homepage = "https://gitlab.com/marcusbritanicus/libarchive-qt";
-    license = licenses.lgpl3Plus;
-    maintainers = with maintainers; [ dan4ik605743 ];
-    platforms = platforms.linux;
+    license = lib.licenses.lgpl3Plus;
+    maintainers = with lib.maintainers; [ dan4ik605743 ];
+    platforms = lib.platforms.linux;
   };
-}
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bc0e13af2e01..97746d8cf8a4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9947,7 +9947,7 @@ with pkgs;
 
   libappindicator-gtk2 = libappindicator.override { gtkVersion = "2"; };
   libappindicator-gtk3 = libappindicator.override { gtkVersion = "3"; };
-  libarchive-qt = libsForQt5.callPackage ../development/libraries/libarchive-qt { };
+  libarchive-qt = callPackage ../development/libraries/libarchive-qt { };
 
   libaribcaption = callPackage ../by-name/li/libaribcaption/package.nix {
     inherit (darwin.apple_sdk.frameworks)
