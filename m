From: "drew-dirac" <drew@diracinc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] cgal: 5.6.2 -> 6.0.1
Date: Tue, 11 Feb 2025 17:01:19 +0000
Message-ID: <381225.patch.76af0bea88c3@nixpkgs.nixlore.dev>
In-Reply-To: <381225@nixpkgs.nixlore.dev>
References: <381225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381225/commits/76af0bea88c3c0e1882dccac68e91f7cde9c0fa6
X-GitHub-Login: drew-dirac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

correct maintainer sort

correct formatting
---
 maintainers/maintainer-list.nix             | 6 ++++++
 pkgs/development/libraries/CGAL/default.nix | 9 ++++++---
 2 files changed, 12 insertions(+), 3 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 2dd7c3851413..72f5b2d42a39 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -6268,6 +6268,12 @@
     githubId = 81854406;
     name = "Chew Cheng Hong";
   };
+  drew-dirac = {
+    email = "drew@diracinc.com";
+    github = "drew-dirac";
+    githubId = 187309685;
+    name = "Drew Council";
+  };
   drewrisinger = {
     email = "drisinger+nixpkgs@gmail.com";
     github = "drewrisinger";
diff --git a/pkgs/development/libraries/CGAL/default.nix b/pkgs/development/libraries/CGAL/default.nix
index 2615fc73d02d..f87d29f4f5eb 100644
--- a/pkgs/development/libraries/CGAL/default.nix
+++ b/pkgs/development/libraries/CGAL/default.nix
@@ -10,11 +10,11 @@
 
 stdenv.mkDerivation rec {
   pname = "cgal";
-  version = "5.6.2";
+  version = "6.0.1";
 
   src = fetchurl {
     url = "https://github.com/CGAL/cgal/releases/download/v${version}/CGAL-${version}.tar.xz";
-    hash = "sha256-RY9g346PHy/a2TyPJOGqj0sJXMYaFPrIG5BoDXMGpC4=";
+    sha256 = "0zwvyp096p0vx01jks9yf74nx6zjh0vjbwr6sl6n6mn52zrzpk8a";
   };
 
   # note: optional component libCGAL_ImageIO would need zlib and opengl;
@@ -38,6 +38,9 @@ stdenv.mkDerivation rec {
       lgpl3Plus
     ];
     platforms = platforms.all;
-    maintainers = [ maintainers.raskin ];
+    maintainers = with lib.maintainers; [
+      raskin
+      drew-dirac
+    ];
   };
 }
