From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/14] portaudio: make JACK and ALSA support optional
Date: Mon, 31 Mar 2025 19:24:07 +0000
Message-ID: <394989.patch.8c4cd7c47e54@nixpkgs.nixlore.dev>
In-Reply-To: <394989@nixpkgs.nixlore.dev>
References: <394989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394989/commits/8c4cd7c47e5459cfc65c9d370e0c045ad37c6d4c
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/portaudio/package.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/po/portaudio/package.nix b/pkgs/by-name/po/portaudio/package.nix
index ad0b399e985c..253e3a20f458 100644
--- a/pkgs/by-name/po/portaudio/package.nix
+++ b/pkgs/by-name/po/portaudio/package.nix
@@ -4,7 +4,9 @@
   stdenv,
   cmake,
   fetchFromGitHub,
+  alsaSupport ? stdenv.hostPlatform.isLinux,
   alsa-lib,
+  jackSupport ? true,
   libjack2,
   pulseSupport ? config.pulseaudio or stdenv.hostPlatform.isLinux,
   libpulseaudio,
@@ -39,15 +41,15 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   propagatedBuildInputs =
-    [
-      libjack2
-    ]
-    ++ lib.optionals pulseSupport [ libpulseaudio ]
-    # Enabling alsa causes linux-only sources to be built
-    ++ lib.optionals stdenv.hostPlatform.isLinux [ alsa-lib ];
+    lib.optionals alsaSupport [ alsa-lib ]
+    ++ lib.optionals jackSupport [ libjack2 ]
+    ++ lib.optionals pulseSupport [ libpulseaudio ];
 
   cmakeFlags = lib.mapAttrsToList (flag: value: lib.cmakeBool flag value) {
     BUILD_SHARED_LIBS = !stdenv.hostPlatform.isStatic;
+
+    PA_USE_ALSA = alsaSupport;
+    PA_USE_JACK = jackSupport;
     PA_USE_PULSEAUDIO = pulseSupport;
   };
 
