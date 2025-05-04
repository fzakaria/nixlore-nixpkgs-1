From: "Michel Weitbrecht" <slothofanarchy1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] librespot: Add mdns lib depencency
Date: Sun, 04 May 2025 23:11:11 +0000
Message-ID: <404241.patch.bbecb5309054@nixpkgs.nixlore.dev>
In-Reply-To: <404241@nixpkgs.nixlore.dev>
References: <404241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404241/commits/bbecb5309054b87d40317b29c92e8b000fb0f809
X-GitHub-Login: SlothOfAnarchy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mdns is the default zeroconf backend used by librespot, see https://github.com/librespot-org/librespot/blob/8b729540f4ad1e7f8c94ff3bba33095878b24d02/COMPILING.md?plain=1#L68
---
 pkgs/applications/audio/librespot/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/audio/librespot/default.nix b/pkgs/applications/audio/librespot/default.nix
index 6a29a96e470b..151b1fa5cf7b 100644
--- a/pkgs/applications/audio/librespot/default.nix
+++ b/pkgs/applications/audio/librespot/default.nix
@@ -16,6 +16,8 @@
   withRodio ? true,
   withAvahi ? false,
   avahi-compat,
+  withMdns ? true,
+  mdns,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -45,6 +47,7 @@ rustPlatform.buildRustPackage rec {
     [ openssl ]
     ++ lib.optional withALSA alsa-lib
     ++ lib.optional withAvahi avahi-compat
+    ++ lib.optional withMdns mdns
     ++ lib.optional withPortAudio portaudio
     ++ lib.optional withPulseAudio libpulseaudio;
 
@@ -53,6 +56,7 @@ rustPlatform.buildRustPackage rec {
     lib.optional withRodio "rodio-backend"
     ++ lib.optional withALSA "alsa-backend"
     ++ lib.optional withAvahi "with-avahi"
+    ++ lib.optional withMdns "with-libmdns"
     ++ lib.optional withPortAudio "portaudio-backend"
     ++ lib.optional withPulseAudio "pulseaudio-backend";
 
