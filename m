From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/14] portaudio: enable PulseAudio support
Date: Mon, 31 Mar 2025 19:24:06 +0000
Message-ID: <394989.patch.7fb4082a8d66@nixpkgs.nixlore.dev>
In-Reply-To: <394989@nixpkgs.nixlore.dev>
References: <394989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394989/commits/7fb4082a8d6638681ae02304bc895ea265333fc9
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/portaudio/package.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/po/portaudio/package.nix b/pkgs/by-name/po/portaudio/package.nix
index ff8ee350b7a2..ad0b399e985c 100644
--- a/pkgs/by-name/po/portaudio/package.nix
+++ b/pkgs/by-name/po/portaudio/package.nix
@@ -1,10 +1,13 @@
 {
+  config,
   lib,
   stdenv,
   cmake,
   fetchFromGitHub,
   alsa-lib,
   libjack2,
+  pulseSupport ? config.pulseaudio or stdenv.hostPlatform.isLinux,
+  libpulseaudio,
   pkg-config,
   which,
   testers,
@@ -39,12 +42,14 @@ stdenv.mkDerivation (finalAttrs: {
     [
       libjack2
     ]
+    ++ lib.optionals pulseSupport [ libpulseaudio ]
     # Enabling alsa causes linux-only sources to be built
     ++ lib.optionals stdenv.hostPlatform.isLinux [ alsa-lib ];
 
-  cmakeFlags = [
-    (lib.cmakeBool "BUILD_SHARED_LIBS" (!stdenv.hostPlatform.isStatic))
-  ];
+  cmakeFlags = lib.mapAttrsToList (flag: value: lib.cmakeBool flag value) {
+    BUILD_SHARED_LIBS = !stdenv.hostPlatform.isStatic;
+    PA_USE_PULSEAUDIO = pulseSupport;
+  };
 
   postPatch = ''
     # remove prefix from library and include paths
