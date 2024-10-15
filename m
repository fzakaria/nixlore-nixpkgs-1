From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] fceux: select Qt version
Date: Tue, 15 Oct 2024 01:16:30 +0000
Message-ID: <348653.patch.1f2b8bb21f1d@nixpkgs.nixlore.dev>
In-Reply-To: <348653@nixpkgs.nixlore.dev>
References: <348653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348653/commits/1f2b8bb21f1daf0b85abe894da1ca864dd4046b3
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fc/fceux/package.nix | 13 ++++++++++++-
 pkgs/top-level/all-packages.nix   |  3 +++
 2 files changed, 15 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fc/fceux/package.nix b/pkgs/by-name/fc/fceux/package.nix
index b4263fb52f26..8fd0b924edf0 100644
--- a/pkgs/by-name/fc/fceux/package.nix
+++ b/pkgs/by-name/fc/fceux/package.nix
@@ -11,13 +11,24 @@
   minizip,
   pkg-config,
   qt5,
+  qt6,
   stdenv,
   x264,
+  # Configurable options
+  ___qtVersion ? "5",
 }:
 
 let
-  inherit (qt5) qttools wrapQtAppsHook;
+  qtVersionDictionary = {
+    "5" = qt5;
+    "6" = qt6;
+  };
+  inherit (qtVersionDictionary.${___qtVersion}) qttools wrapQtAppsHook;
 in
+assert lib.elem ___qtVersion [
+  "5"
+  "6"
+];
 stdenv.mkDerivation (finalAttrs: {
   pname = "fceux";
   version = "2.6.6-unstable-2024-01-19";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 431fe28fece4..04ee9515a0a0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2519,6 +2519,9 @@ with pkgs;
     inherit (darwin.apple_sdk_11_0.frameworks) AudioUnit Carbon Cocoa;
   };
 
+  fceux-qt5 = fceux.override { ___qtVersion = "5"; };
+  fceux-qt6 = fceux.override { ___qtVersion = "6"; };
+
   firebird-emu = libsForQt5.callPackage ../applications/emulators/firebird-emu { };
 
   flycast = callPackage ../applications/emulators/flycast { };
