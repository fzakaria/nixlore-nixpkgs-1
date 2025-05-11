From: "awwpotato" <awwpotato@voidq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] krusader: use callPackage
Date: Sun, 11 May 2025 04:04:18 +0000
Message-ID: <406053.patch.14024e8ef187@nixpkgs.nixlore.dev>
In-Reply-To: <406053@nixpkgs.nixlore.dev>
References: <406053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406053/commits/14024e8ef1874e6ce080fe01b88891f8a420da9b
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../file-managers/krusader/default.nix          | 17 ++++-------------
 pkgs/top-level/all-packages.nix                 |  2 +-
 2 files changed, 5 insertions(+), 14 deletions(-)

diff --git a/pkgs/applications/file-managers/krusader/default.nix b/pkgs/applications/file-managers/krusader/default.nix
index cd3dc3be2b47..a7fe7112ad47 100644
--- a/pkgs/applications/file-managers/krusader/default.nix
+++ b/pkgs/applications/file-managers/krusader/default.nix
@@ -3,17 +3,8 @@
   stdenv,
   fetchurl,
   extra-cmake-modules,
-  kdoctools,
-  karchive,
-  kconfig,
-  kcrash,
-  kguiaddons,
-  kparts,
-  kwindowsystem,
   cmake,
-  wrapQtAppsHook,
-  qt5compat,
-  kstatusnotifieritem,
+  kdePackages,
 }:
 
 stdenv.mkDerivation rec {
@@ -28,11 +19,11 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     cmake
     extra-cmake-modules
-    kdoctools
-    wrapQtAppsHook
+    kdePackages.kdoctools
+    kdePackages.wrapQtAppsHook
   ];
 
-  propagatedBuildInputs = [
+  propagatedBuildInputs = with kdePackages; [
     karchive
     kconfig
     kcrash
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ad1bacc7f5e4..cb1dc0c47f05 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1528,7 +1528,7 @@ with pkgs;
     inherit (libsForQt5) libqtpas wrapQtAppsHook;
   };
 
-  krusader = kdePackages.callPackage ../applications/file-managers/krusader { };
+  krusader = callPackage ../applications/file-managers/krusader { };
 
   mc = callPackage ../applications/file-managers/mc {
     inherit (darwin) autoSignDarwinBinariesHook;
