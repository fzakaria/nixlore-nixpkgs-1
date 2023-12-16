From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] SDL_image: 1.2.12 -> 1.2.12-unstable-2025-02-13
Date: Sat, 16 Dec 2023 22:14:49 +0000
Message-ID: <274836.patch.2e4f81754e92@nixpkgs.nixlore.dev>
In-Reply-To: <274836@nixpkgs.nixlore.dev>
References: <274836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274836/commits/2e4f81754e928ed25032677900f415b93b65045e
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/libsdl-org/SDL_image/compare/release-1.2.12...74e8d577216e3c3a969e67b68b2e4769fcbf8fdd
---
 .../sd/SDL_image/clang16-webp-errors.patch    | 16 ----------
 pkgs/by-name/sd/SDL_image/package.nix         | 32 ++++++++-----------
 2 files changed, 14 insertions(+), 34 deletions(-)
 delete mode 100644 pkgs/by-name/sd/SDL_image/clang16-webp-errors.patch

diff --git a/pkgs/by-name/sd/SDL_image/clang16-webp-errors.patch b/pkgs/by-name/sd/SDL_image/clang16-webp-errors.patch
deleted file mode 100644
index b696dcc9904c..000000000000
--- a/pkgs/by-name/sd/SDL_image/clang16-webp-errors.patch
+++ /dev/null
@@ -1,16 +0,0 @@
-diff -ur a/IMG_webp.c b/IMG_webp.c
---- a/IMG_webp.c	2012-01-20 20:51:33.000000000 -0500
-+++ b/IMG_webp.c	2024-07-24 20:48:58.697398200 -0400
-@@ -47,9 +47,9 @@
- static struct {
- 	int loaded;
- 	void *handle;
--	int/*VP8StatuCode*/ (*webp_get_features_internal) (const uint8_t *data, uint32_t data_size, WebPBitstreamFeatures* const features, int decoder_abi_version);
--	uint8_t*	(*webp_decode_rgb_into) (const uint8_t* data, uint32_t data_size, uint8_t* output_buffer, int output_buffer_size, int output_stride);
--	uint8_t*	(*webp_decode_rgba_into) (const uint8_t* data, uint32_t data_size, uint8_t* output_buffer, int output_buffer_size, int output_stride);
-+	VP8StatusCode	(*webp_get_features_internal) (const uint8_t *data, size_t data_size, WebPBitstreamFeatures* const features, int decoder_abi_version);
-+	uint8_t*	(*webp_decode_rgb_into) (const uint8_t* data, size_t data_size, uint8_t* output_buffer, size_t output_buffer_size, int output_stride);
-+	uint8_t*	(*webp_decode_rgba_into) (const uint8_t* data, size_t data_size, uint8_t* output_buffer, size_t output_buffer_size, int output_stride);
- } lib;
- 
- #ifdef LOAD_WEBP_DYNAMIC
diff --git a/pkgs/by-name/sd/SDL_image/package.nix b/pkgs/by-name/sd/SDL_image/package.nix
index 61943b2896be..361d33641b6f 100644
--- a/pkgs/by-name/sd/SDL_image/package.nix
+++ b/pkgs/by-name/sd/SDL_image/package.nix
@@ -1,8 +1,7 @@
 {
   lib,
   SDL,
-  fetchpatch,
-  fetchurl,
+  fetchFromGitHub,
   giflib,
   libXpm,
   libjpeg,
@@ -11,29 +10,20 @@
   libwebp,
   pkg-config,
   stdenv,
+  unstableGitUpdater,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "SDL_image";
-  version = "1.2.12";
+  version = "1.2.12-unstable-2025-02-13";
 
-  src = fetchurl {
-    url = "https://www.libsdl.org/projects/SDL_image/release/SDL_image-${finalAttrs.version}.tar.gz";
-    hash = "sha256-C5ByKYRWEATehIR3RNVmgJ27na9zKp5QO5GhtahOVpk=";
+  src = fetchFromGitHub {
+    owner = "libsdl-org";
+    repo = "SDL_image";
+    rev = "74e8d577216e3c3a969e67b68b2e4769fcbf8fdd";
+    hash = "sha256-WSNH7Pw/tL5rgPQtOjxRGp2UlYSJJmXS2YQS+fAkXSc=";
   };
 
-  patches = [
-    # Fixed security vulnerability in XCF image loader
-    (fetchpatch {
-      name = "CVE-2017-2887";
-      url = "https://github.com/libsdl-org/SDL_image/commit/e7723676825cd2b2ffef3316ec1879d7726618f2.patch";
-      includes = [ "IMG_xcf.c" ];
-      hash = "sha256-Z0nyEtE1LNGsGsN9SFG8ZyPDdunmvg81tUnEkrJQk5w=";
-    })
-    # Fixes incompatible function pointer type errors with clang 16
-    ./clang16-webp-errors.patch
-  ];
-
   configureFlags = [
     # Disable dynamic loading or else dlopen will fail because of no proper
     # rpath
@@ -70,6 +60,12 @@ stdenv.mkDerivation (finalAttrs: {
 
   strictDeps = true;
 
+  passthru.updateScript = unstableGitUpdater {
+    tagFormat = "release-1.*";
+    tagPrefix = "release-";
+    branch = "SDL-1.2";
+  };
+
   meta = {
     homepage = "http://www.libsdl.org/projects/SDL_image/";
     description = "SDL image library";
