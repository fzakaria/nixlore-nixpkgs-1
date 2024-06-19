From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] qmplay2: 24.04.07 -> 24.05.23
Date: Wed, 19 Jun 2024 15:47:24 +0000
Message-ID: <321056.patch.5a499e703f2f@nixpkgs.nixlore.dev>
In-Reply-To: <321056@nixpkgs.nixlore.dev>
References: <321056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321056/commits/5a499e703f2f5dafc6a1130c952574b15f7a39a8
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qm/qmplay2/package.nix | 22 +++++++++++++++++++---
 pkgs/by-name/qm/qmplay2/sources.nix | 10 +++++-----
 pkgs/top-level/all-packages.nix     |  3 +++
 3 files changed, 27 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/qm/qmplay2/package.nix b/pkgs/by-name/qm/qmplay2/package.nix
index 345df6cf9420..49258cc9bbf0 100644
--- a/pkgs/by-name/qm/qmplay2/package.nix
+++ b/pkgs/by-name/qm/qmplay2/package.nix
@@ -15,19 +15,25 @@
   libsidplayfp,
   libva,
   libxcb,
+  ninja,
   pkg-config,
   qt5,
+  qt6,
   stdenv,
   taglib,
   vulkan-headers,
   vulkan-tools,
+  # Configurable options
+  qtVersion ? "6", # Can be 5 or 6
 }:
 
 let
   sources = callPackage ./sources.nix { };
 in
+assert lib.elem qtVersion [ "5" "6" ];
 stdenv.mkDerivation (finalAttrs: {
-  inherit (sources.qmplay2) pname version src;
+  pname = sources.qmplay2.pname + "-qt" + qtVersion;
+  inherit (sources.qmplay2) version src;
 
   postPatch = ''
     pushd src
@@ -38,9 +44,13 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     cmake
+    ninja
     pkg-config
   ]
-  ++ [
+  ++ lib.optionals (qtVersion == "6") [
+    qt6.wrapQtAppsHook
+  ]
+  ++ lib.optionals (qtVersion == "5") [
     qt5.wrapQtAppsHook
   ];
 
@@ -62,7 +72,13 @@ stdenv.mkDerivation (finalAttrs: {
     vulkan-headers
     vulkan-tools
   ]
-  ++ [
+  ++ lib.optionals (qtVersion == "6") [
+    qt6.qt5compat
+    qt6.qtbase
+    qt6.qtsvg
+    qt6.qttools
+  ]
+  ++ lib.optionals (qtVersion == "5") [
     qt5.qtbase
     qt5.qttools
   ];
diff --git a/pkgs/by-name/qm/qmplay2/sources.nix b/pkgs/by-name/qm/qmplay2/sources.nix
index 1cd64fae7f98..e15de30ad5f2 100644
--- a/pkgs/by-name/qm/qmplay2/sources.nix
+++ b/pkgs/by-name/qm/qmplay2/sources.nix
@@ -6,13 +6,13 @@
   qmplay2 = let
     self = {
       pname = "qmplay2";
-      version = "24.04.07";
+      version = "24.05.23";
 
       src = fetchFromGitHub {
         owner = "zaps166";
         repo = "QMPlay2";
         rev = self.version;
-        hash = "sha256-achnbloKJq4t7xwJ7Qn0bAEGjuLx8wiZK7+BOLYZaN0=";
+        hash = "sha256-qh3Xaph8Siu6sLFdgEhCBmsgbtjllQXjVKTAdrlTmwA=";
       };
     };
   in
@@ -20,13 +20,13 @@
 
   qmvk = {
     pname = "qmvk";
-    version = "0-unstable-2024-03-30";
+    version = "0-unstable-2024-04-19";
 
     src = fetchFromGitHub {
       owner = "zaps166";
       repo = "QmVk";
-      rev = "50826653f34140afd03ccb7e8032715092b34446";
-      hash = "sha256-p2yt0PE5j9+YGOj3T1y/z9N3djbXzxh7h27xHCMnAwo=";
+      rev = "5c5c2942255820b6343afdfeea0405cd3b36870e";
+      hash = "sha256-viFM9N5PiSCgkGlxtrLFCVDIML/QyPiaPRX77RW2NNw=";
     };
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6f6a027b1077..6132f56fff68 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -33407,6 +33407,9 @@ with pkgs;
 
   qmediathekview = libsForQt5.callPackage ../applications/video/qmediathekview { };
 
+  qmplay2-qt5 = qmplay2.override { qtVersion = "5"; };
+  qmplay2-qt6 = qmplay2.override { qtVersion = "6"; };
+
   qmidiarp = callPackage ../applications/audio/qmidiarp { };
 
   qmidinet = libsForQt5.callPackage ../applications/audio/qmidinet { };
