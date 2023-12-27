From: "annalee" <150648636+a-n-n-a-l-e-e@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tuner: reorder gst plugins, add glib-networking; fix runtime
Date: Wed, 27 Dec 2023 13:23:09 +0000
Message-ID: <277106.patch.0b0286749e88@nixpkgs.nixlore.dev>
In-Reply-To: <277106@nixpkgs.nixlore.dev>
References: <277106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277106/commits/0b0286749e888d3585f7205e678ee780619b261e
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/tuner/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/tuner/default.nix b/pkgs/applications/audio/tuner/default.nix
index 0f4db5af20a6..70e71103c363 100644
--- a/pkgs/applications/audio/tuner/default.nix
+++ b/pkgs/applications/audio/tuner/default.nix
@@ -6,6 +6,7 @@
 , ninja
 , vala
 , glib
+, glib-networking
 , itstool
 , wrapGAppsHook
 , desktop-file-utils
@@ -43,6 +44,8 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     libsoup
+    # libsoup requirement for TLS streams
+    glib-networking
     json-glib
     geoclue2
     geocode-glib
@@ -52,8 +55,8 @@ stdenv.mkDerivation rec {
     pantheon.granite
     gst_all_1.gstreamer
     gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-bad
     gst_all_1.gst-plugins-good
+    gst_all_1.gst-plugins-bad
     gst_all_1.gst-plugins-ugly
   ];
 
