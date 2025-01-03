From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vtk: 9.2.6 -> 9.4.1
Date: Fri, 03 Jan 2025 22:30:01 +0000
Message-ID: <370734.patch.f64fa397f558@nixpkgs.nixlore.dev>
In-Reply-To: <370734@nixpkgs.nixlore.dev>
References: <370734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370734/commits/f64fa397f55818b6f50cbfd873848298897e7276
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/vtk/9.x.nix     | 6 +++---
 pkgs/development/libraries/vtk/generic.nix | 5 ++++-
 pkgs/top-level/all-packages.nix            | 4 +++-
 3 files changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/libraries/vtk/9.x.nix b/pkgs/development/libraries/vtk/9.x.nix
index 3734c20f0e05..823569682309 100644
--- a/pkgs/development/libraries/vtk/9.x.nix
+++ b/pkgs/development/libraries/vtk/9.x.nix
@@ -1,5 +1,5 @@
 import ./generic.nix {
-  majorVersion = "9.2";
-  minorVersion = "6";
-  sourceSha256 = "sha256-BvyNScTlb0mMQPyzilY+2NTsMTWNAQHomI8LtNU53RI=";
+  majorVersion = "9.4";
+  minorVersion = "1";
+  sourceSha256 = "sha256-wlOwyNACqvmIccbQy3avxJNsMBtyNYoI1fP3Lvi8RSk=";
 }
diff --git a/pkgs/development/libraries/vtk/generic.nix b/pkgs/development/libraries/vtk/generic.nix
index e8a7b27a4fe0..956f3a45a736 100644
--- a/pkgs/development/libraries/vtk/generic.nix
+++ b/pkgs/development/libraries/vtk/generic.nix
@@ -123,7 +123,10 @@ stdenv.mkDerivation {
     # Lots of warnings in vendored code…
     NIX_CFLAGS_COMPILE =
       if stdenv.cc.isClang then
-        "-Wno-error=incompatible-function-pointer-types"
+        toString [
+          "-Wno-error=implicit-function-declaration"
+          "-Wno-error=incompatible-function-pointer-types"
+        ]
       else
         "-Wno-error=incompatible-pointer-types";
   };
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 58f4ab07d90a..400c265636f8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10895,7 +10895,9 @@ with pkgs;
     wine = wineWowPackages.staging;
   };
 
-  vtk_9 = libsForQt5.callPackage ../development/libraries/vtk/9.x.nix { };
+  vtk_9 = libsForQt5.callPackage ../development/libraries/vtk/9.x.nix {
+    stdenv = if stdenv.cc.isClang then llvmPackages_18.stdenv else stdenv;
+  };
 
   vtk_9_withQt5 = vtk_9.override { enableQt = true; };
 
