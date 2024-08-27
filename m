From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/15] cvc4: apply nixfmt
Date: Tue, 27 Aug 2024 01:12:21 +0000
Message-ID: <337609.patch.4bdc3bb0270a@nixpkgs.nixlore.dev>
In-Reply-To: <337609@nixpkgs.nixlore.dev>
References: <337609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337609/commits/4bdc3bb0270a47b5eab3d216080b61f1621dac23
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/logic/cvc4/default.nix            | 59 ++++++++++++++-----
 1 file changed, 44 insertions(+), 15 deletions(-)

diff --git a/pkgs/applications/science/logic/cvc4/default.nix b/pkgs/applications/science/logic/cvc4/default.nix
index ef7752a12977..c3c7f14e922e 100644
--- a/pkgs/applications/science/logic/cvc4/default.nix
+++ b/pkgs/applications/science/logic/cvc4/default.nix
@@ -1,5 +1,19 @@
-{ lib, stdenv, fetchFromGitHub, cmake, cln, gmp, git, swig4, pkg-config
-, readline, libantlr3c, boost, jdk, python3, antlr3_4
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  cln,
+  gmp,
+  git,
+  swig4,
+  pkg-config,
+  readline,
+  libantlr3c,
+  boost,
+  jdk,
+  python3,
+  antlr3_4,
 }:
 
 stdenv.mkDerivation rec {
@@ -7,15 +21,28 @@ stdenv.mkDerivation rec {
   version = "1.8";
 
   src = fetchFromGitHub {
-    owner  = "cvc4";
-    repo   = "cvc4";
-    rev    = version;
+    owner = "cvc4";
+    repo = "cvc4";
+    rev = version;
     sha256 = "1rhs4pvzaa1wk00czrczp58b2cxfghpsnq534m0l3snnya2958jp";
   };
 
-  nativeBuildInputs = [ pkg-config cmake ];
-  buildInputs = [ gmp git python3.pkgs.toml readline swig4 libantlr3c antlr3_4 boost jdk python3 ]
-    ++ lib.optionals (!stdenv.isDarwin) [ cln ];
+  nativeBuildInputs = [
+    pkg-config
+    cmake
+  ];
+  buildInputs = [
+    gmp
+    git
+    python3.pkgs.toml
+    readline
+    swig4
+    libantlr3c
+    antlr3_4
+    boost
+    jdk
+    python3
+  ] ++ lib.optionals (!stdenv.isDarwin) [ cln ];
   configureFlags = [
     "--enable-language-bindings=c,c++,java"
     "--enable-gpl"
@@ -28,9 +55,7 @@ stdenv.mkDerivation rec {
     patch -p1 -i ${./minisat-fenv.patch} -d src/prop/bvminisat
   '';
 
-  patches = [
-    ./cvc4-bash-patsub-replacement.patch
-  ];
+  patches = [ ./cvc4-bash-patsub-replacement.patch ];
 
   preConfigure = ''
     patchShebangs ./src/
@@ -41,9 +66,13 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     description = "High-performance theorem prover and SMT solver";
     mainProgram = "cvc4";
-    homepage    = "http://cvc4.cs.stanford.edu/web/";
-    license     = licenses.gpl3;
-    platforms   = platforms.unix;
-    maintainers = with maintainers; [ vbgl thoughtpolice gebner ];
+    homepage = "http://cvc4.cs.stanford.edu/web/";
+    license = licenses.gpl3;
+    platforms = platforms.unix;
+    maintainers = with maintainers; [
+      vbgl
+      thoughtpolice
+      gebner
+    ];
   };
 }
