From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libngspice: 42 -> 43
Date: Sun, 14 Jul 2024 01:03:42 +0000
Message-ID: <326968.patch.b473e96d0395@nixpkgs.nixlore.dev>
In-Reply-To: <326968@nixpkgs.nixlore.dev>
References: <326968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326968/commits/b473e96d0395d78adbdee89c1d9490fd3ac11207
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libngspice/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/libngspice/default.nix b/pkgs/development/libraries/libngspice/default.nix
index eb6a057dcae3..3578441dd61a 100644
--- a/pkgs/development/libraries/libngspice/default.nix
+++ b/pkgs/development/libraries/libngspice/default.nix
@@ -7,15 +7,17 @@
 , withNgshared ? true
 , libXaw
 , libXext
+, llvmPackages
+, readline
 }:
 
 stdenv.mkDerivation rec {
   pname = "${lib.optionalString withNgshared "lib"}ngspice";
-  version = "42";
+  version = "43";
 
   src = fetchurl {
     url = "mirror://sourceforge/ngspice/ngspice-${version}.tar.gz";
-    hash = "sha256-c3/jhGqyMzolDfrfHtbr4YYK8dil/154A8dyzEJW5Qo=";
+    hash = "sha256-FN1qbwhTHyBRwTrmN5CkVwi9Q/PneIamqEiYwpexNpk=";
   };
 
   nativeBuildInputs = [
@@ -25,9 +27,12 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     fftw
+    readline
   ] ++ lib.optionals (!withNgshared) [
     libXaw
     libXext
+  ] ++ lib.optionals stdenv.isDarwin [
+    llvmPackages.openmp
   ];
 
   configureFlags = lib.optionals withNgshared [
