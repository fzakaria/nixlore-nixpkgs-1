From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tremotesf: 2.6.0 -> 2.7.5
Date: Sat, 08 Mar 2025 23:23:32 +0000
Message-ID: <388318.patch.7156ad3526fe@nixpkgs.nixlore.dev>
In-Reply-To: <388318@nixpkgs.nixlore.dev>
References: <388318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388318/commits/7156ad3526fe036072ab11d5fba672c7941911e1
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/p2p/tremotesf/default.nix      | 39 ++++++++-----------
 pkgs/top-level/all-packages.nix               |  2 +-
 2 files changed, 18 insertions(+), 23 deletions(-)

diff --git a/pkgs/applications/networking/p2p/tremotesf/default.nix b/pkgs/applications/networking/p2p/tremotesf/default.nix
index 2f2eab6ada89..b901c75e7880 100644
--- a/pkgs/applications/networking/p2p/tremotesf/default.nix
+++ b/pkgs/applications/networking/p2p/tremotesf/default.nix
@@ -4,51 +4,46 @@
   cmake,
   pkg-config,
   fetchFromGitHub,
-  qtbase,
-  qttools,
-  kwidgetsaddons,
-  kwindowsystem,
   fmt,
   libpsl,
   cxxopts,
-  wrapQtAppsHook,
+  kdePackages,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tremotesf";
-  version = "2.6.0";
+  version = "2.7.5";
 
   src = fetchFromGitHub {
     owner = "equeim";
     repo = "tremotesf2";
-    rev = finalAttrs.version;
-    hash = "sha256-9iV4UsKZWaIxhqtRZXTFHgjOKVFJE2bCJOD2O/qL+DY=";
+    tag = finalAttrs.version;
+    hash = "sha256-LJ73ZynofPOMS5rSohJSY94vSQvGfNiNFRyGu6LPfU0=";
     # We need this for src/libtremotesf
     fetchSubmodules = true;
   };
 
-  buildInputs = [
-    qtbase
-    qttools
-    fmt
-    libpsl
-    kwidgetsaddons
-    kwindowsystem
-    cxxopts
-  ];
-
   nativeBuildInputs = [
     cmake
     pkg-config
+    kdePackages.wrapQtAppsHook
   ];
 
-  propagatedBuildInputs = [ wrapQtAppsHook ];
+  buildInputs = [
+    kdePackages.qtbase
+    kdePackages.qttools
+    fmt
+    libpsl
+    kdePackages.kwidgetsaddons
+    kdePackages.kwindowsystem
+    cxxopts
+  ];
 
-  meta = with lib; {
+  meta = {
     description = "Remote GUI for transmission-daemon";
     mainProgram = "tremotesf";
-    license = licenses.gpl3Plus;
+    license = lib.licenses.gpl3Plus;
     homepage = "https://github.com/equeim/tremotesf2";
-    maintainers = with maintainers; [ sochotnicky ];
+    maintainers = with lib.maintainers; [ sochotnicky ];
   };
 })
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 96916342197c..3f9a90055810 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18178,7 +18178,7 @@ with pkgs;
 
   duden = python3Packages.toPythonApplication python3Packages.duden;
 
-  tremotesf = libsForQt5.callPackage ../applications/networking/p2p/tremotesf { };
+  tremotesf = callPackage ../applications/networking/p2p/tremotesf { };
 
   yazi-unwrapped = callPackage ../by-name/ya/yazi-unwrapped/package.nix { inherit (darwin.apple_sdk.frameworks) Foundation; };
 
