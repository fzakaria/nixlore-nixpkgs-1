From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/72] libxcrypt: fix build on freebsd/llvm17
Date: Sun, 17 Mar 2024 07:48:22 +0000
Message-ID: <296581.patch.e4a8691c077c@nixpkgs.nixlore.dev>
In-Reply-To: <296581@nixpkgs.nixlore.dev>
References: <296581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296581/commits/e4a8691c077cec6a9f8a42f67f203b461607fb6c
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/libxcrypt/default.nix           | 20 ++++++++++++++++++-
 1 file changed, 19 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libxcrypt/default.nix b/pkgs/development/libraries/libxcrypt/default.nix
index 067141883977..4a59a9c85ab1 100644
--- a/pkgs/development/libraries/libxcrypt/default.nix
+++ b/pkgs/development/libraries/libxcrypt/default.nix
@@ -1,11 +1,15 @@
-{ lib, stdenv, fetchurl, perl
+{ lib, stdenv, fetchurl, fetchpatch, perl
 # Update the enabled crypt scheme ids in passthru when the enabled hashes change
 , enableHashes ? "strong"
 , nixosTests
 , runCommand
 , python3
+, autoreconfHook
 }:
 
+let
+  fbLLVM17 = stdenv.hostPlatform.isFreeBSD && stdenv.cc.isClang && lib.versionAtLeast stdenv.cc.version "17";
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "libxcrypt";
   version = "4.4.36";
@@ -15,6 +19,18 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-5eH0yu4KAd4q7ibjE4gH1tPKK45nKHlm0f79ZeH9iUM=";
   };
 
+  patches = lib.optionals fbLLVM17 [
+    # https://github.com/besser82/libxcrypt/issues/181
+    # https://github.com/freebsd/freebsd-ports/commit/e787af0475b21b961316a7fb5c61f75e8a1e031b
+    # mentions freebsd15 but the actual culprit is LLVM 17
+    (fetchpatch {
+      url = "https://raw.githubusercontent.com/freebsd/freebsd-ports/e787af0475b21b961316a7fb5c61f75e8a1e031b/security/libxcrypt/files/patch-Makefile.am";
+      hash = "sha256-zTqThz7wjwEiLTH49kHabTKjIrdpQeJvkw3szfugGzI=";
+      extraPrefix = "";
+      postFetch = ''sed -E -i -e 's/\.orig//g' $out'';
+    })
+  ];
+
   outputs = [
     "out"
     "man"
@@ -33,6 +49,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     perl
+  ] ++ lib.optionals fbLLVM17 [
+    autoreconfHook
   ];
 
   enableParallelBuilding = true;
