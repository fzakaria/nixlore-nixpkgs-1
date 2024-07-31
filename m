From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] photoprism: 240420-ef5f14bc4 -> 240711-2197af848
Date: Wed, 31 Jul 2024 17:12:31 +0000
Message-ID: <331336.patch.b34d85f1b957@nixpkgs.nixlore.dev>
In-Reply-To: <331336@nixpkgs.nixlore.dev>
References: <331336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331336/commits/b34d85f1b957be94ba83b112e1751834169d9e62
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/photoprism/photoprism/releases/tag/240523-923ee0cf7
https://github.com/photoprism/photoprism/releases/tag/240528-977d6c0de
https://github.com/photoprism/photoprism/releases/tag/240531-60b3a4628
https://github.com/photoprism/photoprism/releases/tag/240711-2197af848
---
 pkgs/servers/photoprism/backend.nix  | 12 ++++++++++--
 pkgs/servers/photoprism/default.nix  | 10 ++++++----
 pkgs/servers/photoprism/frontend.nix |  2 +-
 3 files changed, 17 insertions(+), 7 deletions(-)

diff --git a/pkgs/servers/photoprism/backend.nix b/pkgs/servers/photoprism/backend.nix
index c1fc2f5b00c4..a996e966dfc0 100644
--- a/pkgs/servers/photoprism/backend.nix
+++ b/pkgs/servers/photoprism/backend.nix
@@ -1,12 +1,20 @@
-{ lib, buildGoModule, coreutils, libtensorflow, src, version, ... }:
+{ lib, buildGoModule, coreutils, libtensorflow, src, version
+, pkg-config
+, vips
+}:
 
 buildGoModule rec {
   inherit src version;
   pname = "photoprism-backend";
 
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
   buildInputs = [
     coreutils
     libtensorflow
+    vips
   ];
 
   ldflags = [
@@ -19,7 +27,7 @@ buildGoModule rec {
     substituteInPlace internal/commands/passwd.go --replace '/bin/stty' "${coreutils}/bin/stty"
   '';
 
-  vendorHash = "sha256-ogJ/FwWJt1L0NGKX29tqWmHo4WslzC7ck5r7vn5PEuY=";
+  vendorHash = "sha256-6xE1j/Vh9ltE6TpBkvjK4rzLyXv8OJzy84vf9Iqw3yU=";
 
   subPackages = [ "cmd/photoprism" ];
 
diff --git a/pkgs/servers/photoprism/default.nix b/pkgs/servers/photoprism/default.nix
index c9b05257de86..d7e092943af7 100644
--- a/pkgs/servers/photoprism/default.nix
+++ b/pkgs/servers/photoprism/default.nix
@@ -1,14 +1,15 @@
-{ pkgs, lib, stdenv, fetchFromGitHub, fetchzip, darktable, rawtherapee, ffmpeg, libheif, exiftool, imagemagick, makeWrapper, testers }:
+{ pkgs, lib, stdenv, fetchFromGitHub, fetchzip, darktable, rawtherapee, ffmpeg_7, libheif, exiftool, imagemagick, makeWrapper, testers
+, librsvg }:
 
 let
-  version = "240420-ef5f14bc4";
+  version = "240711-2197af848";
   pname = "photoprism";
 
   src = fetchFromGitHub {
     owner = pname;
     repo = pname;
     rev = version;
-    hash = "sha256-oJRd4eTwoTYKAJAsG9y0mnG+zF+eeLlSXNgaKLcb43w=";
+    hash = "sha256-ihDv5c5RUjDbFcAHJjzp/8qCwKfA+rlFXPziaYarzs8=";
   };
 
   libtensorflow = pkgs.callPackage ./libtensorflow.nix { };
@@ -61,7 +62,8 @@ stdenv.mkDerivation {
       --set PHOTOPRISM_DARKTABLE_BIN ${darktable}/bin/darktable-cli \
       --set PHOTOPRISM_RAWTHERAPEE_BIN ${rawtherapee}/bin/rawtherapee-cli \
       --set PHOTOPRISM_HEIFCONVERT_BIN ${libheif}/bin/heif-convert \
-      --set PHOTOPRISM_FFMPEG_BIN ${ffmpeg}/bin/ffmpeg \
+      --set PHOTOPRISM_RSVGCONVERT_BIN ${librsvg}/bin/rsvg-convert \
+      --set PHOTOPRISM_FFMPEG_BIN ${ffmpeg_7}/bin/ffmpeg \
       --set PHOTOPRISM_EXIFTOOL_BIN ${exiftool}/bin/exiftool \
       --set PHOTOPRISM_IMAGEMAGICK_BIN ${imagemagick}/bin/convert
 
diff --git a/pkgs/servers/photoprism/frontend.nix b/pkgs/servers/photoprism/frontend.nix
index 67f2cdd147a8..84449f758d24 100644
--- a/pkgs/servers/photoprism/frontend.nix
+++ b/pkgs/servers/photoprism/frontend.nix
@@ -8,7 +8,7 @@ buildNpmPackage {
     cd frontend
   '';
 
-  npmDepsHash = "sha256-mgDg6awsEHkZyMzvFLwlfXGjdvjtwkNJiiNcnRBSJVo=";
+  npmDepsHash = "sha256-y2Mj0sJP2urTDrsVPReVFi7G9fLjuKz76vDPLvkaMFA=";
 
   installPhase = ''
     runHook preInstall
