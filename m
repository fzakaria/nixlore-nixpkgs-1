From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] usbutils: fix meta
Date: Wed, 24 Jul 2024 13:21:59 +0000
Message-ID: <329651.patch.3150b3bd7551@nixpkgs.nixlore.dev>
In-Reply-To: <329651@nixpkgs.nixlore.dev>
References: <329651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329651/commits/3150b3bd7551d8604cbff05bab981cf11f3c025b
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/usbutils/default.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/os-specific/linux/usbutils/default.nix b/pkgs/os-specific/linux/usbutils/default.nix
index c0b713ca9047..f55c4e983367 100644
--- a/pkgs/os-specific/linux/usbutils/default.nix
+++ b/pkgs/os-specific/linux/usbutils/default.nix
@@ -30,12 +30,15 @@ stdenv.mkDerivation rec {
     install -Dm555 usbreset -t $out/bin
   '';
 
-  meta = with lib; {
+  meta = {
     homepage = "http://www.linux-usb.org/";
     description = "Tools for working with USB devices, such as lsusb";
-    maintainers = with maintainers; [ cafkafk ];
-    license = licenses.gpl2Plus;
-    platforms = platforms.linux;
+    maintainers = with lib.maintainers; [ cafkafk ];
+    license = with lib.licenses; [
+      gpl2Only # manpages, usbreset
+      gpl2Plus # most of the code
+     ];
+    platforms = lib.platforms.linux;
     mainProgram = "lsusb";
   };
 }
