From: "Matteo Pacini" <m+github@matteopacini.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kew: linux audio fix
Date: Wed, 23 Apr 2025 20:55:02 +0000
Message-ID: <401236.patch.d6bbfcdfc89a@nixpkgs.nixlore.dev>
In-Reply-To: <401236@nixpkgs.nixlore.dev>
References: <401236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401236/commits/d6bbfcdfc89abdb15439b4dbbf3874d13c64e847
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ke/kew/package.nix | 45 +++++++++++++++++++++++++++------
 1 file changed, 37 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ke/kew/package.nix b/pkgs/by-name/ke/kew/package.nix
index ef1bb480003f..5bcd51ad9ead 100644
--- a/pkgs/by-name/ke/kew/package.nix
+++ b/pkgs/by-name/ke/kew/package.nix
@@ -1,20 +1,29 @@
 {
+  config,
   lib,
   stdenv,
-  fetchFromGitHub,
-  fftwFloat,
+  alsa-lib,
+  autoPatchelfHook,
   chafa,
   curl,
+  faad2,
+  fetchFromGitHub,
+  fftwFloat,
   glib,
+  libogg,
   libopus,
-  opusfile,
+  libjack2,
+  libpulseaudio,
   libvorbis,
-  taglib,
-  faad2,
-  libogg,
+  nix-update-script,
+  opusfile,
   pkg-config,
+  taglib,
   versionCheckHook,
-  nix-update-script,
+
+  withALSA ? stdenv.hostPlatform.isLinux,
+  withJACK ? false,
+  withPulseaudio ? config.pulseaudio or stdenv.hostPlatform.isLinux,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -28,7 +37,14 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-nntbxDy1gfd4F/FvlilLeOAepqtxhnYE2XRjJSlFvgI=";
   };
 
-  nativeBuildInputs = [ pkg-config ];
+  nativeBuildInputs =
+    [
+      pkg-config
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      autoPatchelfHook
+    ];
+
   buildInputs = [
     fftwFloat.dev
     chafa
@@ -42,6 +58,19 @@ stdenv.mkDerivation (finalAttrs: {
     libogg
   ];
 
+  runtimeDependencies =
+    lib.optionals withPulseaudio [
+      libpulseaudio
+    ]
+    ++ lib.optionals (withALSA || withJACK) [
+      alsa-lib
+    ]
+    ++ lib.optionals withJACK [
+      libjack2
+    ];
+
+  enableParallelBuilding = true;
+
   installFlags = [
     "MAN_DIR=${placeholder "out"}/share/man"
     "PREFIX=${placeholder "out"}"
