From: "Merleur l'enchantin" <le.neko@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] bitwig-studio: fix ALSA driver model
Date: Wed, 09 Apr 2025 20:57:21 +0000
Message-ID: <397486.patch.7fdd2d0873e7@nixpkgs.nixlore.dev>
In-Reply-To: <397486@nixpkgs.nixlore.dev>
References: <397486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397486/commits/7fdd2d0873e750e040ac8b04c0c8032b80b8a5a8
X-GitHub-Login: leNEKO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

add a missing libudev dependency
---
 pkgs/applications/audio/bitwig-studio/bitwig-studio5.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/audio/bitwig-studio/bitwig-studio5.nix b/pkgs/applications/audio/bitwig-studio/bitwig-studio5.nix
index 502ddbf06b77..a66f916a9667 100644
--- a/pkgs/applications/audio/bitwig-studio/bitwig-studio5.nix
+++ b/pkgs/applications/audio/bitwig-studio/bitwig-studio5.nix
@@ -16,6 +16,7 @@
   libjack2,
   libjpeg,
   libnghttp2,
+  libudev-zero,
   libxkbcommon,
   makeWrapper,
   pango,
@@ -66,6 +67,7 @@ stdenv.mkDerivation rec {
     xorg.libX11
     xorg.libXtst
     libxkbcommon
+    libudev-zero
     pango
     pipewire
     (lib.getLib stdenv.cc.cc)
