From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gpsd: 3.25 -> 3.26.1
Date: Wed, 25 Jun 2025 20:45:01 +0000
Message-ID: <420033.patch.46b273c0984d@nixpkgs.nixlore.dev>
In-Reply-To: <420033@nixpkgs.nixlore.dev>
References: <420033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420033/commits/46b273c0984dc046e726cb868315dcefbcb88c39
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes:
- https://lists.gnu.org/archive/html/gpsd-announce/2025-05/msg00000.html
- https://lists.gnu.org/archive/html/gpsd-announce/2025-05/msg00004.html
---
 pkgs/by-name/gp/gpsd/package.nix | 11 ++---------
 1 file changed, 2 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/gp/gpsd/package.nix b/pkgs/by-name/gp/gpsd/package.nix
index 6b82e3784245..871e82736f7d 100644
--- a/pkgs/by-name/gp/gpsd/package.nix
+++ b/pkgs/by-name/gp/gpsd/package.nix
@@ -2,7 +2,6 @@
   stdenv,
   lib,
   fetchurl,
-  fetchpatch,
 
   # nativeBuildInputs
   scons,
@@ -36,11 +35,11 @@
 
 stdenv.mkDerivation rec {
   pname = "gpsd";
-  version = "3.25";
+  version = "3.26.1";
 
   src = fetchurl {
     url = "mirror://savannah/${pname}/${pname}-${version}.tar.gz";
-    sha256 = "sha256-s2i2owXj96Y4LSOgy/wdeJIwYLa39Uz3mHpzx7Spr8I=";
+    sha256 = "sha256-3H5GWWjBVA5hvFfHWG1qV6AEchKgFO/a00j5B7wuCZA=";
   };
 
   # TODO: render & install HTML documentation using asciidoctor
@@ -85,12 +84,6 @@ stdenv.mkDerivation rec {
   patches = [
     ./sconstruct-env-fixes.patch
     ./sconstrict-rundir-fixes.patch
-
-    # fix build with Python 3.12
-    (fetchpatch {
-      url = "https://gitlab.com/gpsd/gpsd/-/commit/9157b1282d392b2cc220bafa44b656d6dac311df.patch";
-      hash = "sha256-kFMn4HgidQvHwHfcSNH/0g6i1mgvEnZfvAUDPU4gljg=";
-    })
   ];
 
   preBuild = ''
