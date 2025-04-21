From: =?utf-8?q?Carl_Thom=C3=A9?= <carlthome@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] puredata: use system portmidi
Date: Mon, 21 Apr 2025 16:26:17 +0000
Message-ID: <400553.patch.232a9e935704@nixpkgs.nixlore.dev>
In-Reply-To: <400553@nixpkgs.nixlore.dev>
References: <400553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400553/commits/232a9e935704a64ea1813f2dcabbd850a07ceb19
X-GitHub-Login: carlthome
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/puredata/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/puredata/default.nix b/pkgs/applications/audio/puredata/default.nix
index 49bd23656291..fba7caf619a6 100644
--- a/pkgs/applications/audio/puredata/default.nix
+++ b/pkgs/applications/audio/puredata/default.nix
@@ -10,6 +10,7 @@
   tk,
   fftw,
   portaudio,
+  portmidi,
 }:
 
 stdenv.mkDerivation rec {
@@ -41,12 +42,12 @@ stdenv.mkDerivation rec {
       alsa-lib
     ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      portmidi
       portaudio
     ];
 
   configureFlags =
     [
-      "--enable-universal"
       "--enable-fftw"
       "--enable-jack"
     ]
@@ -55,7 +56,9 @@ stdenv.mkDerivation rec {
     ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
       "--enable-portaudio"
+      "--enable-portmidi"
       "--without-local-portaudio"
+      "--without-local-portmidi"
       "--disable-jack-framework"
       "--with-wish=${tk}/bin/wish8.6"
     ];
