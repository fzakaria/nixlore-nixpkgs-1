From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] argyllcms: do not use vendored zlib
Date: Fri, 04 Apr 2025 23:56:55 +0000
Message-ID: <396152.patch.969cad022b05@nixpkgs.nixlore.dev>
In-Reply-To: <396152@nixpkgs.nixlore.dev>
References: <396152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396152/commits/969cad022b0559aaac68ca683b72dc4ea31551a0
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just like we do not use several other vendored libs. Further, vendored
zlib is somewhat old, and will fail on Darwin.
---
 pkgs/by-name/ar/argyllcms/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ar/argyllcms/package.nix b/pkgs/by-name/ar/argyllcms/package.nix
index 2b04d47a936b..86b7a26ea8c7 100644
--- a/pkgs/by-name/ar/argyllcms/package.nix
+++ b/pkgs/by-name/ar/argyllcms/package.nix
@@ -22,6 +22,7 @@
   replaceVars,
   udevCheckHook,
   writeScript,
+  zlib,
 }:
 
 stdenv.mkDerivation rec {
@@ -120,14 +121,14 @@ stdenv.mkDerivation rec {
         LINKFLAGS +=
           ${lib.concatStringsSep " " (map (x: "-L${x}/lib") buildInputs)}
           -lrt -lX11 -lXext -lXxf86vm -lXinerama -lXrandr -lXau -lXdmcp -lXss
-          -ljpeg -ltiff -lpng -lssl ;
+          -ljpeg -ltiff -lpng -lssl -lz ;
       '';
     in
     ''
       cp ${jamTop} Jamtop
       substituteInPlace Makefile --replace "-j 3" "-j $NIX_BUILD_CORES"
       # Remove tiff, jpg and png to be sure the nixpkgs-provided ones are used
-      rm -rf tiff jpg png
+      rm -rf tiff jpg png zlib
 
       export AR="$AR rusc"
     '';
@@ -146,6 +147,7 @@ stdenv.mkDerivation rec {
     libxdmcp
     libxau
     openssl
+    zlib
   ];
 
   buildFlags = [ "all" ];
