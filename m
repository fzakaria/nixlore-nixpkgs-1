From: "Daniel Poelzleithner" <poelzleithner@b1-systems.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libportal: update to 0.8.1. Add libportal-qt6 variant
Date: Thu, 12 Sep 2024 17:29:52 +0000
Message-ID: <341425.patch.72c431be08bc@nixpkgs.nixlore.dev>
In-Reply-To: <341425@nixpkgs.nixlore.dev>
References: <341425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341425/commits/72c431be08bce1280b020f0ede735e16ddd94df7
X-GitHub-Login: poelzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libportal/default.nix | 10 +++++++---
 pkgs/top-level/all-packages.nix                  |  1 +
 2 files changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/libportal/default.nix b/pkgs/development/libraries/libportal/default.nix
index b5c06c609f30..d0258e9d7bed 100644
--- a/pkgs/development/libraries/libportal/default.nix
+++ b/pkgs/development/libraries/libportal/default.nix
@@ -11,14 +11,15 @@
 , gtk3
 , gtk4
 , libsForQt5
+, qt6Packages
 , variant ? null
 }:
 
-assert variant == null || variant == "gtk3" || variant == "gtk4" || variant == "qt5";
+assert variant == null || variant == "gtk3" || variant == "gtk4" || variant == "qt5" || variant == "qt6";
 
 stdenv.mkDerivation rec {
   pname = "libportal" + lib.optionalString (variant != null) "-${variant}";
-  version = "0.7.1";
+  version = "0.8.1";
 
   outputs = [ "out" "dev" ]
     ++ lib.optional (variant != "qt5") "devdoc";
@@ -27,7 +28,7 @@ stdenv.mkDerivation rec {
     owner = "flatpak";
     repo = "libportal";
     rev = version;
-    sha256 = "sha256-3roZJHnGFM7ClxbB7I/haexPTwYskidz9F+WV3RL9Ho=";
+    sha256 = "sha256-NAkD5pAQpmAtVxsFZt74PwURv+RbGBfqENIwyxEEUSc=";
   };
 
   depsBuildBuild = [
@@ -53,12 +54,15 @@ stdenv.mkDerivation rec {
   ] ++ lib.optionals (variant == "qt5") [
     libsForQt5.qtbase
     libsForQt5.qtx11extras
+  ] ++ lib.optionals (variant == "qt6") [
+    qt6Packages.qtbase
   ];
 
   mesonFlags = [
     (lib.mesonEnable "backend-gtk3" (variant == "gtk3"))
     (lib.mesonEnable "backend-gtk4" (variant == "gtk4"))
     (lib.mesonEnable "backend-qt5" (variant == "qt5"))
+    (lib.mesonEnable "backend-qt6" (variant == "qt6"))
     (lib.mesonBool "vapi" (variant != "qt5"))
     (lib.mesonBool "introspection" (variant != "qt5"))
     (lib.mesonBool "docs" (variant != "qt5")) # requires introspection=true
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c12c64eac07b..906f210c8bc6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9961,6 +9961,7 @@ with pkgs;
   libportal-gtk3 = libportal.override { variant = "gtk3"; };
   libportal-gtk4 = libportal.override { variant = "gtk4"; };
   libportal-qt5 = libportal.override { variant = "qt5"; };
+  libportal-qt6 = libportal.override { variant = "qt6"; };
 
   libmicrodns = callPackage ../development/libraries/libmicrodns { };
 
