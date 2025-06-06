From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gerbil-unstable: unstable-2023-12-06 -> unstable-2025-05-13
Date: Fri, 06 Jun 2025 20:18:23 +0000
Message-ID: <414581.patch.683935323935@nixpkgs.nixlore.dev>
In-Reply-To: <414581@nixpkgs.nixlore.dev>
References: <414581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414581/commits/683935323935271b39fa26c3c59f894a62d1031b
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/gerbil/build.nix    |  8 ++++++--
 pkgs/development/compilers/gerbil/unstable.nix | 12 ++++++------
 2 files changed, 12 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/compilers/gerbil/build.nix b/pkgs/development/compilers/gerbil/build.nix
index da91532cc12f..2dfb75ace226 100644
--- a/pkgs/development/compilers/gerbil/build.nix
+++ b/pkgs/development/compilers/gerbil/build.nix
@@ -48,6 +48,8 @@ stdenv.mkDerivation rec {
     gambit_stamp_ymd=${gambit-stampYmd}
     gambit_stamp_hms=${gambit-stampHms}
     EOF
+  ''
+  + lib.optionalString (!(lib.hasPrefix "unstable" version)) ''
     for f in src/bootstrap/gerbil/compiler/driver__0.scm \
              src/build/build-libgerbil.ss \
              src/gerbil/compiler/driver.ss ; do
@@ -106,11 +108,13 @@ stdenv.mkDerivation rec {
 
     # Build, replacing make by build.sh
     ( cd src && sh build.sh )
-
+  ''
+  + lib.optionalString (!(lib.hasPrefix "unstable" version)) ''
     f=build/lib/libgerbil.so.ldd ; [ -f $f ] && :
     substituteInPlace "$f" --replace '(' \
       '(${lib.strings.concatStrings (map (x: "\"${x}\" ") extraLdOptions)}'
-
+  ''
+  + ''
     runHook postBuild
   '';
 
diff --git a/pkgs/development/compilers/gerbil/unstable.nix b/pkgs/development/compilers/gerbil/unstable.nix
index 871bbcb72242..02dda41c2842 100644
--- a/pkgs/development/compilers/gerbil/unstable.nix
+++ b/pkgs/development/compilers/gerbil/unstable.nix
@@ -5,19 +5,19 @@
 }:
 
 callPackage ./build.nix rec {
-  version = "unstable-2023-12-06";
+  version = "unstable-2025-05-13";
   git-version = "0.18.1";
   src = fetchFromGitHub {
     owner = "mighty-gerbils";
     repo = "gerbil";
-    rev = "23c30a6062cd7e63f9d85300ce01585bb9035d2d";
-    sha256 = "15fh0zqkmnjhan1mgymq5fgbjsh5z9d2v6zjddplqib5zd2s3z6k";
+    rev = "e55e0806a77f7364c649dbd99ada5972b6f90689";
+    hash = "sha256-Omy+JyJx/Rke1G2d+wYcQpQWvYAnPAbNYYuLC+NXcw4=";
     fetchSubmodules = true;
   };
   inherit gambit-support;
   gambit-params = gambit-support.unstable-params;
   # These are available in pkgs.gambit-unstable.passthru.git-version, etc.
-  gambit-git-version = "4.9.5-78-g8b18ab69";
-  gambit-stampYmd = "20231029";
-  gambit-stampHms = "163035";
+  gambit-git-version = "4.9.6-17-gdc315982";
+  gambit-stampYmd = "20250510";
+  gambit-stampHms = "115400";
 }
