From: "misuzu" <bakalolka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gst_all_1.gst-plugins-bad: fix eval for riscv64
Date: Sat, 03 May 2025 13:35:21 +0000
Message-ID: <403923.patch.286a31f9ebd4@nixpkgs.nixlore.dev>
In-Reply-To: <403923@nixpkgs.nixlore.dev>
References: <403923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403923/commits/286a31f9ebd41c9584b216071696cb62278453c9
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

lcevcdec doesn't support building for riscv64
---
 pkgs/development/libraries/gstreamer/bad/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/gstreamer/bad/default.nix b/pkgs/development/libraries/gstreamer/bad/default.nix
index eab5dbffd8ca..6ec90928417d 100644
--- a/pkgs/development/libraries/gstreamer/bad/default.nix
+++ b/pkgs/development/libraries/gstreamer/bad/default.nix
@@ -20,6 +20,7 @@
   opencvSupport ? false,
   opencv4,
   faad2,
+  lcevcdecSupport ? lib.meta.availableOn stdenv.hostPlatform lcevcdec,
   lcevcdec,
   ldacbt,
   liblc3,
@@ -174,7 +175,6 @@ stdenv.mkDerivation (finalAttrs: {
       curl.dev
       fdk_aac
       gsm
-      lcevcdec
       libaom
       libdc1394
       libde265
@@ -265,6 +265,9 @@ stdenv.mkDerivation (finalAttrs: {
     ++ lib.optionals guiSupport [
       gtk3
     ]
+    ++ lib.optionals lcevcdecSupport [
+      lcevcdec
+    ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
       apple-sdk_gstreamer
     ];
@@ -321,6 +324,7 @@ stdenv.mkDerivation (finalAttrs: {
       (lib.mesonEnable "openh264" openh264Support)
       (lib.mesonEnable "doc" enableDocumentation)
       (lib.mesonEnable "directfb" false)
+      (lib.mesonEnable "lcevcdecoder" lcevcdecSupport)
     ]
     ++ lib.optionals (!stdenv.hostPlatform.isLinux) [
       "-Ddoc=disabled" # needs gstcuda to be enabled which is Linux-only
