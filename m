From: "ghpzin" <ghpzin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dsp: fix build with ffmpeg7
Date: Mon, 14 Oct 2024 18:09:06 +0000
Message-ID: <348592.patch.7824143e5f71@nixpkgs.nixlore.dev>
In-Reply-To: <348592@nixpkgs.nixlore.dev>
References: <348592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348592/commits/7824143e5f717002bc0353ca3de7fdf4a0f09ef2
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- add patch from upstream commmit fixing ffmpeg7 compatibility:
https://github.com/bmc0/dsp/commit/58a9d0c1f99f2d4c7fc51b6dbe563447ec60120f
---
 pkgs/by-name/ds/dsp/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/ds/dsp/package.nix b/pkgs/by-name/ds/dsp/package.nix
index f827e281681b..9e2e815a1760 100644
--- a/pkgs/by-name/ds/dsp/package.nix
+++ b/pkgs/by-name/ds/dsp/package.nix
@@ -13,6 +13,7 @@
 , ladspaH
 , libtool
 , libpulseaudio
+, fetchpatch
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -28,6 +29,15 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ pkg-config ];
 
+  patches = [
+    # fix compatibility with ffmpeg7
+    # https://github.com/bmc0/dsp/commit/58a9d0c1f99f2d4c7fc51b6dbe563447ec60120f
+    (fetchpatch {
+      url = "https://github.com/bmc0/dsp/commit/58a9d0c1f99f2d4c7fc51b6dbe563447ec60120f.patch?full_index=1";
+      hash = "sha256-7WgJegDL9sVCRnRwm/f1ZZl2eiuRT5oAQaYoDLjEoqs=";
+    })
+  ];
+
   buildInputs = [
     fftw
     zita-convolver
