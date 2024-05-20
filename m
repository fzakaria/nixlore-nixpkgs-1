From: =?utf-8?q?Jos=C3=A9_Romildo?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lxqt.qterminal: 1.4.0 -> 2.0.0
Date: Mon, 20 May 2024 12:59:00 +0000
Message-ID: <313122.patch.3bd6e4e5b067@nixpkgs.nixlore.dev>
In-Reply-To: <313122@nixpkgs.nixlore.dev>
References: <313122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313122/commits/3bd6e4e5b0670bae5df44c4f88f2e243a50fb930
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/lxqt/qterminal/compare/1.4.0...2.0.0
---
 pkgs/desktops/lxqt/default.nix           | 5 +----
 pkgs/desktops/lxqt/qterminal/default.nix | 6 ++----
 2 files changed, 3 insertions(+), 8 deletions(-)

diff --git a/pkgs/desktops/lxqt/default.nix b/pkgs/desktops/lxqt/default.nix
index e64a52b55fbc..8418652dbc38 100644
--- a/pkgs/desktops/lxqt/default.nix
+++ b/pkgs/desktops/lxqt/default.nix
@@ -38,10 +38,7 @@ let
     pcmanfm-qt = callPackage ./pcmanfm-qt {};
 
     ### OPTIONAL
-    qterminal = callPackage ./qterminal {
-      lxqt-build-tools = lxqt-build-tools_0_13;
-      inherit (pkgs.libsForQt5) qtbase qttools qtx11extras;
-    };
+    qterminal = callPackage ./qterminal {};
     compton-conf = callPackage ./compton-conf {
       lxqt-build-tools = lxqt-build-tools_0_13;
       inherit (pkgs.libsForQt5) qtbase qttools qtx11extras;
diff --git a/pkgs/desktops/lxqt/qterminal/default.nix b/pkgs/desktops/lxqt/qterminal/default.nix
index 720f3ad7e8e4..bb019eeae7e4 100644
--- a/pkgs/desktops/lxqt/qterminal/default.nix
+++ b/pkgs/desktops/lxqt/qterminal/default.nix
@@ -6,7 +6,6 @@
 , qtbase
 , qtermwidget
 , qttools
-, qtx11extras
 , wrapQtAppsHook
 , gitUpdater
 , nixosTests
@@ -14,13 +13,13 @@
 
 stdenv.mkDerivation rec {
   pname = "qterminal";
-  version = "1.4.0";
+  version = "2.0.0";
 
   src = fetchFromGitHub {
     owner = "lxqt";
     repo = pname;
     rev = version;
-    hash = "sha256-nojNx351lYw0jVKEvzAIDP1WrZWcCAlfYMxNG95GcEo=";
+    hash = "sha256-SesKJCiMoiqkvMM29+0IMERozQ9zuD+NJTtaC6j7ubM=";
   };
 
   nativeBuildInputs = [
@@ -33,7 +32,6 @@ stdenv.mkDerivation rec {
   buildInputs = [
     qtbase
     qtermwidget
-    qtx11extras
   ];
 
   passthru.updateScript = gitUpdater { };
