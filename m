From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 018/100] immich: 1.123.0 -> 1.124.2
Date: Fri, 07 Feb 2025 18:15:51 +0000
Message-ID: <380161.patch.d9d221e230f4@nixpkgs.nixlore.dev>
In-Reply-To: <380161@nixpkgs.nixlore.dev>
References: <380161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380161/commits/d9d221e230f4f1c51e4071aa82706badaa28d131
X-GitHub-Login: nickpnevmati
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/immich-app/immich/compare/refs/tags/v1.123.0...v1.124.2

Changelog: https://github.com/immich-app/immich/releases/tag/v1.124.0
           https://github.com/immich-app/immich/releases/tag/v1.124.1
           https://github.com/immich-app/immich/releases/tag/v1.124.2
(cherry picked from commit b96bce0598349bcf6210db7a5c9275400861843b)
---
 pkgs/by-name/im/immich/package.nix  | 18 ++++++++++++------
 pkgs/by-name/im/immich/sources.json | 24 ++++++++++++------------
 2 files changed, 24 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/im/immich/package.nix b/pkgs/by-name/im/immich/package.nix
index a2c1f6a55864..759925c0e451 100644
--- a/pkgs/by-name/im/immich/package.nix
+++ b/pkgs/by-name/im/immich/package.nix
@@ -5,7 +5,7 @@
   fetchFromGitHub,
   fetchpatch2,
   python3,
-  nodejs_20,
+  nodejs,
   node-gyp,
   runCommand,
   nixosTests,
@@ -27,7 +27,6 @@
   vips,
 }:
 let
-  nodejs = nodejs_20;
   buildNpmPackage' = buildNpmPackage.override { inherit nodejs; };
   sources = lib.importJSON ./sources.json;
   inherit (sources) version;
@@ -132,12 +131,12 @@ let
 
   node-addon-api = stdenvNoCC.mkDerivation rec {
     pname = "node-addon-api";
-    version = "8.0.0";
+    version = "8.3.0";
     src = fetchFromGitHub {
       owner = "nodejs";
       repo = "node-addon-api";
       tag = "v${version}";
-      hash = "sha256-k3v8lK7uaEJvcaj1sucTjFZ6+i5A6w/0Uj9rYlPhjCE=";
+      hash = "sha256-7KkJkMNX352XnWTOC6mJB+IcFrda20UENcNwoXWDm+s=";
     };
     installPhase = ''
       mkdir $out
@@ -181,7 +180,15 @@ buildNpmPackage' {
   # Required because vips tries to write to the cache dir
   makeCacheWritable = true;
 
+  # we manually build sharp from source later on
+  # FIXME figure out why otherwise it fails with
+  #     error: 'NewOrCopy' is not a member of 'Napi::Buffer<char>'
+  env.SHARP_IGNORE_GLOBAL_LIBVIPS = 1;
+
   preBuild = ''
+    unset SHARP_IGNORE_GLOBAL_LIBVIPS
+    export SHARP_FORCE_GLOBAL_LIBVIPS=1
+
     pushd node_modules/sharp
 
     mkdir node_modules
@@ -205,8 +212,7 @@ buildNpmPackage' {
     npm prune --omit=dev
 
     # remove build artifacts that bloat the closure
-    rm -r node_modules/bcrypt/{build-tmp-napi-v3,node_modules/node-addon-api,src,test}
-    rm -r node_modules/msgpackr-extract/build
+    rm -r node_modules/**/{*.target.mk,binding.Makefile,config.gypi,Makefile,Release/.deps}
 
     mkdir -p $out/build
     mv package.json package-lock.json node_modules dist resources $out/
diff --git a/pkgs/by-name/im/immich/sources.json b/pkgs/by-name/im/immich/sources.json
index e21f0c0c1cb7..27ea111b151d 100644
--- a/pkgs/by-name/im/immich/sources.json
+++ b/pkgs/by-name/im/immich/sources.json
@@ -1,26 +1,26 @@
 {
-  "version": "1.123.0",
-  "hash": "sha256-qzNujf8zRtml57EmyPu0qY0dbswcLhPSHOuGRkSXtVY=",
+  "version": "1.124.2",
+  "hash": "sha256-EIp1KH2sNvEiB3wl6m0IiAUyDwBETgKlSXCrIsw73Oo=",
   "components": {
     "cli": {
-      "npmDepsHash": "sha256-L94vKYmNWO3IcJh+ZtJ2EBz6h3G9jeyqyw44tto8bQ0=",
-      "version": "2.2.37"
+      "npmDepsHash": "sha256-k3sA4OcjlvzMMI2GsUYks2fIj7LG89H3OX4vTZOCIOo=",
+      "version": "2.2.40"
     },
     "server": {
-      "npmDepsHash": "sha256-JUFeaaT4uqyff48nDMrlvC8maU+BjwNU3xcOOR1f8F4=",
-      "version": "1.123.0"
+      "npmDepsHash": "sha256-O0XqMOUYy7VdumDDbSenMy22lgZLCDy/GpaSVNs+k4I=",
+      "version": "1.124.2"
     },
     "web": {
-      "npmDepsHash": "sha256-eq+VJVBZGVoMgAjdp/F+bu24cHSneAoTWpeft59Gig8=",
-      "version": "1.123.0"
+      "npmDepsHash": "sha256-f3p0HT7l3hXFEo+8AvKEn8QvH6KOTMGZOvaOAPxv3Kc=",
+      "version": "1.124.2"
     },
     "open-api/typescript-sdk": {
-      "npmDepsHash": "sha256-n5B0fKRhDTrobT7SGUAMqsWSkHW4pEYRVzlMqAyfJwk=",
-      "version": "1.123.0"
+      "npmDepsHash": "sha256-uk4Gfs10TIsbD4VdHt7a9Fub8PcT6R8ksfvnOLFs/Zo=",
+      "version": "1.124.2"
     },
     "geonames": {
-      "timestamp": "20241217171200",
-      "hash": "sha256-A21TooXLWSmCW4NaYq+2juaNlAmzTT76ZwtF5NcJcLU="
+      "timestamp": "20250108222614",
+      "hash": "sha256-gCi0iFQplv4XizDi9DYEVekFFe46DM4X2YiPSe7ugR4="
     }
   }
 }
