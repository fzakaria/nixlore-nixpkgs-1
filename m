From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] uade: 3.02 -> 3.05
Date: Sun, 24 Nov 2024 15:38:09 +0000
Message-ID: <358742.patch.edd162ad644b@nixpkgs.nixlore.dev>
In-Reply-To: <358742@nixpkgs.nixlore.dev>
References: <358742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358742/commits/edd162ad644b054363c6ee251f45b4b671a37e45
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 35a5b6028f53d808f634267a40f145fbc0bdaf89)
---
 pkgs/by-name/ua/uade/package.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ua/uade/package.nix b/pkgs/by-name/ua/uade/package.nix
index e8b8b23d3884..8b539d25056a 100644
--- a/pkgs/by-name/ua/uade/package.nix
+++ b/pkgs/by-name/ua/uade/package.nix
@@ -2,10 +2,12 @@
   lib,
   stdenv,
   fetchFromGitLab,
+  gitUpdater,
   bencodetools,
   flac,
   lame,
   libao,
+  libzakalwe,
   makeWrapper,
   python3,
   pkg-config,
@@ -16,13 +18,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "uade";
-  version = "3.02";
+  version = "3.05";
 
   src = fetchFromGitLab {
     owner = "uade-music-player";
     repo = "uade";
     rev = "uade-${finalAttrs.version}";
-    hash = "sha256-skPEXBQwyr326zCmZ2jwGxcBoTt3Y/h2hagDeeqbMpw=";
+    hash = "sha256-k6t8EQ/G8PbfRrBMXubn1XfBPvw1qDoMGh5xJKrcX+E=";
   };
 
   postPatch = ''
@@ -34,10 +36,6 @@ stdenv.mkDerivation (finalAttrs: {
 
     substituteInPlace python/uade/generate_oscilloscope_view.py \
       --replace-fail "default='uade123'" "default='$out/bin/uade123'"
-
-    # https://gitlab.com/uade-music-player/uade/-/issues/37
-    substituteInPlace write_audio/Makefile.in \
-      --replace-fail 'g++' '${stdenv.cc.targetPrefix}c++'
   '';
 
   nativeBuildInputs = [
@@ -51,12 +49,14 @@ stdenv.mkDerivation (finalAttrs: {
     flac
     lame
     libao
+    libzakalwe
     sox
     vorbis-tools
   ];
 
   configureFlags = [
     "--bencode-tools-prefix=${bencodetools}"
+    "--libzakalwe-prefix=${libzakalwe}"
     (lib.strings.withFeature true "text-scope")
     (lib.strings.withFeature false "write-audio")
   ];
@@ -80,6 +80,8 @@ stdenv.mkDerivation (finalAttrs: {
     ln -s $out/bin/mod2ogg2{.sh,}
   '';
 
+  passthru.updateScript = gitUpdater { rev-prefix = "uade-"; };
+
   meta = {
     description = "Plays old Amiga tunes through UAE emulation and cloned m68k-assembler Eagleplayer API";
     homepage = "https://zakalwe.fi/uade/";
