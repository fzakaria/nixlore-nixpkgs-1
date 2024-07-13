From: "Pavel Sobolev" <contact@paveloom.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] ios-webkit-debug-proxy: reformat
Date: Sat, 13 Jul 2024 20:12:57 +0000
Message-ID: <326897.patch.1dd31a7861b2@nixpkgs.nixlore.dev>
In-Reply-To: <326897@nixpkgs.nixlore.dev>
References: <326897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326897/commits/1dd31a7861b25fdfa63f6ee0590a612fa2447a92
X-GitHub-Login: paveloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../io/ios-webkit-debug-proxy/package.nix     | 62 ++++++++++++-------
 1 file changed, 41 insertions(+), 21 deletions(-)

diff --git a/pkgs/by-name/io/ios-webkit-debug-proxy/package.nix b/pkgs/by-name/io/ios-webkit-debug-proxy/package.nix
index 3b32a1bb9a31..0f40c24c9171 100644
--- a/pkgs/by-name/io/ios-webkit-debug-proxy/package.nix
+++ b/pkgs/by-name/io/ios-webkit-debug-proxy/package.nix
@@ -1,25 +1,33 @@
-{ stdenv
-, autoconf
-, automake
-, fetchFromGitHub
-, fetchpatch
-, lib
-, libimobiledevice
-, libusb1
-, libplist
-, libtool
-, openssl
-, pkg-config
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchpatch,
+
+  autoconf,
+  automake,
+  libtool,
+  pkg-config,
+
+  libimobiledevice,
+  libplist,
+  libusb1,
+  openssl,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "ios-webkit-debug-proxy";
   version = "1.9.0";
 
+  outputs = [
+    "out"
+    "dev"
+  ];
+
   src = fetchFromGitHub {
     owner = "google";
-    repo = pname;
-    rev = "v${version}";
+    repo = "ios-webkit-debug-proxy";
+    rev = "v${finalAttrs.version}";
     hash = "sha256-cZ/p/aWET/BXKDrD+qgR+rfTISd+4jPNQFuV8klSLUo=";
   };
 
@@ -38,10 +46,19 @@ stdenv.mkDerivation rec {
     ./0001-Don-t-compile-examples.patch
   ];
 
-  outputs = [ "out" "dev" ];
+  nativeBuildInputs = [
+    autoconf
+    automake
+    libtool
+    pkg-config
+  ];
 
-  nativeBuildInputs = [ autoconf automake libtool pkg-config ];
-  buildInputs = [ libimobiledevice libusb1 libplist openssl ];
+  buildInputs = [
+    libimobiledevice
+    libplist
+    libusb1
+    openssl
+  ];
 
   preConfigure = ''
     NOCONFIGURE=1 ./autogen.sh
@@ -51,7 +68,6 @@ stdenv.mkDerivation rec {
 
   meta = with lib; {
     description = "DevTools proxy (Chrome Remote Debugging Protocol) for iOS devices (Safari Remote Web Inspector)";
-    mainProgram = "ios_webkit_debug_proxy";
     longDescription = ''
       The ios_webkit_debug_proxy (aka iwdp) proxies requests from usbmuxd
       daemon over a websocket connection, allowing developers to send commands
@@ -59,6 +75,10 @@ stdenv.mkDerivation rec {
     '';
     homepage = "https://github.com/google/ios-webkit-debug-proxy";
     license = licenses.bsd3;
-    maintainers = [ maintainers.abustany ];
+    mainProgram = "ios_webkit_debug_proxy";
+    maintainers = with maintainers; [
+      abustany
+      paveloom
+    ];
   };
-}
+})
