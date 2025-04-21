From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] mprime: use fetchzip instead of fetchurl
Date: Mon, 21 Apr 2025 20:31:39 +0000
Message-ID: <400625.patch.80422f9bee40@nixpkgs.nixlore.dev>
In-Reply-To: <400625@nixpkgs.nixlore.dev>
References: <400625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400625/commits/80422f9bee403c6c2072a97c36898e82f1c83645
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mprime/package.nix | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/mp/mprime/package.nix b/pkgs/by-name/mp/mprime/package.nix
index 4dc51ba2a9ea..334466059a05 100644
--- a/pkgs/by-name/mp/mprime/package.nix
+++ b/pkgs/by-name/mp/mprime/package.nix
@@ -1,8 +1,7 @@
 {
   stdenv,
   lib,
-  fetchurl,
-  unzip,
+  fetchzip,
   boost,
   curl,
   hwloc,
@@ -33,9 +32,10 @@ stdenv.mkDerivation {
   pname = "mprime";
   version = "30.19b21";
 
-  src = fetchurl {
+  src = fetchzip {
     url = "https://www.mersenne.org/download/software/v30/30.19/p95v3019b21.source.zip";
-    hash = "sha256-vchDpUem+R3GcASj77zZmFivfbB17Nd7cYiyPlrCzio=";
+    hash = "sha256-ThZ1A29ZP8RyXGBBdO12+OIBppN0pzNBkXgo/J/z6XQ=";
+    stripRoot = false;
   };
 
   postPatch = ''
@@ -46,10 +46,6 @@ stdenv.mkDerivation {
       --replace-fail '-Wl,-Bdynamic' ""
   '';
 
-  sourceRoot = ".";
-
-  nativeBuildInputs = [ unzip ];
-
   buildInputs = [
     boost
     curl
