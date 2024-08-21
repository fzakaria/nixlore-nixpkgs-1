From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/17] octavePackages.video: 2.0.2 -> 2.1.1
Date: Wed, 21 Aug 2024 20:48:53 +0000
Message-ID: <336401.patch.b2b7066b25b7@nixpkgs.nixlore.dev>
In-Reply-To: <336401@nixpkgs.nixlore.dev>
References: <336401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336401/commits/b2b7066b25b7765815bc118bb2a29079872c8142
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Includes fixes for FFmpeg 7.
---
 .../octave-modules/video/default.nix           | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/octave-modules/video/default.nix b/pkgs/development/octave-modules/video/default.nix
index bc0c0749b9f2..c95d78590cc0 100644
--- a/pkgs/development/octave-modules/video/default.nix
+++ b/pkgs/development/octave-modules/video/default.nix
@@ -1,18 +1,20 @@
 { buildOctavePackage
 , stdenv
 , lib
-, fetchurl
+, fetchFromGitHub
 , pkg-config
-, ffmpeg_4
+, ffmpeg_7
 }:
 
 buildOctavePackage rec {
   pname = "video";
-  version = "2.0.2";
+  version = "2.1.1";
 
-  src = fetchurl {
-    url = "mirror://sourceforge/octave/${pname}-${version}.tar.gz";
-    sha256 = "sha256-bZNaRnmJl5UF0bQMNoEWvoIXJaB0E6/V9eChE725OHY=";
+  src = fetchFromGitHub {
+    owner = "Andy1978";
+    repo = "octave-video";
+    rev = version;
+    hash = "sha256-JFySAu/3lCnfuFMNGYPzX2MqhsRi1+IyJQBcKB9vCo0=";
   };
 
   nativeBuildInputs = [
@@ -20,7 +22,7 @@ buildOctavePackage rec {
   ];
 
   propagatedBuildInputs = [
-    ffmpeg_4
+    ffmpeg_7
   ];
 
   meta = with lib; {
@@ -28,7 +30,5 @@ buildOctavePackage rec {
     license = with licenses; [ gpl3Plus bsd3 ];
     maintainers = with maintainers; [ KarlJoad ];
     description = "Wrapper for OpenCV's CvCapture_FFMPEG and CvVideoWriter_FFMPEG";
-    # error: declaration of 'panic' has a different language linkage
-    broken = stdenv.isDarwin;
   };
 }
