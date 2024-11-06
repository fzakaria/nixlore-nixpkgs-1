From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] antiprism: modernize
Date: Wed, 06 Nov 2024 21:50:35 +0000
Message-ID: <354091.patch.a3c418040504@nixpkgs.nixlore.dev>
In-Reply-To: <354091@nixpkgs.nixlore.dev>
References: <354091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354091/commits/a3c418040504e18b8eb9bb50d9973318461850a6
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/antiprism/package.nix | 35 +++++++++++++++++----------
 1 file changed, 22 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/an/antiprism/package.nix b/pkgs/by-name/an/antiprism/package.nix
index 624042676d2b..63a0993084e2 100644
--- a/pkgs/by-name/an/antiprism/package.nix
+++ b/pkgs/by-name/an/antiprism/package.nix
@@ -1,24 +1,33 @@
-{ lib, stdenv
-, fetchFromGitHub
-, autoreconfHook
-, libX11
-, libGL
-, libGLU
-, libglut }:
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoreconfHook,
+  libX11,
+  libGL,
+  libGLU,
+  libglut,
+}:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "antiprism";
   version = "0.32";
 
   src = fetchFromGitHub {
     owner = "antiprism";
-    repo = pname;
-    rev = version;
-    sha256 = "sha256-0FkaIsZixYHP45H0gytnzlpRvNd8mMYjW22w15z3RH8=";
+    repo = "antiprism";
+    rev = "refs/tags/${finalAttrs.version}";
+    hash = "sha256-0FkaIsZixYHP45H0gytnzlpRvNd8mMYjW22w15z3RH8=";
   };
 
   nativeBuildInputs = [ autoreconfHook ];
-  buildInputs = [ libX11 libGLU libGL libglut ];
+
+  buildInputs = [
+    libX11
+    libGLU
+    libGL
+    libglut
+  ];
 
   meta = with lib; {
     homepage = "https://www.antiprism.com";
@@ -26,4 +35,4 @@ stdenv.mkDerivation rec {
     license = with licenses; [ mit ];
     maintainers = with maintainers; [ AndersonTorres ];
   };
-}
+})
