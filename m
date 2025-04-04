From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xpad: 5.4.0 -> 5.8.0
Date: Fri, 04 Apr 2025 20:09:02 +0000
Message-ID: <396115.patch.0b76761085d3@nixpkgs.nixlore.dev>
In-Reply-To: <396115@nixpkgs.nixlore.dev>
References: <396115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396115/commits/0b76761085d346c0451992ad89debd58ff834229
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xp/xpad/package.nix | 22 +++++++++++-----------
 1 file changed, 11 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/xp/xpad/package.nix b/pkgs/by-name/xp/xpad/package.nix
index 42eb4fc6ccf8..1430aa34d13f 100644
--- a/pkgs/by-name/xp/xpad/package.nix
+++ b/pkgs/by-name/xp/xpad/package.nix
@@ -8,16 +8,16 @@
   glib,
   intltool,
   gtk3,
-  gtksourceview,
+  gtksourceview4,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "xpad";
-  version = "5.4.0";
+  version = "5.8.0";
 
   src = fetchurl {
-    url = "https://launchpad.net/xpad/trunk/${version}/+download/xpad-${version}.tar.bz2";
-    sha256 = "1qpmlwn0bcw1q73ag0l0fdnlzmwawfvsy4g9y5b0vyrc58lcp5d3";
+    url = "https://launchpad.net/xpad/trunk/${finalAttrs.version}/+download/xpad-${finalAttrs.version}.tar.bz2";
+    hash = "sha256-8mBSMIhQxAaxWtuNhqzTli7xCvIrQnuxpc/07slvguk=";
   };
 
   nativeBuildInputs = [
@@ -30,15 +30,15 @@ stdenv.mkDerivation rec {
   buildInputs = [
     glib
     gtk3
-    gtksourceview
+    gtksourceview4
   ];
 
-  meta = with lib; {
+  meta = {
     description = "Sticky note application for jotting down things to remember";
     mainProgram = "xpad";
     homepage = "https://launchpad.net/xpad";
-    license = licenses.gpl3;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ michalrus ];
+    license = lib.licenses.gpl3;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ michalrus ];
   };
-}
+})
