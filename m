From: "Patrick Hofmann" <git@hfmnn.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] Applying suggested changes
Date: Wed, 12 Feb 2025 08:10:40 +0000
Message-ID: <381390.patch.7de6cfa77728@nixpkgs.nixlore.dev>
In-Reply-To: <381390@nixpkgs.nixlore.dev>
References: <381390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381390/commits/7de6cfa77728b58a7ea4cabe29e4ea1acf4aaeff
X-GitHub-Login: pahofmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zo/zoho-mail/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/zo/zoho-mail/package.nix b/pkgs/by-name/zo/zoho-mail/package.nix
index 80181b15a5f5..e0b83d6b5297 100644
--- a/pkgs/by-name/zo/zoho-mail/package.nix
+++ b/pkgs/by-name/zo/zoho-mail/package.nix
@@ -4,7 +4,7 @@
   fetchurl,
   autoPatchelfHook,
   dpkg,
-  ffmpeg-full,
+  ffmpeg,
   glib,
   gtk3,
   wrapGAppsHook3,
@@ -30,19 +30,19 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     autoPatchelfHook
     wrapGAppsHook3
+    dpkg
   ];
 
   dontWrapGApps = true;
 
   buildInputs = [
-    dpkg
     ffmpeg-full
     glib
     gtk3
     nss
     xdg-utils
     nspr
-    mesa
+    libgbm
     libglvnd
     libGL
     libGLU
@@ -70,6 +70,7 @@ stdenv.mkDerivation rec {
     license = licenses.unfree;
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     maintainers = with maintainers; [ pahofmann ];
+    mainProgram = "zoho-mail-desktop";
     platforms = [ "x86_64-linux" ];
   };
 }
