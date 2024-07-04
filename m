From: "midchildan" <git@midchildan.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] speechd: extend target platform to unix
Date: Thu, 04 Jul 2024 20:37:44 +0000
Message-ID: <324666.patch.726828932a19@nixpkgs.nixlore.dev>
In-Reply-To: <324666@nixpkgs.nixlore.dev>
References: <324666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324666/commits/726828932a19926609c92fc4c16cb19c0db2e2f1
X-GitHub-Login: eliandoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/libraries/speechd/default.nix | 23 +++++++++++++++++--
 1 file changed, 21 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/speechd/default.nix b/pkgs/development/libraries/speechd/default.nix
index b0472e1b004a..5b6d99f8608e 100644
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
@@ -40,6 +42,20 @@ in stdenv.mkDerivation rec {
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
@@ -64,8 +80,9 @@ in stdenv.mkDerivation rec {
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
@@ -74,6 +91,8 @@ in stdenv.mkDerivation rec {
     flite
   ] ++ lib.optionals withPico [
     svox
+  ] ++ lib.optionals stdenv.isDarwin [
+    darwin.apple_sdk.frameworks.AudioUnit
   ];
 
   pythonPath = [
@@ -118,7 +137,7 @@ in stdenv.mkDerivation rec {
       berce
       jtojnar
     ];
-    platforms = platforms.linux;
+    platforms = platforms.unix;
     mainProgram = "speech-dispatcher";
   };
 }
