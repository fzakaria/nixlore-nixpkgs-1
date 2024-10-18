From: "Ali Rizvi" <perm-iterate-0b@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/12] usbmuxd: 1.1.1+date=2023-05-05 -> 1.1.1-unstable-2024-09-15
Date: Fri, 18 Oct 2024 16:05:30 +0000
Message-ID: <349567.patch.3980543d7515@nixpkgs.nixlore.dev>
In-Reply-To: <349567@nixpkgs.nixlore.dev>
References: <349567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349567/commits/3980543d751511fecaa0efc6d6ed4fcab2bc17a0
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/usbmuxd/default.nix | 48 +++++++++++++++++------------
 1 file changed, 28 insertions(+), 20 deletions(-)

diff --git a/pkgs/tools/misc/usbmuxd/default.nix b/pkgs/tools/misc/usbmuxd/default.nix
index 6901767c9cf8..79463e5af27d 100644
--- a/pkgs/tools/misc/usbmuxd/default.nix
+++ b/pkgs/tools/misc/usbmuxd/default.nix
@@ -1,23 +1,28 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, autoreconfHook
-, pkg-config
-, libimobiledevice
-, libusb1
-}:
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  unstableGitUpdater,
+
+  autoreconfHook,
+  pkg-config,
 
-stdenv.mkDerivation rec {
+  libimobiledevice,
+  libusb1,
+}:
+stdenv.mkDerivation (finalAttrs: {
   pname = "usbmuxd";
-  version = "1.1.1+date=2023-05-05";
+  version = "1.1.1-unstable-2024-09-15";
 
   src = fetchFromGitHub {
     owner = "libimobiledevice";
-    repo = pname;
-    rev = "01c94c77f59404924f1c46d99c4e5e0c7817281b";
-    hash = "sha256-WqbobkzlJ9g5fb9S2QPi3qdpCLx3pxtNlT7qDI63Zp4=";
+    repo = "usbmuxd";
+    rev = "0b1b233b57d581515978a09e5a4394bfa4ee4962";
+    hash = "sha256-KXsOYE5PEPO897HWXJDpwsIOj/VwTthil6HDJXOJ8DM=";
   };
 
+  passthru.updateScript = unstableGitUpdater { };
+
   nativeBuildInputs = [
     autoreconfHook
     pkg-config
@@ -28,15 +33,15 @@ stdenv.mkDerivation rec {
     libusb1
   ];
 
-  preAutoreconf = ''
-    export RELEASE_VERSION=${version}
-  '';
-
   configureFlags = [
     "--with-udevrulesdir=${placeholder "out"}/lib/udev/rules.d"
     "--with-systemdsystemunitdir=${placeholder "out"}/lib/systemd/system"
   ];
 
+  preAutoreconf = ''
+    export RELEASE_VERSION=${finalAttrs.version}
+  '';
+
   meta = with lib; {
     homepage = "https://github.com/libimobiledevice/usbmuxd";
     description = "Socket daemon to multiplex connections from and to iOS devices";
@@ -49,9 +54,12 @@ stdenv.mkDerivation rec {
       a virtual network device. Multiple connections to different TCP ports can happen
       in parallel. The higher-level layers are handled by libimobiledevice.
     '';
-    license = licenses.gpl2Plus;
+    license = with licenses; [
+      gpl2Only
+      gpl3Only
+    ];
     platforms = platforms.unix;
-    maintainers = [ ];
+    maintainers = with maintainers; [ frontear ];
     mainProgram = "usbmuxd";
   };
-}
+})
