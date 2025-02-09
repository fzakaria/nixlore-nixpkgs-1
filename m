From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chromium: Enable v4l2 video decoder for hardware acceleratation on aarch64
Date: Sun, 09 Feb 2025 06:32:51 +0000
Message-ID: <380546.patch.66c79c4ed278@nixpkgs.nixlore.dev>
In-Reply-To: <380546@nixpkgs.nixlore.dev>
References: <380546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380546/commits/66c79c4ed2789aa526982c0b401373898a058158
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/browsers/chromium/common.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
index 031ac6d70db7..abc4d61c02cd 100644
--- a/pkgs/applications/networking/browsers/chromium/common.nix
+++ b/pkgs/applications/networking/browsers/chromium/common.nix
@@ -850,6 +850,11 @@ let
         enable_hangout_services_extension = true;
         ffmpeg_branding = "Chrome";
       }
+      // lib.optionalAttrs stdenv.hostPlatform.isAarch64 {
+        # Enable v4l2 video decoder for hardware acceleratation on aarch64:
+        use_vaapi = false;
+        use_v4l2_codec = true;
+      }
       // lib.optionalAttrs pulseSupport {
         use_pulseaudio = true;
         link_pulseaudio = true;
