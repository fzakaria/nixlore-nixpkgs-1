From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] fceux: use standard callPackage
Date: Tue, 15 Oct 2024 01:16:26 +0000
Message-ID: <348653.patch.88ae9f3ab2e5@nixpkgs.nixlore.dev>
In-Reply-To: <348653@nixpkgs.nixlore.dev>
References: <348653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348653/commits/88ae9f3ab2e574fce290282d02c3b48cb1bb1222
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/fceux/default.nix | 5 ++++-
 pkgs/top-level/all-packages.nix               | 2 +-
 2 files changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/emulators/fceux/default.nix b/pkgs/applications/emulators/fceux/default.nix
index c5b3188b3ca4..10ed884b79a6 100644
--- a/pkgs/applications/emulators/fceux/default.nix
+++ b/pkgs/applications/emulators/fceux/default.nix
@@ -5,11 +5,14 @@
 , lua
 , minizip
 , pkg-config
+, qt5
 , stdenv
-, wrapQtAppsHook
 , x264
 }:
 
+let
+  inherit (qt5) wrapQtAppsHook;
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "fceux";
   version = "2.6.6-unstable-2024-01-19";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d325c2dfeadb..a27557fd9b12 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2519,7 +2519,7 @@ with pkgs;
     inherit (darwin.apple_sdk_11_0.frameworks) AudioUnit Carbon Cocoa;
   };
 
-  fceux = libsForQt5.callPackage ../applications/emulators/fceux { };
+  fceux = callPackage ../applications/emulators/fceux { };
 
   firebird-emu = libsForQt5.callPackage ../applications/emulators/firebird-emu { };
 
