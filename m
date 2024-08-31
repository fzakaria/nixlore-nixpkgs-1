From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] snis: update to the latest commit
Date: Sat, 31 Aug 2024 18:43:54 +0000
Message-ID: <338667.patch.7a8b3506edce@nixpkgs.nixlore.dev>
In-Reply-To: <338667@nixpkgs.nixlore.dev>
References: <338667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338667/commits/7a8b3506edceed433a1aac74e24fe53772f735df
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sn/snis/package.nix | 91 ++++++++++++++++++--------------
 1 file changed, 50 insertions(+), 41 deletions(-)

diff --git a/pkgs/by-name/sn/snis/package.nix b/pkgs/by-name/sn/snis/package.nix
index 2b1d168467cf..cf81e96dde9e 100644
--- a/pkgs/by-name/sn/snis/package.nix
+++ b/pkgs/by-name/sn/snis/package.nix
@@ -1,43 +1,44 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, pkg-config
-, coreutils
-, portaudio
-, libbsd
-, libpng
-, libvorbis
-, SDL2
-, makeWrapper
-, lua5_2
-, glew
-, openssl
-, picotts
-, alsa-utils
-, espeak-classic
-, sox
-, libopus
-, openscad
-, libxcrypt
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkg-config,
+  coreutils,
+  portaudio,
+  libbsd,
+  libpng,
+  libvorbis,
+  SDL2,
+  makeWrapper,
+  lua5_2,
+  glew,
+  openssl,
+  picotts,
+  alsa-utils,
+  espeak-classic,
+  sox,
+  libopus,
+  openscad,
+  libxcrypt-legacy,
 }:
 
 stdenv.mkDerivation {
   pname = "snis_launcher";
-  version = "unstable-2021-10-17";
+  version = "unstable-2024-08-02";
 
   src = fetchFromGitHub {
     owner = "smcameron";
     repo = "space-nerds-in-space";
-    rev = "e70d3c63e33c940feb53c8d818ce2d8ea2aadf00";
-    sha256 = "sha256-HVCb1iFn7GWNpedtFCgLyd0It8s4PEmUwDfb8ap1TDc=";
+    rev = "1dadfca31513561cf95f1229af34341bd1a1bb2a";
+    sha256 = "sha256-Qi4lbq1rsayMdRWMAF44K2DNtlZxNUyjnO6kXCW5QhA=";
   };
 
+  enableParallelBuilding = true;
+
   postPatch = ''
     substituteInPlace Makefile \
       --replace "OPUSARCHIVE=libopus.a" "OPUSARCHIVE=" \
       --replace "-I./opus-1.3.1/include" "-I${libopus.dev}/include/opus"
-    substituteInPlace snis_launcher \
-      --replace "PREFIX=." "PREFIX=$out"
     substituteInPlace snis_text_to_speech.sh \
       --replace "pico2wave" "${sox}/bin/pico2wave" \
       --replace "espeak" "${espeak-classic}/bin/espeak" \
@@ -46,23 +47,31 @@ stdenv.mkDerivation {
       --replace "/bin/rm" "${coreutils}/bin/rm"
   '';
 
-  nativeBuildInputs = [ pkg-config openscad makeWrapper ];
-  buildInputs = [ coreutils portaudio libbsd libpng libvorbis SDL2 lua5_2 glew openssl picotts sox alsa-utils libopus libxcrypt ];
+  nativeBuildInputs = [
+    pkg-config
+    openscad
+    makeWrapper
+  ];
 
-  postBuild = ''
-    make models -j$NIX_BUILD_CORES
-  '';
+  buildInputs = [
+    coreutils
+    portaudio
+    libbsd
+    libpng
+    libvorbis
+    SDL2
+    lua5_2
+    glew
+    openssl
+    picotts
+    sox
+    alsa-utils
+    libopus
+    libxcrypt-legacy
+  ];
 
-  installPhase = ''
-    runHook preInstall
-    mkdir -p $out
-    cp -R share $out/share
-    cp -R bin $out/bin
-    cp snis_launcher $out/bin/
-    # without this, snis_client crashes on Wayland
-    wrapProgram $out/bin/snis_client --set SDL_VIDEODRIVER x11
-    runHook postInstall
-  '';
+  makeFlags = [ "PREFIX=$(out)" ];
+  buildTargets = [ "models" ];
 
   meta = with lib; {
     description = "Space Nerds In Space, a multi-player spaceship bridge simulator";
