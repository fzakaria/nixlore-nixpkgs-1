From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] uade: Drop write-audio tools building
Date: Fri, 01 Nov 2024 13:10:09 +0000
Message-ID: <352867.patch.403816132082@nixpkgs.nixlore.dev>
In-Reply-To: <352867@nixpkgs.nixlore.dev>
References: <352867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352867/commits/4038161320825f3641ac63aeabb7b80750acbdde
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Newest python makes "setup.py install" not work anymore.
---
 pkgs/by-name/ua/uade/package.nix | 14 --------------
 1 file changed, 14 deletions(-)

diff --git a/pkgs/by-name/ua/uade/package.nix b/pkgs/by-name/ua/uade/package.nix
index b435bba66b96..e83e50b9de57 100644
--- a/pkgs/by-name/ua/uade/package.nix
+++ b/pkgs/by-name/ua/uade/package.nix
@@ -11,8 +11,6 @@
 , lame
 , flac
 , vorbis-tools
-# https://gitlab.com/uade-music-player/uade/-/issues/38
-, withWriteAudio ? !stdenv.hostPlatform.isDarwin
 }:
 
 stdenv.mkDerivation rec {
@@ -44,8 +42,6 @@ stdenv.mkDerivation rec {
     pkg-config
     which
     makeWrapper
-  ] ++ lib.optionals withWriteAudio [
-    python3
   ];
 
   buildInputs = [
@@ -55,18 +51,11 @@ stdenv.mkDerivation rec {
     lame
     flac
     vorbis-tools
-  ] ++ lib.optionals withWriteAudio [
-    (python3.withPackages (p: with p; [
-      pillow
-      tqdm
-      more-itertools
-    ]))
   ];
 
   configureFlags = [
     "--bencode-tools-prefix=${bencodetools}"
     "--with-text-scope"
-  ] ++ lib.optionals (!withWriteAudio) [
     "--without-write-audio"
   ];
 
@@ -79,9 +68,6 @@ stdenv.mkDerivation rec {
       --prefix PATH : $out/bin:${lib.makeBinPath [ sox lame flac vorbis-tools ]}
     # This is an old script, don't break expectations by renaming it
     ln -s $out/bin/mod2ogg2{.sh,}
-  '' + lib.optionalString withWriteAudio ''
-    wrapProgram $out/bin/generate_amiga_oscilloscope_view \
-      --prefix PYTHONPATH : "$PYTHONPATH:$out/${python3.sitePackages}"
   '';
 
   meta = with lib; {
