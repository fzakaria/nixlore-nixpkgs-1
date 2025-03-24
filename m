From: "Corbin Wunderlich" <corbin.wunderlich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 050/100] [24.11] xpra: add a few missing dependencies
Date: Mon, 24 Mar 2025 14:25:43 +0000
Message-ID: <392722.patch.e33b5bea6d82@nixpkgs.nixlore.dev>
In-Reply-To: <392722@nixpkgs.nixlore.dev>
References: <392722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392722/commits/e33b5bea6d82d6eeeec932764da9ddd843f70f6a
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/X11/xpra/default.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/tools/X11/xpra/default.nix b/pkgs/tools/X11/xpra/default.nix
index 4e483188f8fa..41f2494d88cb 100644
--- a/pkgs/tools/X11/xpra/default.nix
+++ b/pkgs/tools/X11/xpra/default.nix
@@ -35,6 +35,10 @@
   which,
   x264,
   x265,
+  libavif,
+  libspng,
+  openh264,
+  libyuv,
   xauth,
   xdg-utils,
   xorg,
@@ -127,6 +131,8 @@ buildPythonApplication rec {
     ]
     ++ (with gst_all_1; [
       gst-libav
+      gst-vaapi
+      gst-plugins-ugly
       gst-plugins-bad
       gst-plugins-base
       gst-plugins-good
@@ -149,6 +155,10 @@ buildPythonApplication rec {
       pango
       x264
       x265
+      libavif
+      libspng
+      openh264
+      libyuv
       xxHash
     ]
     ++ lib.optional withNvenc nvencHeaders;
@@ -174,10 +184,14 @@ buildPythonApplication rec {
         pygobject3
         pyinotify
         pyopengl
+        pyopengl-accelerate
         python-uinput
         pyxdg
         rencode
         invoke
+        aioquic
+        uvloop
+        pyopenssl
       ]
       ++ lib.optionals withNvenc [
         pycuda
