From: "lyranico" <lyranico@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] android-tools: 35.0.1 -> 35.0.2
Date: Sat, 01 Feb 2025 01:03:24 +0000
Message-ID: <378390.patch.05928348dc62@nixpkgs.nixlore.dev>
In-Reply-To: <378390@nixpkgs.nixlore.dev>
References: <378390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378390/commits/05928348dc6229196b6a68047beb550c66b2e37f
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/android-tools/default.nix | 29 ++++++++++++++++-------
 1 file changed, 20 insertions(+), 9 deletions(-)

diff --git a/pkgs/tools/misc/android-tools/default.nix b/pkgs/tools/misc/android-tools/default.nix
index 95af0ed528ce..a27e25a88ea6 100644
--- a/pkgs/tools/misc/android-tools/default.nix
+++ b/pkgs/tools/misc/android-tools/default.nix
@@ -14,8 +14,9 @@
   brotli,
   lz4,
   zstd,
-  libusb1,
   pcre2,
+  fmt,
+  udev,
 }:
 
 let
@@ -24,11 +25,11 @@ in
 
 stdenv.mkDerivation rec {
   pname = "android-tools";
-  version = "35.0.1";
+  version = "35.0.2";
 
   src = fetchurl {
     url = "https://github.com/nmeum/android-tools/releases/download/${version}/android-tools-${version}.tar.xz";
-    hash = "sha256-ZUAwx/ltJdciTNaGH6wUoEPPHTmA9AKIzfviGflP+vk=";
+    hash = "sha256-0sMiIoAxXzbYv6XALXYytH42W/4ud+maNWT7ZXbwQJc=";
   };
 
   nativeBuildInputs = [
@@ -38,6 +39,7 @@ stdenv.mkDerivation rec {
     perl
     go
   ];
+
   buildInputs = [
     protobuf
     zlib
@@ -45,16 +47,25 @@ stdenv.mkDerivation rec {
     brotli
     lz4
     zstd
-    libusb1
     pcre2
+    fmt
+    udev
   ];
-  propagatedBuildInputs = [ pythonEnv ];
+
+  dependencies = [ pythonEnv ];
 
   preConfigure = ''
     export GOCACHE=$TMPDIR/go-cache
   '';
 
-  meta = with lib; {
+  # android-tools uses libusb API that has not been released yet
+  # use newer bundled libusb until the new libusb release arrive
+  cmakeFlags = [
+    (lib.cmakeBool "ANDROID_TOOLS_LIBUSB_ENABLE_UDEV" true)
+    (lib.cmakeBool "ANDROID_TOOLS_USE_BUNDLED_LIBUSB" true)
+  ];
+
+  meta = {
     description = "Android SDK platform tools";
     longDescription = ''
       Android SDK Platform-Tools is a component for the Android SDK. It
@@ -74,11 +85,11 @@ stdenv.mkDerivation rec {
     # https://developer.android.com/studio/command-line#tools-platform
     # https://developer.android.com/studio/releases/platform-tools
     homepage = "https://github.com/nmeum/android-tools";
-    license = with licenses; [
+    license = with lib.licenses; [
       asl20
       unicode-dfs-2015
     ];
-    platforms = platforms.unix;
-    maintainers = with maintainers; [ primeos ];
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ primeos ];
   };
 }
