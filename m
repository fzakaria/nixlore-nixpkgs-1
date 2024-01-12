From: "midchildan" <git@midchildan.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] speechd: extend target platform to unix
Date: Fri, 12 Jan 2024 19:07:27 +0000
Message-ID: <280559.patch.76c0cb339e25@nixpkgs.nixlore.dev>
In-Reply-To: <280559@nixpkgs.nixlore.dev>
References: <280559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280559/commits/76c0cb339e2509ed0eafc4f0e52219822aa5e37f
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/libraries/speechd/default.nix | 23 +++++++++++++++++--
 1 file changed, 21 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/speechd/default.nix b/pkgs/development/libraries/speechd/default.nix
index 9b44c8e46d0c..34bd4b42db2b 100644
--- a/pkgs/development/libraries/speechd/default.nix
+++ b/pkgs/development/libraries/speechd/default.nix
@@ -3,6 +3,8 @@
 , substituteAll
 , pkg-config
 , fetchurl
+, fetchpatch
+, darwin
 , python3Packages
 , gettext
 , itstool
@@ -39,6 +41,20 @@ in stdenv.mkDerivation rec {
       src = ./fix-paths.patch;
       utillinux = util-linux;
     })
+
+    # Fix Darwin build
+    (fetchpatch {
+      url = "https://patch-diff.githubusercontent.com/raw/brailcom/speechd/pull/852.patch";
+      hash = "sha256-/+CTq96M4Qo35GRZUIoWmjjy0O/EiEhpp03YnhwDuO8=";
+    })
+    (fetchpatch {
+      url = "https://patch-diff.githubusercontent.com/raw/brailcom/speechd/pull/853.patch";
+      hash = "sha256-fWWE+j8ytgsH1/+0lQ9xoj2/eU9ak7/srHvSxdvZi1A=";
+    })
+    (fetchpatch {
+      url = "https://patch-diff.githubusercontent.com/raw/brailcom/speechd/pull/861.patch";
+      hash = "sha256-QzKw9+N0Na8rPoI0lqzLVI1/6tGO7SqNMIK4LvhWrjM=";
+    })
   ] ++ lib.optionals (withEspeak && espeak.mbrolaSupport) [
     # Replace FHS paths.
     (substituteAll {
@@ -63,8 +79,9 @@ in stdenv.mkDerivation rec {
     libsndfile
     libao
     libpulseaudio
-    alsa-lib
     python
+  ] ++ lib.optionals withAlsa [
+    alsa-lib
   ] ++ lib.optionals withEspeak [
     espeak
     sonic
@@ -73,6 +90,8 @@ in stdenv.mkDerivation rec {
     flite
   ] ++ lib.optionals withPico [
     svox
+  ] ++ lib.optionals stdenv.isDarwin [
+    darwin.apple_sdk.frameworks.AudioUnit
   ];
 
   pythonPath = [
@@ -115,6 +134,6 @@ in stdenv.mkDerivation rec {
       berce
       jtojnar
     ];
-    platforms = platforms.linux;
+    platforms = platforms.unix;
   };
 }
