From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libcamera: 0.3.0 -> 0.3.1
Date: Fri, 26 Jul 2024 21:24:46 +0000
Message-ID: <330270.patch.63930d484ca2@nixpkgs.nixlore.dev>
In-Reply-To: <330270@nixpkgs.nixlore.dev>
References: <330270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330270/commits/63930d484ca2c1f351704cbf2e780d1c8ad00417
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://git.libcamera.org/libcamera/libcamera.git/tag/?h=v0.3.1
---
 pkgs/by-name/li/libcamera/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/li/libcamera/package.nix b/pkgs/by-name/li/libcamera/package.nix
index c6f470c78953..3f713a204b75 100644
--- a/pkgs/by-name/li/libcamera/package.nix
+++ b/pkgs/by-name/li/libcamera/package.nix
@@ -19,18 +19,18 @@
 , withTracing ? lib.meta.availableOn stdenv.hostPlatform lttng-ust
 , lttng-ust # withTracing
 , withQcam ? false
-, qt5 # withQcam
+, qt6 # withQcam
 , libtiff # withQcam
 }:
 
 stdenv.mkDerivation rec {
   pname = "libcamera";
-  version = "0.3.0";
+  version = "0.3.1";
 
   src = fetchgit {
     url = "https://git.libcamera.org/libcamera/libcamera.git";
     rev = "v${version}";
-    hash = "sha256-eCtOtdjpwn0S56ZyRVdG1QCBk1KGPh8YTXD50xev7Bc=";
+    hash = "sha256-vB7dxBDG0y8YvG/2vCgrhyBJmumGG66Vl7yZwprxj5c=";
   };
 
   outputs = [ "out" "dev" ];
@@ -73,7 +73,7 @@ stdenv.mkDerivation rec {
 
     gtest
   ] ++ lib.optionals withTracing [ lttng-ust ]
-    ++ lib.optionals withQcam [ libtiff qt5.qtbase qt5.qttools ];
+    ++ lib.optionals withQcam [ libtiff qt6.qtbase qt6.qttools ];
 
   nativeBuildInputs = [
     meson
@@ -88,7 +88,7 @@ stdenv.mkDerivation rec {
     graphviz
     doxygen
     openssl
-  ] ++ lib.optional withQcam qt5.wrapQtAppsHook;
+  ] ++ lib.optional withQcam qt6.wrapQtAppsHook;
 
   mesonFlags = [
     "-Dv4l2=true"
