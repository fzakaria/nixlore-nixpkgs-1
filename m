From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] immich: 1.126.1 -> 1.127.0
Date: Thu, 27 Feb 2025 06:11:49 +0000
Message-ID: <385479.patch.c323bd7a22dd@nixpkgs.nixlore.dev>
In-Reply-To: <385479@nixpkgs.nixlore.dev>
References: <385479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385479/commits/c323bd7a22ddf71762ae13523d46c3c8846e8f25
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/immich-app/immich/compare/refs/tags/v1.126.1...v1.127.0

Changelog: https://github.com/immich-app/immich/releases/tag/v1.127.0
(cherry picked from commit f6ff73e258e451941a616123597c2875b61296d5)
---
 pkgs/by-name/im/immich/package.nix  | 24 ++++++++++++++++++++++++
 pkgs/by-name/im/immich/sources.json | 20 ++++++++++----------
 2 files changed, 34 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/im/immich/package.nix b/pkgs/by-name/im/immich/package.nix
index 06839ba36e60..17370fc1abfe 100644
--- a/pkgs/by-name/im/immich/package.nix
+++ b/pkgs/by-name/im/immich/package.nix
@@ -17,12 +17,19 @@
   cacert,
   unzip,
   # runtime deps
+  cairo,
   exiftool,
+  giflib,
   jellyfin-ffmpeg, # Immich depends on the jellyfin customizations, see https://github.com/NixOS/nixpkgs/issues/351943
   imagemagick,
+  libjpeg,
+  libpng,
   libraw,
   libheif,
+  librsvg,
+  pango,
   perl,
+  pixman,
   vips,
 }:
 let
@@ -119,6 +126,23 @@ let
       ln -s node_modules/@immich/sdk/node_modules/@oazapfts node_modules/
     '';
 
+    env.npm_config_build_from_source = "true";
+
+    nativeBuildInputs = [
+      pkg-config
+    ];
+
+    buildInputs = [
+      # https://github.com/Automattic/node-canvas/blob/master/Readme.md#compiling
+      cairo
+      giflib
+      libjpeg
+      libpng
+      librsvg
+      pango
+      pixman
+    ];
+
     installPhase = ''
       runHook preInstall
 
diff --git a/pkgs/by-name/im/immich/sources.json b/pkgs/by-name/im/immich/sources.json
index 01e73c01ac11..fe812ff8b2b0 100644
--- a/pkgs/by-name/im/immich/sources.json
+++ b/pkgs/by-name/im/immich/sources.json
@@ -1,22 +1,22 @@
 {
-  "version": "1.126.1",
-  "hash": "sha256-sUdnuO/FhTCpYEqeJ5DTL4AQZC1Li990M2viWPCxnFc=",
+  "version": "1.127.0",
+  "hash": "sha256-9lCMVQxMNNZgu9KTxNJfE4woZ+xLhS8JvfurtC/nf8c=",
   "components": {
     "cli": {
-      "npmDepsHash": "sha256-Al2cA4Fqn4IFMDyvoaRpxuAqbiwN9uP16RGapIQonps=",
-      "version": "2.2.50"
+      "npmDepsHash": "sha256-iKKENhyGgAfpetYt4SPxvJZrxYWevMID0jjCou9t8X8=",
+      "version": "2.2.51"
     },
     "server": {
-      "npmDepsHash": "sha256-qjSX8tu4HTYZneb7+hfPvcbU2raoeNuAbSXJlr0k0V4=",
-      "version": "1.126.1"
+      "npmDepsHash": "sha256-ZWRiQlXHXofUiyxNY74RL4IMIpv5XhNrR6g/GUcyaDA=",
+      "version": "1.127.0"
     },
     "web": {
-      "npmDepsHash": "sha256-LlOVgSrfSWIp8VSwKwUb/1sxLOjVqssXAyfVhVPtle4=",
-      "version": "1.126.1"
+      "npmDepsHash": "sha256-A7bhxO/l0x5UoFCSy48BbUZX4mOXsXQwSS3EQHnAsFE=",
+      "version": "1.127.0"
     },
     "open-api/typescript-sdk": {
-      "npmDepsHash": "sha256-noStzQk2AGWDqDiRNBvfd+hWF+RXgwoh9s08vRMiK2w=",
-      "version": "1.126.1"
+      "npmDepsHash": "sha256-14bcRhQi0VoodQl+GoK+uXFSqqDou7C2Rh50UoW71J8=",
+      "version": "1.127.0"
     },
     "geonames": {
       "timestamp": "20250129185843",
