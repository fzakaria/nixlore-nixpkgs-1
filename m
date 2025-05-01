From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] treewide: migrate openjfx23 -> openjfx25
Date: Thu, 01 May 2025 08:39:38 +0000
Message-ID: <403247.patch.3af1b1461b36@nixpkgs.nixlore.dev>
In-Reply-To: <403247@nixpkgs.nixlore.dev>
References: <403247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403247/commits/3af1b1461b36c47e8a19ff80844ca64381868a0f
X-GitHub-Login: galderz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While pdfsam-basic maintainer said that they require OpenJFX 23,
OpenJFX 25 works fine too. As version 23 is EOL, migrate to 25.

Co-Authored-By: Galder Zamarreño <galder@zamarreno.com>
---
 pkgs/applications/misc/pdfsam-basic/default.nix | 2 +-
 pkgs/by-name/ja/jabref/package.nix              | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/pdfsam-basic/default.nix b/pkgs/applications/misc/pdfsam-basic/default.nix
index b5c131015efb..f6b12b600ba7 100644
--- a/pkgs/applications/misc/pdfsam-basic/default.nix
+++ b/pkgs/applications/misc/pdfsam-basic/default.nix
@@ -49,7 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
          --set PDFSAM_JAVA_PATH ${temurin-jre-bin-21} \
          --prefix LD_LIBRARY_PATH : ${
            lib.makeLibraryPath [
-             javaPackages.openjfx23 # PDFSam Basic requires JDK 21 and JavaFX 23 https://github.com/torakiki/pdfsam/issues/785#issuecomment-3446564717
+             javaPackages.openjfx25 # PDFSam Basic requires JDK 21 and JavaFX 23 https://github.com/torakiki/pdfsam/issues/785#issuecomment-3446564717
              xorg.libXxf86vm
              xorg.libXtst
              gtk3
diff --git a/pkgs/by-name/ja/jabref/package.nix b/pkgs/by-name/ja/jabref/package.nix
index e94423ed57d1..e35decacd0e8 100644
--- a/pkgs/by-name/ja/jabref/package.nix
+++ b/pkgs/by-name/ja/jabref/package.nix
@@ -9,14 +9,14 @@
   xdg-utils,
   gtk3,
   jdk21,
-  openjfx23,
+  openjfx25,
   gradle_8,
   python3,
 }:
 let
   jdk = jdk21.override {
     enableJavaFX = true;
-    openjfx_jdk = openjfx23;
+    openjfx_jdk = openjfx25;
   };
   # "Deprecated Gradle features were used in this build, making it incompatible with Gradle 9.0."
   gradle = gradle_8;
