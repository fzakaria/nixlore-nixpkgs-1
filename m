From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libogg: allow dependents to find it with cmake
Date: Fri, 30 Aug 2024 06:51:31 +0000
Message-ID: <338338.patch.67ccaf88cc4c@nixpkgs.nixlore.dev>
In-Reply-To: <338338@nixpkgs.nixlore.dev>
References: <338338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338338/commits/67ccaf88cc4cbe991a9d7ccb29cc96cd313a896f
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libogg/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/libraries/libogg/default.nix b/pkgs/development/libraries/libogg/default.nix
index 805152b94891..ae104d5f8df3 100644
--- a/pkgs/development/libraries/libogg/default.nix
+++ b/pkgs/development/libraries/libogg/default.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  cmake,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -19,6 +20,14 @@ stdenv.mkDerivation (finalAttrs: {
     "doc"
   ];
 
+  nativeBuildInputs = [
+    # Can also be built with the `./configure` script available in the release,
+    # however using cmake makes sure the resulting tree would include
+    # `OggConfig.cmake` and other cmake files useful when packages try to look it
+    # up with cmake.
+    cmake
+  ];
+
   meta = {
     description = "Media container library to manipulate Ogg files";
     longDescription = ''
