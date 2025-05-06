From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gst_all_1.gst-plugins-bad: Disable lcevcdecoder plugin
Date: Tue, 06 May 2025 18:57:00 +0000
Message-ID: <404716.patch.70e2c348ce5e@nixpkgs.nixlore.dev>
In-Reply-To: <404716@nixpkgs.nixlore.dev>
References: <404716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404716/commits/70e2c348ce5e3ffbf50d4d39035eb1ea57d558f8
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gstreamer/bad/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/gstreamer/bad/default.nix b/pkgs/development/libraries/gstreamer/bad/default.nix
index 6ec90928417d..efb261a613e6 100644
--- a/pkgs/development/libraries/gstreamer/bad/default.nix
+++ b/pkgs/development/libraries/gstreamer/bad/default.nix
@@ -20,7 +20,9 @@
   opencvSupport ? false,
   opencv4,
   faad2,
-  lcevcdecSupport ? lib.meta.availableOn stdenv.hostPlatform lcevcdec,
+  # Enabling lcevcdecoder currently causes issues when attempting to decode regular h264 data
+  # warning: No decoder available for type 'video/x-h264, stream-format=(string)avc, [...], lcevc=(boolean)false, [...]
+  lcevcdecSupport ? false,
   lcevcdec,
   ldacbt,
   liblc3,
