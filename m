From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] allegro5: enable webp support
Date: Thu, 16 Nov 2023 20:11:02 +0000
Message-ID: <267948.patch.1c8090feb886@nixpkgs.nixlore.dev>
In-Reply-To: <267948@nixpkgs.nixlore.dev>
References: <267948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267948/commits/1c8090feb886d6aae5d1d519529b83deb1ce8844
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

allegro conditionall supports for image formats based on what's
available at compile time. building allegro with `libwebp` allows
users of the the library to load webp image assets at runtime.
---
 pkgs/development/libraries/allegro/5.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/allegro/5.nix b/pkgs/development/libraries/allegro/5.nix
index 125402009cf0..487b0dfde0d6 100644
--- a/pkgs/development/libraries/allegro/5.nix
+++ b/pkgs/development/libraries/allegro/5.nix
@@ -16,6 +16,7 @@
 , libpulseaudio
 , libtheora
 , libvorbis
+, libwebp
 , libX11
 , libXcursor
 , libXdmcp
@@ -65,6 +66,7 @@ stdenv.mkDerivation rec {
     libpng
     libtheora
     libvorbis
+    libwebp
     openal
     pcre
     physfs
