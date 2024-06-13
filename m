From: "Silvan Mosberger" <silvan.mosberger@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] obs: add vpl-gpu-rt
Date: Thu, 13 Jun 2024 00:57:17 +0000
Message-ID: <319429.patch.abb743fe56ab@nixpkgs.nixlore.dev>
In-Reply-To: <319429@nixpkgs.nixlore.dev>
References: <319429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319429/commits/abb743fe56ab980a08375afdde85f2df738222f7
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Needed for [Intel Quick Sync hardware encoding](https://obsproject.com/kb/hardware-encoding#qsv)

Without it, trying to stream with the QuickSync Video Encoder, you get an error:

    Starting the output failed. Please check the log for details.

    02:37:16.446: Failed to initialize MFX
    02:37:16.447: [qsv encoder: 'msdk_impl'] Specified object/item/sync point not found. (MFX_ERR_NOT_FOUND)
---
 pkgs/applications/video/obs-studio/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/video/obs-studio/default.nix b/pkgs/applications/video/obs-studio/default.nix
index 418d9adf8263..024fb0c5de1a 100644
--- a/pkgs/applications/video/obs-studio/default.nix
+++ b/pkgs/applications/video/obs-studio/default.nix
@@ -52,6 +52,7 @@
 , blackmagic-desktop-video
 , libdatachannel
 , libvpl
+, vpl-gpu-rt
 , qrcodegencpp
 , nix-update-script
 }:
@@ -167,7 +168,11 @@ stdenv.mkDerivation (finalAttrs: {
       xorg.libX11
       libvlc
       libGL
-    ] ++ optionals decklinkSupport [
+    ]
+    ++ optionals (!vpl-gpu-rt.meta.broken) [
+      vpl-gpu-rt
+    ]
+    ++ optionals decklinkSupport [
       blackmagic-desktop-video
     ];
   in ''
