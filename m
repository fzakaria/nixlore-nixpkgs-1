From: "Lennis" <x@lennis.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] librespot: adding support for feature with-libmdns, fixing errors "Credentials are required if discovery and oauth login are disabled."
Date: Fri, 20 Dec 2024 09:35:18 +0000
Message-ID: <366754.patch.757adbd9eef4@nixpkgs.nixlore.dev>
In-Reply-To: <366754@nixpkgs.nixlore.dev>
References: <366754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366754/commits/757adbd9eef47e78ead8dc095991b8bf0d45979a
X-GitHub-Login: lennis-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/librespot/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/librespot/default.nix b/pkgs/applications/audio/librespot/default.nix
index bbc55b41de22..7b8299c1cd03 100644
--- a/pkgs/applications/audio/librespot/default.nix
+++ b/pkgs/applications/audio/librespot/default.nix
@@ -14,6 +14,7 @@
   withPulseAudio ? false,
   libpulseaudio,
   withRodio ? true,
+  withLibmDNS ? true,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -49,7 +50,8 @@ rustPlatform.buildRustPackage rec {
     lib.optional withRodio "rodio-backend"
     ++ lib.optional withALSA "alsa-backend"
     ++ lib.optional withPortAudio "portaudio-backend"
-    ++ lib.optional withPulseAudio "pulseaudio-backend";
+    ++ lib.optional withPulseAudio "pulseaudio-backend"
+    ++ lib.optional withLibmDNS "with-libmdns";
 
   postFixup = lib.optionalString withALSA ''
     wrapProgram "$out/bin/librespot" \
