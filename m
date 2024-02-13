From: "Bouke van der Bijl" <i@bou.ke>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] openmvs: 2.2.0 -> 2.3.0
Date: Tue, 13 Feb 2024 09:55:09 +0000
Message-ID: <288492.patch.1af5f148d484@nixpkgs.nixlore.dev>
In-Reply-To: <288492@nixpkgs.nixlore.dev>
References: <288492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288492/commits/1af5f148d484d1e06e796229fe152c95dbb41cb5
X-GitHub-Login: bouk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Add updateScript
---
 pkgs/applications/science/misc/openmvs/default.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/science/misc/openmvs/default.nix b/pkgs/applications/science/misc/openmvs/default.nix
index 35f46f7a4552..40401769e19c 100644
--- a/pkgs/applications/science/misc/openmvs/default.nix
+++ b/pkgs/applications/science/misc/openmvs/default.nix
@@ -6,15 +6,18 @@
 , cmake
 , eigen
 , fetchFromGitHub
+, glew
 , glfw
 , gmp
 , libjpeg
 , libpng
 , libtiff
 , mpfr
+, nix-update-script
 , opencv
 , openmp
 , pkg-config
+, python3
 , stdenv
 , vcg
 , zstd
@@ -26,14 +29,14 @@ let
   });
 in
 stdenv.mkDerivation rec {
-  version = "2.2.0";
+  version = "2.3.0";
   pname = "openmvs";
 
   src = fetchFromGitHub {
     owner = "cdcseacave";
     repo = "openmvs";
     rev = "v${version}";
-    sha256 = "sha256-j/tGkR73skZiU+bP4j6aZ5CxkbIcHtqKcaUTgNvj0C8=";
+    hash = "sha256-+0rz1O7pf9dUyfK0ESW4DFzrpBgDKZxQ/mmHoh8mh+0=";
     fetchSubmodules = true;
   };
 
@@ -46,6 +49,7 @@ stdenv.mkDerivation rec {
     ceres-solver
     cgal
     eigen
+    glew
     glfw
     gmp
     libjpeg
@@ -54,6 +58,7 @@ stdenv.mkDerivation rec {
     mpfr
     opencv
     openmp
+    python3
     vcg
   ];
 
@@ -72,6 +77,8 @@ stdenv.mkDerivation rec {
     runHook postCheck
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Open Multi-View Stereo reconstruction library";
     homepage = "https://github.com/cdcseacave/openMVS";
