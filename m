From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] gnuk: format with nixfmt-rfc-style
Date: Sat, 02 Nov 2024 21:16:54 +0000
Message-ID: <353217.patch.4e63264c5427@nixpkgs.nixlore.dev>
In-Reply-To: <353217@nixpkgs.nixlore.dev>
References: <353217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353217/commits/4e63264c5427e2e09db6f4252dd2f8d7aa5792d0
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 pkgs/misc/gnuk/default.nix | 27 +++++++++++++++++++++------
 1 file changed, 21 insertions(+), 6 deletions(-)

diff --git a/pkgs/misc/gnuk/default.nix b/pkgs/misc/gnuk/default.nix
index 29198c196ad5..9da9e1d69af3 100644
--- a/pkgs/misc/gnuk/default.nix
+++ b/pkgs/misc/gnuk/default.nix
@@ -1,8 +1,15 @@
-{ lib, stdenv, gcc-arm-embedded, binutils-arm-embedded, makeWrapper
-, python3Packages, fetchgit
+{
+  lib,
+  stdenv,
+  gcc-arm-embedded,
+  binutils-arm-embedded,
+  makeWrapper,
+  python3Packages,
+  fetchgit,
 
-# Extra options
-, vid ? "234b", pid ? "0000"
+  # Extra options
+  vid ? "234b",
+  pid ? "0000",
 }:
 
 stdenv.mkDerivation {
@@ -16,8 +23,16 @@ stdenv.mkDerivation {
     sha256 = "16wa3xsaq4r8caw6c24hnv4j78bklacix4in2y66j35h68ggr3j1";
   };
 
-  nativeBuildInputs = [ gcc-arm-embedded binutils-arm-embedded makeWrapper ];
-  buildInputs = with python3Packages; [ python pyusb colorama ];
+  nativeBuildInputs = [
+    gcc-arm-embedded
+    binutils-arm-embedded
+    makeWrapper
+  ];
+  buildInputs = with python3Packages; [
+    python
+    pyusb
+    colorama
+  ];
 
   configurePhase = ''
     cd src
