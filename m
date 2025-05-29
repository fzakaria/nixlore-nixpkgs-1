From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] allegro5: remove unused pcre and libopus dependencies
Date: Thu, 29 May 2025 14:45:52 +0000
Message-ID: <412100.patch.92f9f2ed36c4@nixpkgs.nixlore.dev>
In-Reply-To: <412100@nixpkgs.nixlore.dev>
References: <412100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412100/commits/92f9f2ed36c4ca1bdd4131b0f59e864613ab2849
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While supposedly required, `libopus` was already not being recognized. The log complained:
```
  -- Could NOT find OPUS (missing: OPUS_INCLUDE_DIR OPUSFILE_LIBRARY)
  WARNING: libopus not found or compile test failed, disabling support.
   - Opus: NO
```
If that didn't cause any problems, it can be removed completely.

`pcre` was completely unused. It was introduced in 99522fb742eef35264c0ecb05fd3019bfcc30901, with no mention of `pcre` in the upstream repo.

The build output is unchanged after removing these two libraries, apart from nix store hashes.
Verified using diffoscope.
---
 pkgs/development/libraries/allegro/5.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/development/libraries/allegro/5.nix b/pkgs/development/libraries/allegro/5.nix
index 55778e37df0d..2f5cc0a81085 100644
--- a/pkgs/development/libraries/allegro/5.nix
+++ b/pkgs/development/libraries/allegro/5.nix
@@ -11,7 +11,6 @@
   libGL,
   libGLU,
   libjpeg,
-  libopus,
   libpng,
   libpthreadstubs,
   libpulseaudio,
@@ -30,7 +29,6 @@
   libXxf86misc,
   libXxf86vm,
   openal,
-  pcre,
   physfs,
   pkg-config,
   stdenv,
@@ -68,13 +66,11 @@ stdenv.mkDerivation rec {
       libGL
       libGLU
       libjpeg
-      libopus
       libpng
       libtheora
       libvorbis
       libwebp
       openal
-      pcre
       physfs
       texinfo
       zlib
