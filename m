From: "qubitnano" <146656568+qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] handbrake: fix video previews
Date: Wed, 27 Mar 2024 22:43:26 +0000
Message-ID: <299602.patch.4a6f9e1238c8@nixpkgs.nixlore.dev>
In-Reply-To: <299602@nixpkgs.nixlore.dev>
References: <299602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299602/commits/4a6f9e1238c85c2d2c280fc96555d2ec0f130cc5
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/handbrake/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/video/handbrake/default.nix b/pkgs/applications/video/handbrake/default.nix
index da7170ca5f38..9e12a97c0b3d 100644
--- a/pkgs/applications/video/handbrake/default.nix
+++ b/pkgs/applications/video/handbrake/default.nix
@@ -258,7 +258,10 @@ let
       bzip2
       dbus-glib
       glib
+      gst_all_1.gst-libav # Required for H.264 and H.265 video previews
+      gst_all_1.gst-plugins-bad # Required for AV1 video previews
       gst_all_1.gst-plugins-base
+      gst_all_1.gst-plugins-good # Required for video previews
       gst_all_1.gstreamer
       gtk3
       hicolor-icon-theme
