From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/14] portaudio: enable OSS support
Date: Mon, 31 Mar 2025 19:24:08 +0000
Message-ID: <394989.patch.3c9a6e3b47b7@nixpkgs.nixlore.dev>
In-Reply-To: <394989@nixpkgs.nixlore.dev>
References: <394989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394989/commits/3c9a6e3b47b7bce26bb3f32726cb472c1f8e45ad
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/portaudio/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/po/portaudio/package.nix b/pkgs/by-name/po/portaudio/package.nix
index 253e3a20f458..e8127fd98199 100644
--- a/pkgs/by-name/po/portaudio/package.nix
+++ b/pkgs/by-name/po/portaudio/package.nix
@@ -8,6 +8,7 @@
   alsa-lib,
   jackSupport ? true,
   libjack2,
+  ossSupport ? stdenv.hostPlatform.isBSD,
   pulseSupport ? config.pulseaudio or stdenv.hostPlatform.isLinux,
   libpulseaudio,
   pkg-config,
@@ -50,6 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
 
     PA_USE_ALSA = alsaSupport;
     PA_USE_JACK = jackSupport;
+    PA_USE_OSS = ossSupport;
     PA_USE_PULSEAUDIO = pulseSupport;
   };
 
