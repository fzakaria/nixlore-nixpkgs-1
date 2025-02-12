From: "Patrick Hofmann" <git@hfmnn.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] Fixed inputs
Date: Wed, 12 Feb 2025 08:10:41 +0000
Message-ID: <381390.patch.919dbe19f4f3@nixpkgs.nixlore.dev>
In-Reply-To: <381390@nixpkgs.nixlore.dev>
References: <381390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381390/commits/919dbe19f4f3c77fef60fda79228df2a599f16fa
X-GitHub-Login: pahofmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zo/zoho-mail/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/zo/zoho-mail/package.nix b/pkgs/by-name/zo/zoho-mail/package.nix
index e0b83d6b5297..e40278fe486c 100644
--- a/pkgs/by-name/zo/zoho-mail/package.nix
+++ b/pkgs/by-name/zo/zoho-mail/package.nix
@@ -11,7 +11,7 @@
   nss,
   xdg-utils,
   nspr,
-  mesa,
+  libgbm,
   systemd,
   libglvnd,
   libGL,
@@ -20,11 +20,11 @@
 
 stdenv.mkDerivation rec {
   pname = "zoho-mail";
-  version = "1.6.5";
+  version = "1.6.6";
 
   src = fetchurl {
     url = "https://downloads.zohocdn.com/zmail-desktop/linux/zoho-mail-desktop-lite-installer-x64-v${version}.deb";
-    hash = "sha256-Rt2lPHzxdbf6jjMmCnTg7Fyo/shc7CESisdRYm+HSg4=";
+    hash = "sha256-iZJZqJ2f5YfiDvmp+H3e7bH/LcJtfZndqcdjVCzBAXw=";
   };
 
   nativeBuildInputs = [
@@ -36,7 +36,7 @@ stdenv.mkDerivation rec {
   dontWrapGApps = true;
 
   buildInputs = [
-    ffmpeg-full
+    ffmpeg
     glib
     gtk3
     nss
@@ -59,7 +59,7 @@ stdenv.mkDerivation rec {
     ln -s "$out/opt/Zoho Mail - Desktop/zoho-mail-desktop" $out/bin/zoho-mail-desktop
     mv $out/usr/share $out/
     rmdir $out/usr
-    substituteInPlace $out/share/zoho-mail-desktop.desktop \
+    substituteInPlace $out/share/applications/zoho-mail-desktop.desktop \
       --replace-fail 'Exec="/opt/Zoho Mail - Desktop/zoho-mail-desktop" %U' 'Exec=zoho-mail-desktop %U'
     runHook postInstall
   '';
