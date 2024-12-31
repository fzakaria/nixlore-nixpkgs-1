From: "Nikolaj Hey Hinnerskov" <nhin@912134.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] librespot: add optional support for Avahi
Date: Tue, 31 Dec 2024 12:59:27 +0000
Message-ID: <369660.patch.c725c10d451f@nixpkgs.nixlore.dev>
In-Reply-To: <369660@nixpkgs.nixlore.dev>
References: <369660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369660/commits/c725c10d451f8e7731c5345279027f99c089c38f
X-GitHub-Login: nhey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/librespot/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/audio/librespot/default.nix b/pkgs/applications/audio/librespot/default.nix
index bbc55b41de22..8493793969f0 100644
--- a/pkgs/applications/audio/librespot/default.nix
+++ b/pkgs/applications/audio/librespot/default.nix
@@ -14,6 +14,8 @@
   withPulseAudio ? false,
   libpulseaudio,
   withRodio ? true,
+  withAvahi ? false,
+  avahi-compat,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -41,6 +43,7 @@ rustPlatform.buildRustPackage rec {
   buildInputs =
     [ openssl ]
     ++ lib.optional withALSA alsa-lib
+    ++ lib.optional withAvahi avahi-compat
     ++ lib.optional withPortAudio portaudio
     ++ lib.optional withPulseAudio libpulseaudio;
 
@@ -48,6 +51,7 @@ rustPlatform.buildRustPackage rec {
   buildFeatures =
     lib.optional withRodio "rodio-backend"
     ++ lib.optional withALSA "alsa-backend"
+    ++ lib.optional withAvahi "with-avahi"
     ++ lib.optional withPortAudio "portaudio-backend"
     ++ lib.optional withPulseAudio "pulseaudio-backend";
 
