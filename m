From: "Seth Flynn" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spotifyd: 0.3.5-unstable-2024-12-27 -> 0.4.0
Date: Thu, 06 Mar 2025 17:11:55 +0000
Message-ID: <387652.patch.b0d5f62f8b4c@nixpkgs.nixlore.dev>
In-Reply-To: <387652@nixpkgs.nixlore.dev>
References: <387652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387652/commits/b0d5f62f8b4c14eaf48acf460c2ba0447ad10bfd
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Spotifyd/spotifyd/compare/c6e6af449b75225224158aeeef64de485db1139e...v0.4.0

Changelog: https://github.com/Spotifyd/spotifyd/releases/tag/v0.4.0
---
 pkgs/by-name/sp/spotifyd/package.nix | 71 +++++++++++++---------------
 1 file changed, 34 insertions(+), 37 deletions(-)

diff --git a/pkgs/by-name/sp/spotifyd/package.nix b/pkgs/by-name/sp/spotifyd/package.nix
index c2d5da644a0b..04568ad8ca3c 100644
--- a/pkgs/by-name/sp/spotifyd/package.nix
+++ b/pkgs/by-name/sp/spotifyd/package.nix
@@ -2,77 +2,74 @@
   lib,
   stdenv,
   config,
-  fetchFromGitHub,
-  rustPackages,
-  pkg-config,
-  openssl,
-  withALSA ? stdenv.hostPlatform.isLinux,
   alsa-lib,
-  withJack ? stdenv.hostPlatform.isLinux,
+  cmake,
+  dbus,
+  fetchFromGitHub,
   libjack2,
-  withPulseAudio ? config.pulseaudio or stdenv.hostPlatform.isLinux,
   libpulseaudio,
-  withPortAudio ? stdenv.hostPlatform.isDarwin,
-  portaudio,
-  withMpris ? stdenv.hostPlatform.isLinux,
-  withKeyring ? true,
-  dbus,
-  withPipe ? true,
   nix-update-script,
+  openssl,
+  pkg-config,
+  portaudio,
+  rustPlatform,
   testers,
-  spotifyd,
+  withALSA ? stdenv.hostPlatform.isLinux,
+  withJack ? stdenv.hostPlatform.isLinux,
+  withMpris ? stdenv.hostPlatform.isLinux,
+  withPortAudio ? stdenv.hostPlatform.isDarwin,
+  withPulseAudio ? config.pulseaudio or stdenv.hostPlatform.isLinux,
 }:
 
-rustPackages.rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "spotifyd";
-  version = "0.3.5-unstable-2024-12-27";
+  version = "0.4.0";
 
   src = fetchFromGitHub {
     owner = "Spotifyd";
     repo = "spotifyd";
-    rev = "c6e6af449b75225224158aeeef64de485db1139e";
-    hash = "sha256-0HDrnEeqynb4vtJBnXyItprJkP+ZOAKIBP68Ht9xr2c=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-YBh5lcHXqYjyo/MjNNxnycY5AXjvlu+2gAzG6gM4Gjc=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-12yil8Xg3xHeOe/oq9O+Cvkgrx1KhmlQ11d9QHCxtsk=";
+  cargoHash = "sha256-waZ9XNYZ/scyMsNT7bZYqN4Ch4GbuQtwxAYaWTjNZwg=";
 
-  nativeBuildInputs = [ pkg-config ];
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    rustPlatform.bindgenHook
+  ];
 
   buildInputs =
     lib.optionals stdenv.hostPlatform.isLinux [ openssl ]
+    # The `dbus_mpris` feature works on other platforms, but only requires `dbus` on Linux
+    ++ lib.optional (withMpris && stdenv.hostPlatform.isLinux) dbus
     ++ lib.optional (withALSA || withJack) alsa-lib
     ++ lib.optional withJack libjack2
     ++ lib.optional withPulseAudio libpulseaudio
-    ++ lib.optional withPortAudio portaudio
-    # The `dbus_keying` feature works on other platforms, but only requires
-    # `dbus` on Linux
-    ++ lib.optional ((withMpris || withKeyring) && stdenv.hostPlatform.isLinux) dbus;
+    ++ lib.optional withPortAudio portaudio;
+
+  # `aws-lc-sys` fails with this enabled
+  hardeningDisable = [ "strictoverflow" ];
 
   buildNoDefaultFeatures = true;
   buildFeatures =
     lib.optional withALSA "alsa_backend"
     ++ lib.optional withJack "rodiojack_backend"
-    ++ lib.optional withPulseAudio "pulseaudio_backend"
-    ++ lib.optional withPortAudio "portaudio_backend"
     ++ lib.optional withMpris "dbus_mpris"
-    ++ lib.optional withPipe "pipe_backend"
-    ++ lib.optional withKeyring "dbus_keyring";
-
-  doCheck = false;
+    ++ lib.optional withPortAudio "portaudio_backend"
+    ++ lib.optional withPulseAudio "pulseaudio_backend";
 
   passthru = {
-    tests.version = testers.testVersion {
-      package = spotifyd;
-      version = builtins.head (lib.splitString "-" version);
-    };
-    updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+    tests.version = testers.testVersion { package = finalAttrs.finalPackage; };
+    updateScript = nix-update-script { };
   };
 
   meta = {
     description = "Open source Spotify client running as a UNIX daemon";
     homepage = "https://spotifyd.rs/";
-    changelog = "https://github.com/Spotifyd/spotifyd/blob/${src.rev}/CHANGELOG.md";
+    changelog = "https://github.com/Spotifyd/spotifyd/releases/tag/${toString finalAttrs.src.tag}";
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [
       anderslundstedt
@@ -82,4 +79,4 @@ rustPackages.rustPlatform.buildRustPackage rec {
     platforms = lib.platforms.unix;
     mainProgram = "spotifyd";
   };
-}
+})
