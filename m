From: "r4v3n6101" <raven6107@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] zmusic: optional alsa-lib only for linux
Date: Fri, 14 Feb 2025 16:10:57 +0000
Message-ID: <382087.patch.118f0c5fc0f0@nixpkgs.nixlore.dev>
In-Reply-To: <382087@nixpkgs.nixlore.dev>
References: <382087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382087/commits/118f0c5fc0f083af784065913e73ffe851affe63
X-GitHub-Login: r4v3n6101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zm/zmusic/package.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/zm/zmusic/package.nix b/pkgs/by-name/zm/zmusic/package.nix
index 6c7c04f4a648..c9f1cf10187d 100644
--- a/pkgs/by-name/zm/zmusic/package.nix
+++ b/pkgs/by-name/zm/zmusic/package.nix
@@ -29,9 +29,7 @@ stdenv.mkDerivation rec {
     "dev"
   ];
 
-  patches = [
-    ./fluidsynth.patch
-  ];
+  patches = [ ./fluidsynth.patch ];
 
   postPatch = ''
     substituteInPlace source/mididevices/music_fluidsynth_mididevice.cpp \
@@ -46,12 +44,11 @@ stdenv.mkDerivation rec {
   ];
 
   buildInputs = [
-    alsa-lib
     fluidsynth
     libsndfile
     mpg123
     zlib
-  ];
+  ] ++ lib.optionals stdenv.hostPlatform.isLinux [ alsa-lib ];
 
   meta = {
     description = "GZDoom's music system as a standalone library";
