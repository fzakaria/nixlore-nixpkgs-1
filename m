From: "Lily Foster" <lily@lily.flowers>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] gst_all_1.gst-plugins-good: make libdrm linux-only
Date: Mon, 22 Apr 2024 14:37:37 +0000
Message-ID: <306016.patch.6023993a2bbb@nixpkgs.nixlore.dev>
In-Reply-To: <306016@nixpkgs.nixlore.dev>
References: <306016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306016/commits/6023993a2bbb0900a3fc82caaeeea42945639aaa
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gstreamer/good/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/gstreamer/good/default.nix b/pkgs/development/libraries/gstreamer/good/default.nix
index 14faa5fd586f..05c1d0c0f632 100644
--- a/pkgs/development/libraries/gstreamer/good/default.nix
+++ b/pkgs/development/libraries/gstreamer/good/default.nix
@@ -106,7 +106,6 @@ stdenv.mkDerivation rec {
     bzip2
     libdv
     libvpx
-    libdrm
     speex
     opencore-amr
     flac
@@ -148,6 +147,7 @@ stdenv.mkDerivation rec {
   ]) ++ lib.optionals stdenv.isDarwin [
     Cocoa
   ] ++ lib.optionals stdenv.isLinux [
+    libdrm
     libGL
     libv4l
     libpulseaudio
