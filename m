From: "Seth Flynn" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] spotifyd: 0.3.5-unstable-2024-12-27 -> 0.4.0
Date: Sat, 15 Mar 2025 15:06:03 +0000
Message-ID: <390160.patch.69256e895fe9@nixpkgs.nixlore.dev>
In-Reply-To: <390160@nixpkgs.nixlore.dev>
References: <390160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390160/commits/69256e895fe96252869f960b05182743b7ec0c94
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Spotifyd/spotifyd/compare/c6e6af449b75225224158aeeef64de485db1139e...v0.4.0

Changelog: https://github.com/Spotifyd/spotifyd/releases/tag/v0.4.0
(cherry picked from commit b0d5f62f8b4c14eaf48acf460c2ba0447ad10bfd)
---
 pkgs/by-name/sp/spotifyd/package.nix | 71 ++++++++++++++--------------
 1 file changed, 35 insertions(+), 36 deletions(-)

diff --git a/pkgs/by-name/sp/spotifyd/package.nix b/pkgs/by-name/sp/spotifyd/package.nix
index 627a15215fdc..7dc6781cfc15 100644
--- a/pkgs/by-name/sp/spotifyd/package.nix
+++ b/pkgs/by-name/sp/spotifyd/package.nix
@@ -2,76 +2,75 @@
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
-  testers,
+  openssl,
+  pkg-config,
+  portaudio,
+  rustPlatform,
   spotifyd,
+  testers,
+  withALSA ? stdenv.hostPlatform.isLinux,
+  withJack ? stdenv.hostPlatform.isLinux,
+  withMpris ? stdenv.hostPlatform.isLinux,
+  withPortAudio ? stdenv.hostPlatform.isDarwin,
+  withPulseAudio ? config.pulseaudio or stdenv.hostPlatform.isLinux,
 }:
 
-rustPackages.rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage rec {
   pname = "spotifyd";
-  version = "0.3.5-unstable-2024-12-27";
+  version = "0.4.0";
 
   src = fetchFromGitHub {
     owner = "Spotifyd";
     repo = "spotifyd";
-    rev = "c6e6af449b75225224158aeeef64de485db1139e";
-    hash = "sha256-0HDrnEeqynb4vtJBnXyItprJkP+ZOAKIBP68Ht9xr2c=";
+    tag = "v${version}";
+    hash = "sha256-YBh5lcHXqYjyo/MjNNxnycY5AXjvlu+2gAzG6gM4Gjc=";
   };
 
-  cargoHash = "sha256-bRO7cK+BlAUEr6DlK7GSJf/WNoCM4SYq/lZ8e9ENJZw=";
+  useFetchCargoVendor = true;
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
+    tests.version = testers.testVersion { package = spotifyd; };
+    updateScript = nix-update-script { };
   };
 
   meta = {
     description = "Open source Spotify client running as a UNIX daemon";
     homepage = "https://spotifyd.rs/";
-    changelog = "https://github.com/Spotifyd/spotifyd/blob/${src.rev}/CHANGELOG.md";
+    changelog = "https://github.com/Spotifyd/spotifyd/releases/tag/${src.tag}";
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [
       anderslundstedt
