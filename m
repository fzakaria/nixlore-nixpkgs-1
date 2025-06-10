From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] warp: fix QR code scanning
Date: Tue, 10 Jun 2025 09:57:01 +0000
Message-ID: <415533.patch.594528479711@nixpkgs.nixlore.dev>
In-Reply-To: <415533@nixpkgs.nixlore.dev>
References: <415533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415533/commits/594528479711442a0b419c72c92fccffcc6baaf8
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/warp/package.nix | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wa/warp/package.nix b/pkgs/by-name/wa/warp/package.nix
index 8767d510ddce..ddcededf9237 100644
--- a/pkgs/by-name/wa/warp/package.nix
+++ b/pkgs/by-name/wa/warp/package.nix
@@ -16,7 +16,8 @@
   glib,
   gtk4,
   libadwaita,
-  zbar,
+  libcamera,
+  pipewire,
   gst_all_1,
   nix-update-script,
 }:
@@ -60,14 +61,24 @@ stdenv.mkDerivation rec {
     glib
     gtk4
     libadwaita
-    zbar
+    libcamera
+    pipewire
   ]
   ++ (with gst_all_1; [
     gstreamer
     gst-plugins-base
     gst-plugins-bad
+    gst-plugins-good # multifilesink
+    gst-plugins-rs # gst-plugin-gtk4
   ]);
 
+  preFixup = ''
+    gappsWrapperArgs+=(
+      # vp8enc preset
+      --prefix GST_PRESET_PATH : ${gst_all_1.gst-plugins-good}/share/gstreamer-1.0/presets
+    )
+  '';
+
   passthru = {
     updateScript = nix-update-script { };
   };
