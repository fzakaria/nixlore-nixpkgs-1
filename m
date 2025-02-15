From: "nayeko" <196556004+nayeko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] android-tools: 35.0.1 -> 35.0.2
Date: Sat, 15 Feb 2025 18:17:02 +0000
Message-ID: <382382.patch.55f1687f4730@nixpkgs.nixlore.dev>
In-Reply-To: <382382@nixpkgs.nixlore.dev>
References: <382382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382382/commits/55f1687f4730c4dca7279dbacb6ec2c19292462e
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/android-tools/default.nix | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/misc/android-tools/default.nix b/pkgs/tools/misc/android-tools/default.nix
index dc02d033ce7d..f63575134b34 100644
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
@@ -46,8 +47,9 @@ stdenv.mkDerivation rec {
     brotli
     lz4
     zstd
-    libusb1
     pcre2
+    fmt
+    udev
   ];
 
   propagatedBuildInputs = [ pythonEnv ];
@@ -56,6 +58,13 @@ stdenv.mkDerivation rec {
     export GOCACHE=$TMPDIR/go-cache
   '';
 
+  # android-tools uses libusb API that has not been released yet
+  # use newer bundled libusb until the new libusb release arrive
+  cmakeFlags = [
+    (lib.cmakeBool "ANDROID_TOOLS_LIBUSB_ENABLE_UDEV" true)
+    (lib.cmakeBool "ANDROID_TOOLS_USE_BUNDLED_LIBUSB" true)
+  ];
+
   meta = {
     description = "Android SDK platform tools";
     longDescription = ''
