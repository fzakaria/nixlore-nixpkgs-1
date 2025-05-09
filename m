From: "Markus Wamser" <github-dev@mail2013.wamser.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] imagemagick_light: disable libraqm
Date: Fri, 09 May 2025 09:35:18 +0000
Message-ID: <405517.patch.4c08b2553f47@nixpkgs.nixlore.dev>
In-Reply-To: <405517@nixpkgs.nixlore.dev>
References: <405517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405517/commits/4c08b2553f47b8c77af1d09a6fbb25c31974cd1c
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libraqm was enabled for imagemagick in commit
cf62b39840dee1ff69de1cfc3561dbcc32d87f8d

as libraqm depends on freetype, which is disabled
in imagemagick_light, we also need to disable
libraqm
---
 pkgs/applications/graphics/ImageMagick/default.nix | 1 +
 pkgs/top-level/all-packages.nix                    | 1 +
 2 files changed, 2 insertions(+)

diff --git a/pkgs/applications/graphics/ImageMagick/default.nix b/pkgs/applications/graphics/ImageMagick/default.nix
index 4ff22259218b..1e6f6195c234 100644
--- a/pkgs/applications/graphics/ImageMagick/default.nix
+++ b/pkgs/applications/graphics/ImageMagick/default.nix
@@ -61,6 +61,7 @@
 }:
 
 assert libXtSupport -> libX11Support;
+assert libraqmSupport -> freetypeSupport;
 
 let
   arch =
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 025d17357654..647509cd3390 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12955,6 +12955,7 @@ with pkgs;
       libXtSupport = false;
       fontconfigSupport = false;
       freetypeSupport = false;
+      libraqmSupport = false;
       libjpegSupport = false;
       djvulibreSupport = false;
       lcms2Support = false;
