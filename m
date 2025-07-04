From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libuvc: avoid with lib;
Date: Fri, 04 Jul 2025 06:28:02 +0000
Message-ID: <422310.patch.27b2f9e31473@nixpkgs.nixlore.dev>
In-Reply-To: <422310@nixpkgs.nixlore.dev>
References: <422310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422310/commits/27b2f9e31473c61c3c8f71d992224c7462ed01d8
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libuvc/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/li/libuvc/package.nix b/pkgs/by-name/li/libuvc/package.nix
index 0d34f2e3476e..193b2007f669 100644
--- a/pkgs/by-name/li/libuvc/package.nix
+++ b/pkgs/by-name/li/libuvc/package.nix
@@ -25,11 +25,11 @@ stdenv.mkDerivation {
 
   buildInputs = [ libusb1 ];
 
-  meta = with lib; {
+  meta = {
     homepage = "https://ken.tossell.net/libuvc/";
     description = "Cross-platform library for USB video devices";
-    platforms = platforms.linux;
-    license = licenses.lgpl21Plus;
-    maintainers = with maintainers; [ prusnak ];
+    platforms = lib.platforms.linux;
+    license = lib.licenses.lgpl21Plus;
+    maintainers = with lib.maintainers; [ prusnak ];
   };
 }
