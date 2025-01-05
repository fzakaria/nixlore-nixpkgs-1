From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 069/100] prusa-slicer: 2.8.1 -> 2.9.0
Date: Sun, 05 Jan 2025 14:48:23 +0000
Message-ID: <371146.patch.053950dcb713@nixpkgs.nixlore.dev>
In-Reply-To: <371146@nixpkgs.nixlore.dev>
References: <371146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371146/commits/053950dcb713f01b3edf6d85d98cb645b21ae7c2
X-GitHub-Login: yechielw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At the same time fix the paths in a manual patch, and fix the version of
Boost to meet the build requirements.
---
 pkgs/applications/misc/prusa-slicer/default.nix | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/misc/prusa-slicer/default.nix b/pkgs/applications/misc/prusa-slicer/default.nix
index 73464d609076..61e924b5cc92 100644
--- a/pkgs/applications/misc/prusa-slicer/default.nix
+++ b/pkgs/applications/misc/prusa-slicer/default.nix
@@ -7,6 +7,7 @@
 , pkg-config
 , wrapGAppsHook3
 , boost
+, boost183
 , cereal
 , cgal
 , curl
@@ -69,23 +70,31 @@ let
 
   patches = [
   ];
+
+  # Build requires at least Boost v1.83.  If the mainline package satisfies
+  # that, just use the mainline package, otherwise use an explicitly versioned
+  # package.
+  boost183OrBetter =
+    if lib.versionAtLeast boost.version "1.83"
+    then boost
+    else boost183;
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "prusa-slicer";
-  version = "2.8.1";
+  version = "2.9.0";
   inherit patches;
 
   src = fetchFromGitHub {
     owner = "prusa3d";
     repo = "PrusaSlicer";
-    hash = "sha256-nMLZvvZLIOChCLn8A9sOph1lqWsHb00eTG8z98/l0C8=";
+    hash = "sha256-6BrmTNIiu6oI/CbKPKoFQIh1aHEVfJPIkxomQou0xKk=";
     rev = "version_${finalAttrs.version}";
   };
 
   # required for GCC 14
   # (not applicable to super-slicer fork)
   postPatch = lib.optionalString (finalAttrs.pname == "prusa-slicer") ''
-    substituteInPlace src/libslic3r/Arrange/Core/DataStoreTraits.hpp \
+    substituteInPlace src/slic3r-arrange/include/arrange/DataStoreTraits.hpp \
       --replace-fail \
       "WritableDataStoreTraits<ArrItem>::template set" \
       "WritableDataStoreTraits<ArrItem>::set"
@@ -100,7 +109,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     binutils
-    boost
+    boost183OrBetter
     cereal
     cgal
     curl
