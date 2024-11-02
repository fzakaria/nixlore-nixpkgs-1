From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] distrho-ports: format with nixfmt-rfc-style
Date: Sat, 02 Nov 2024 16:26:31 +0000
Message-ID: <353163.patch.1c7f59847f56@nixpkgs.nixlore.dev>
In-Reply-To: <353163@nixpkgs.nixlore.dev>
References: <353163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353163/commits/1c7f59847f56487d5d535d7980d9df2fe662c0f9
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 pkgs/by-name/di/distrho-ports/package.nix | 51 ++++++++++++++---------
 1 file changed, 32 insertions(+), 19 deletions(-)

diff --git a/pkgs/by-name/di/distrho-ports/package.nix b/pkgs/by-name/di/distrho-ports/package.nix
index 1da0b6ee0d22..3c007ca05335 100644
--- a/pkgs/by-name/di/distrho-ports/package.nix
+++ b/pkgs/by-name/di/distrho-ports/package.nix
@@ -1,22 +1,24 @@
-{ lib
-, stdenv
-, alsa-lib
-, fetchFromGitHub
-, fftwFloat
-, freetype
-, libGL
-, libX11
-, libXcursor
-, libXext
-, libXrender
-, meson
-, ninja
-, pkg-config
+{
+  lib,
+  stdenv,
+  alsa-lib,
+  fetchFromGitHub,
+  fftwFloat,
+  freetype,
+  libGL,
+  libX11,
+  libXcursor,
+  libXext,
+  libXrender,
+  meson,
+  ninja,
+  pkg-config,
 }:
 
-let rpathLibs = [
-  fftwFloat
-];
+let
+  rpathLibs = [
+    fftwFloat
+  ];
 in
 stdenv.mkDerivation rec {
   pname = "distrho-ports";
@@ -29,7 +31,11 @@ stdenv.mkDerivation rec {
     sha256 = "00fgqwayd20akww3n2imyqscmyrjyc9jj0ar13k9dhpaxqk2jxbf";
   };
 
-  nativeBuildInputs = [ pkg-config meson ninja ];
+  nativeBuildInputs = [
+    pkg-config
+    meson
+    ninja
+  ];
 
   buildInputs = rpathLibs ++ [
     alsa-lib
@@ -91,7 +97,14 @@ stdenv.mkDerivation rec {
         vitalium
         wolpertinger
     '';
-    license = with licenses; [ gpl2Only gpl3Only gpl2Plus lgpl2Plus lgpl3Only mit ];
+    license = with licenses; [
+      gpl2Only
+      gpl3Only
+      gpl2Plus
+      lgpl2Plus
+      lgpl3Only
+      mit
+    ];
     maintainers = [ ];
     platforms = [ "x86_64-linux" ];
   };
