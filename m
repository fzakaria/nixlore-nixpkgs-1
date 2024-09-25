From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] bibletime: libsForQt5.callPackage -> callPackage
Date: Wed, 25 Sep 2024 23:15:50 +0000
Message-ID: <344546.patch.780aa2379092@nixpkgs.nixlore.dev>
In-Reply-To: <344546@nixpkgs.nixlore.dev>
References: <344546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344546/commits/780aa2379092d0f11ec55466170e7d90e9515196
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/bibletime/default.nix | 8 ++++----
 pkgs/top-level/all-packages.nix              | 2 +-
 2 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/misc/bibletime/default.nix b/pkgs/applications/misc/bibletime/default.nix
index 1b7fde5d7de8..619bca65ed0a 100644
--- a/pkgs/applications/misc/bibletime/default.nix
+++ b/pkgs/applications/misc/bibletime/default.nix
@@ -4,17 +4,17 @@
 , cmake
 , docbook_xml_dtd_45
 , pkg-config
-, wrapQtAppsHook
 , boost
 , clucene_core_2
 , docbook_xsl_ns
 , perlPackages
-, qtbase
-, qtsvg
-, qttools
 , sword
+, qt5
 }:
 
+let
+  inherit (qt5) qtbase qtsvg qttools wrapQtAppsHook;
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "bibletime";
   version = "3.0.3";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9e0dffbeec0a..7030807d8235 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -28573,7 +28573,7 @@ with pkgs;
 
   bfcal = libsForQt5.callPackage ../applications/misc/bfcal { };
 
-  bibletime = libsForQt5.callPackage ../applications/misc/bibletime { };
+  bibletime = callPackage ../applications/misc/bibletime { };
 
   bino3d = qt6Packages.callPackage ../applications/video/bino3d { };
 
