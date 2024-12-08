From: "Christopher Crouse" <mail@amz-x.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] publii: 0.45.2 -> 0.46.2
Date: Sun, 08 Dec 2024 06:49:03 +0000
Message-ID: <363093.patch.6d25257186ae@nixpkgs.nixlore.dev>
In-Reply-To: <363093@nixpkgs.nixlore.dev>
References: <363093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363093/commits/6d25257186ae492815ec46e3bff29127a3dc0be7
X-GitHub-Login: amz-x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release:
- https://getpublii.com/blog/release-046-2.html
- https://getpublii.com/download/Publii-0.46.2.deb
- https://github.com/GetPublii/Publii/releases/tag/v.0.46.2-build-16966
---
 pkgs/by-name/pu/publii/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pu/publii/package.nix b/pkgs/by-name/pu/publii/package.nix
index e81a7294e0cc..ff0a7228fa21 100644
--- a/pkgs/by-name/pu/publii/package.nix
+++ b/pkgs/by-name/pu/publii/package.nix
@@ -13,9 +13,11 @@
 , dbus
 , expat
 , glib
+, glibc
 , gtk3
 , libsecret
 , mesa
+, musl
 , nss
 , pango
 , udev
@@ -25,11 +27,11 @@
 
 stdenv.mkDerivation rec {
   pname = "publii";
-  version = "0.45.2";
+  version = "0.46.2";
 
   src = fetchurl {
     url = "https://getpublii.com/download/Publii-${version}.deb";
-    hash = "sha256-NGS5ovaJ6XskCimN48mqvUdoA+N9eDlIpazV0GDEs3E=";
+    hash = "sha256-evNCXIhqKi23m/J3AoAW7u21neu6+hBFzAZ9MGz4YZ4=";
   };
 
   dontConfigure = true;
@@ -52,9 +54,11 @@ stdenv.mkDerivation rec {
     dbus
     expat
     glib
+    glibc
     gtk3
     libsecret
     mesa
+    musl
     nss
     pango
     xorg.libX11
@@ -72,7 +76,7 @@ stdenv.mkDerivation rec {
 
     mv usr/share $out
     substituteInPlace $out/share/applications/Publii.desktop \
-      --replace 'Exec=/opt/Publii/Publii' 'Exec=Publii'
+      --replace-fail 'Exec=/opt/Publii/Publii' 'Exec=Publii'
 
     mv opt $out
 
