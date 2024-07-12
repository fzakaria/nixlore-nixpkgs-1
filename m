From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] spotifyd: format with nixfmt
Date: Fri, 12 Jul 2024 22:31:38 +0000
Message-ID: <326670.patch.c2ebccb95042@nixpkgs.nixlore.dev>
In-Reply-To: <326670@nixpkgs.nixlore.dev>
References: <326670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326670/commits/c2ebccb950423d7d3b57de1457e3ec66a90f559e
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spotifyd/package.nix | 35 ++++++++++++++++++++--------
 1 file changed, 25 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/sp/spotifyd/package.nix b/pkgs/by-name/sp/spotifyd/package.nix
index c8745947d6a8..37e1bfb339fb 100644
--- a/pkgs/by-name/sp/spotifyd/package.nix
+++ b/pkgs/by-name/sp/spotifyd/package.nix
@@ -1,10 +1,20 @@
-{ lib, stdenv, config, fetchFromGitHub, rustPackages, pkg-config, openssl
-, withALSA ? stdenv.isLinux, alsa-lib
-, withPulseAudio ? config.pulseaudio or stdenv.isLinux, libpulseaudio
-, withPortAudio ? stdenv.isDarwin, portaudio
-, withMpris ? stdenv.isLinux
-, withKeyring ? false
-, dbus
+{
+  lib,
+  stdenv,
+  config,
+  fetchFromGitHub,
+  rustPackages,
+  pkg-config,
+  openssl,
+  withALSA ? stdenv.isLinux,
+  alsa-lib,
+  withPulseAudio ? config.pulseaudio or stdenv.isLinux,
+  libpulseaudio,
+  withPortAudio ? stdenv.isDarwin,
+  portaudio,
+  withMpris ? stdenv.isLinux,
+  withKeyring ? false,
+  dbus,
 }:
 
 rustPackages.rustPlatform.buildRustPackage rec {
@@ -22,14 +32,16 @@ rustPackages.rustPlatform.buildRustPackage rec {
 
   nativeBuildInputs = [ pkg-config ];
 
-  buildInputs = lib.optionals stdenv.isLinux [ openssl ]
+  buildInputs =
+    lib.optionals stdenv.isLinux [ openssl ]
     ++ lib.optional withALSA alsa-lib
     ++ lib.optional withPulseAudio libpulseaudio
     ++ lib.optional withPortAudio portaudio
     ++ lib.optional (withMpris || withKeyring) dbus;
 
   buildNoDefaultFeatures = true;
-  buildFeatures = lib.optional withALSA "alsa_backend"
+  buildFeatures =
+    lib.optional withALSA "alsa_backend"
     ++ lib.optional withPulseAudio "pulseaudio_backend"
     ++ lib.optional withPortAudio "portaudio_backend"
     ++ lib.optional withMpris "dbus_mpris"
@@ -42,7 +54,10 @@ rustPackages.rustPlatform.buildRustPackage rec {
     homepage = "https://spotifyd.rs/";
     changelog = "https://github.com/Spotifyd/spotifyd/blob/${src.rev}/CHANGELOG.md";
     license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ anderslundstedt Br1ght0ne ];
+    maintainers = with maintainers; [
+      anderslundstedt
+      Br1ght0ne
+    ];
     platforms = platforms.unix;
     mainProgram = "spotifyd";
   };
