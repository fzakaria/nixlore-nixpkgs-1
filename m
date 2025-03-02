From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] symmetrica: 3.0.1 -> 3.1.0
Date: Sun, 02 Mar 2025 14:27:43 +0000
Message-ID: <386389.patch.30fd93ff6508@nixpkgs.nixlore.dev>
In-Reply-To: <386389@nixpkgs.nixlore.dev>
References: <386389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386389/commits/30fd93ff65081fd37b3dd1d5fbb56ba3f13cd0a9
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/symmetrica/package.nix | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/sy/symmetrica/package.nix b/pkgs/by-name/sy/symmetrica/package.nix
index e578ccc91e8c..188a794022aa 100644
--- a/pkgs/by-name/sy/symmetrica/package.nix
+++ b/pkgs/by-name/sy/symmetrica/package.nix
@@ -3,10 +3,12 @@
   lib,
   fetchFromGitLab,
   autoreconfHook,
+  pkg-config,
 }:
+
 stdenv.mkDerivation rec {
   pname = "symmetrica";
-  version = "3.0.1";
+  version = "3.1.0";
 
   # Fork of the original symmetrica, which can be found here
   # http://www.algorithm.uni-bayreuth.de/en/research/SYMMETRICA/index.html
@@ -16,12 +18,13 @@ stdenv.mkDerivation rec {
   src = fetchFromGitLab {
     owner = "sagemath";
     repo = "symmetrica";
-    rev = version;
-    sha256 = "0wfmrzw82f5i91d7rf24mcdqcj2fmgrgy02pw4pliz7ncwaq14w3";
+    tag = version;
+    hash = "sha256-unaNQfmDcQFUKApka7eEkjceurMnX0FICQXGDbOAOXo=";
   };
 
   nativeBuildInputs = [
     autoreconfHook
+    pkg-config
   ];
 
   # clang warning: passing arguments to '...' without a prototype is deprecated
@@ -30,11 +33,11 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
-  meta = with lib; {
+  meta = {
     description = "Collection of routines for representation theory and combinatorics";
-    license = licenses.isc;
-    maintainers = teams.sage.members;
-    platforms = platforms.unix;
+    license = lib.licenses.isc;
+    maintainers = lib.teams.sage.members;
+    platforms = lib.platforms.unix;
     homepage = "https://gitlab.com/sagemath/symmetrica";
   };
 }
