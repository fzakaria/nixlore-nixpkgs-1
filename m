From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/17] electricsheep: 3.0.2-2019-10-05 -> 3.0.2-unstable-2024-02-13
Date: Wed, 21 Aug 2024 20:48:55 +0000
Message-ID: <336401.patch.44a26807b521@nixpkgs.nixlore.dev>
In-Reply-To: <336401@nixpkgs.nixlore.dev>
References: <336401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336401/commits/44a26807b5212ad61d2df0831785a01c06cf9da2
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Includes fixes for FFmpeg ≥ 5.
---
 pkgs/misc/screensavers/electricsheep/default.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/misc/screensavers/electricsheep/default.nix b/pkgs/misc/screensavers/electricsheep/default.nix
index 7a6b47f8689f..a75c725c0dbc 100644
--- a/pkgs/misc/screensavers/electricsheep/default.nix
+++ b/pkgs/misc/screensavers/electricsheep/default.nix
@@ -3,7 +3,7 @@
 , fetchFromGitHub
 , autoreconfHook
 , wxGTK32
-, ffmpeg_4
+, ffmpeg_7
 , lua5_1
 , curl
 , libpng
@@ -19,22 +19,22 @@
 , glee
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "electricsheep";
-  version = "3.0.2-2019-10-05";
+  version = "3.0.2-unstable-2024-02-13";
 
   src = fetchFromGitHub {
     owner = "scottdraves";
-    repo = pname;
-    rev = "37ba0fd692d6581f8fe009ed11c9650cd8174123";
-    sha256 = "sha256-v/+2dxOY/p6wNAywcFHUAfsZEJw31Syu2MacN/KeyWg=";
+    repo = "electricsheep";
+    rev = "5fbbb684752be06ccbea41639968aa7f1cc678dd";
+    hash = "sha256-X3EZ1/VcLEU1GkZbskWSsqQWYTnsH3pbFDvDLpdLmcU=";
   };
 
   nativeBuildInputs = [ autoreconfHook pkg-config ];
 
   buildInputs = [
     wxGTK32
-    ffmpeg_4
+    ffmpeg_7
     lua5_1
     curl
     libpng
