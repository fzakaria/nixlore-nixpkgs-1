From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpv: add libdisplay-info to fix dmabuf-wayland
Date: Mon, 31 Mar 2025 14:43:42 +0000
Message-ID: <394940.patch.3ceea61224a4@nixpkgs.nixlore.dev>
In-Reply-To: <394940@nixpkgs.nixlore.dev>
References: <394940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394940/commits/3ceea61224a46a5b9f109d6ad75e860c896bfe6a
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/mpv/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/video/mpv/default.nix b/pkgs/applications/video/mpv/default.nix
index 24936fef4acc..5735cfd07826 100644
--- a/pkgs/applications/video/mpv/default.nix
+++ b/pkgs/applications/video/mpv/default.nix
@@ -27,6 +27,7 @@
   libcdio,
   libcdio-paranoia,
   libdrm,
+  libdisplay-info,
   libdvdnav,
   libjack2,
   libplacebo,
@@ -187,6 +188,7 @@ stdenv.mkDerivation (finalAttrs: {
     ++ lib.optionals cmsSupport [ lcms2 ]
     ++ lib.optionals drmSupport [
       libdrm
+      libdisplay-info
       libgbm
     ]
     ++ lib.optionals dvdnavSupport [
