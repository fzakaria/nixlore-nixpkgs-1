From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] gst-plugins-bad: remove libvdpau dependency
Date: Sat, 29 Mar 2025 20:03:13 +0000
Message-ID: <394423.patch.affcd174208a@nixpkgs.nixlore.dev>
In-Reply-To: <394423@nixpkgs.nixlore.dev>
References: <394423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394423/commits/affcd174208aa052ad0670dc30cca4369d56657f
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

vdpau is a mostly-unsupported hardware acceleration library.
Support for vdpau integration was removed upstream
in 4ff14c0e746eb26874a696b3b71543387fbefa3b [1],
which took effect in 1.17.1 released June 2020 [2].

[1] https://github.com/GStreamer/gst-plugins-bad/commit/4ff14c0e746eb26874a696b3b71543387fbefa3b
[2] https://github.com/GStreamer/gst-plugins-bad/releases/tag/1.17.1
---
 pkgs/development/libraries/gstreamer/bad/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/libraries/gstreamer/bad/default.nix b/pkgs/development/libraries/gstreamer/bad/default.nix
index 54e89f5046c2..e98da16477d3 100644
--- a/pkgs/development/libraries/gstreamer/bad/default.nix
+++ b/pkgs/development/libraries/gstreamer/bad/default.nix
@@ -78,7 +78,6 @@
 , svt-av1
 , fluidsynth
 , libva
-, libvdpau
 , wayland
 , libwebp
 , xvidcore
@@ -196,7 +195,6 @@ stdenv.mkDerivation (finalAttrs: {
     soundtouch
     srtp
     fluidsynth
-    libvdpau
     libwebp
     xvidcore
     gnutls
