From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] flite: format with nixfmt
Date: Sat, 08 Jun 2024 21:43:02 +0000
Message-ID: <318370.patch.6428ef50fa51@nixpkgs.nixlore.dev>
In-Reply-To: <318370@nixpkgs.nixlore.dev>
References: <318370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318370/commits/6428ef50fa51a188ab923ec10a1267fd26224a9c
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flite/package.nix | 23 ++++++++++++++---------
 1 file changed, 14 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/fl/flite/package.nix b/pkgs/by-name/fl/flite/package.nix
index 8573c862726e..8c194d61b221 100644
--- a/pkgs/by-name/fl/flite/package.nix
+++ b/pkgs/by-name/fl/flite/package.nix
@@ -1,13 +1,17 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, alsa-lib
-, fetchpatch
-, libpulseaudio
-, audioBackend ? "pulseaudio"
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  alsa-lib,
+  fetchpatch,
+  libpulseaudio,
+  audioBackend ? "pulseaudio",
 }:
 
-assert lib.assertOneOf "audioBackend" audioBackend [ "alsa" "pulseaudio" ];
+assert lib.assertOneOf "audioBackend" audioBackend [
+  "alsa"
+  "pulseaudio"
+];
 
 stdenv.mkDerivation rec {
   pname = "flite";
@@ -20,7 +24,8 @@ stdenv.mkDerivation rec {
     sha256 = "1n0p81jzndzc1rzgm66kw9ls189ricy5v1ps11y0p2fk1p56kbjf";
   };
 
-  buildInputs = lib.optional (stdenv.isLinux && audioBackend == "alsa") alsa-lib
+  buildInputs =
+    lib.optional (stdenv.isLinux && audioBackend == "alsa") alsa-lib
     ++ lib.optional (stdenv.isLinux && audioBackend == "pulseaudio") libpulseaudio;
 
   # https://github.com/festvox/flite/pull/60.
