From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] baresip: enable the gst (gstreamer) module
Date: Fri, 16 Aug 2024 10:01:29 +0000
Message-ID: <335075.patch.5d79d52488d4@nixpkgs.nixlore.dev>
In-Reply-To: <335075@nixpkgs.nixlore.dev>
References: <335075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335075/commits/5d79d52488d440d355f1c2fad77c16c1e1f3d061
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/baresip/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ba/baresip/package.nix b/pkgs/by-name/ba/baresip/package.nix
index 6f5b17e8aa26..0870c2d00995 100644
--- a/pkgs/by-name/ba/baresip/package.nix
+++ b/pkgs/by-name/ba/baresip/package.nix
@@ -6,6 +6,7 @@
   cmake,
   fetchFromGitHub,
   ffmpeg,
+  glib,
   gsm,
   gst_all_1,
   gtk3,
@@ -68,6 +69,9 @@ stdenv.mkDerivation rec {
   cmakeFlags = [
     "-DCMAKE_SKIP_BUILD_RPATH=ON"
     "-Dre_DIR=${libre}/include/re"
+    "-DGL_INCLUDE_DIRS=${lib.getDev glib}/include/glib-2.0"
+    "-DGLIB_INCLUDE_DIRS=${glib.out}/lib/glib-2.0/include"
+    "-DGST_INCLUDE_DIRS=${lib.getDev gst_all_1.gstreamer}/include/gstreamer-1.0"
   ];
 
   makeFlags = [
@@ -111,6 +115,7 @@ stdenv.mkDerivation rec {
     "g711"
     "g722"
     "g726"
+    "gst"
     "gtk"
     "httpd"
     "httpreq"
