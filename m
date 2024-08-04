From: "Aaron Bieber" <aaron@bolddaemon.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ladybird: add missing dependencies
Date: Sun, 04 Aug 2024 15:41:46 +0000
Message-ID: <332271.patch.53e59cdca1c7@nixpkgs.nixlore.dev>
In-Reply-To: <332271@nixpkgs.nixlore.dev>
References: <332271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332271/commits/53e59cdca1c7263b34cff25e51ad470ff2babb35
X-GitHub-Login: qbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes missing -laom, -ldav1d -lyuv.
---
 pkgs/applications/networking/browsers/ladybird/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/applications/networking/browsers/ladybird/default.nix b/pkgs/applications/networking/browsers/ladybird/default.nix
index e6067f1da4aa..4702fc37afb2 100644
--- a/pkgs/applications/networking/browsers/ladybird/default.nix
+++ b/pkgs/applications/networking/browsers/ladybird/default.nix
@@ -1,5 +1,6 @@
 { lib
 , stdenv
+, dav1d
 , fetchFromGitHub
 , fetchzip
 , fetchurl
@@ -10,8 +11,10 @@
 , cmake
 , ninja
 , pkg-config
+, libaom
 , libavif
 , libxcrypt
+, libyuv
 , python3
 , qt6Packages
 , woff2
@@ -118,9 +121,12 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = with qt6Packages; [
+    dav1d
     ffmpeg
+    libaom
     libavif
     libxcrypt
+    libyuv
     qtbase
     qtmultimedia
     skia
