From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] digitalbitbox: fix udev rules, add checkUdevHook
Date: Wed, 21 May 2025 22:17:02 +0000
Message-ID: <409564.patch.2ab54cf2f685@nixpkgs.nixlore.dev>
In-Reply-To: <409564@nixpkgs.nixlore.dev>
References: <409564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409564/commits/2ab54cf2f685c6eb11a8444cd06668de7ac38ff6
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/digitalbitbox/default.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/misc/digitalbitbox/default.nix b/pkgs/applications/misc/digitalbitbox/default.nix
index 1aa3ca72eb61..bc923b7c2ce2 100644
--- a/pkgs/applications/misc/digitalbitbox/default.nix
+++ b/pkgs/applications/misc/digitalbitbox/default.nix
@@ -17,11 +17,12 @@
   qtwebsockets,
   qtmultimedia,
   udevRule51 ? ''
-    ,   SUBSYSTEM=="usb", TAG+="uaccess", TAG+="udev-acl", SYMLINK+="dbb%n", ATTRS{idVendor}=="03eb", ATTRS{idProduct}=="2402"
-    , '',
+    SUBSYSTEM=="usb", TAG+="uaccess", TAG+="udev-acl", SYMLINK+="dbb%n", ATTRS{idVendor}=="03eb", ATTRS{idProduct}=="2402"
+  '',
   udevRule52 ? ''
-    ,   KERNEL=="hidraw*", SUBSYSTEM=="hidraw", ATTRS{idVendor}=="03eb", ATTRS{idProduct}=="2402", TAG+="uaccess", TAG+="udev-acl", SYMLINK+="dbbf%n"
-    , '',
+    KERNEL=="hidraw*", SUBSYSTEM=="hidraw", ATTRS{idVendor}=="03eb", ATTRS{idProduct}=="2402", TAG+="uaccess", TAG+="udev-acl", SYMLINK+="dbbf%n"
+  '',
+  udevCheckHook,
   writeText,
 }:
 
@@ -66,6 +67,7 @@ mkDerivation rec {
     makeWrapper
     pkg-config
     qttools
+    udevCheckHook
   ];
 
   buildInputs = [
@@ -121,6 +123,8 @@ mkDerivation rec {
 
   enableParallelBuilding = true;
 
+  doInstallCheck = true;
+
   meta = with lib; {
     description = "QT based application for the Digital Bitbox hardware wallet";
     longDescription = ''
