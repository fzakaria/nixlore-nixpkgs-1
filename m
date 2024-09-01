From: "Karl Hallsby" <karl@hallsby.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] octavePackages.image-acquisition: propagate libv4l to runtime
Date: Sun, 01 Sep 2024 16:39:18 +0000
Message-ID: <338851.patch.6b8ae8a33c13@nixpkgs.nixlore.dev>
In-Reply-To: <338851@nixpkgs.nixlore.dev>
References: <338851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338851/commits/6b8ae8a33c1338f8f9693b6fcb29578b27172af6
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libv4l is needed when running Octave with this package. Propagate the
library input so the final Octave environment also contains libv4l.
---
 .../octave-modules/image-acquisition/default.nix           | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/octave-modules/image-acquisition/default.nix b/pkgs/development/octave-modules/image-acquisition/default.nix
index b7591b17f7fe..69f7c1a60a54 100644
--- a/pkgs/development/octave-modules/image-acquisition/default.nix
+++ b/pkgs/development/octave-modules/image-acquisition/default.nix
@@ -15,10 +15,13 @@ buildOctavePackage rec {
   };
 
   buildInputs = [
-    libv4l
     fltk
   ];
 
+  propagatedBuildInputs = [
+    libv4l
+  ];
+
   meta = with lib; {
     homepage = "https://octave.sourceforge.io/image-acquisition/index.html";
     license = licenses.gpl3Plus;
@@ -28,7 +31,5 @@ buildOctavePackage rec {
       The Octave-forge Image Aquisition package provides functions to
       capture images from connected devices. Currently only v4l2 is supported.
     '';
-    # Got broke with octave 8.x update, and wasn't updated since 2015
-    broken = true;
   };
 }
