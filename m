From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/17] petsc: add fortranSupport option
Date: Sun, 23 Mar 2025 13:59:48 +0000
Message-ID: <392392.patch.62208f0a1b16@nixpkgs.nixlore.dev>
In-Reply-To: <392392@nixpkgs.nixlore.dev>
References: <392392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392392/commits/62208f0a1b16be2ee2fb388fb3e347a1fb8bd1aa
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/petsc/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pe/petsc/package.nix b/pkgs/by-name/pe/petsc/package.nix
index 4877768a1c07..0a2653f2dc5c 100644
--- a/pkgs/by-name/pe/petsc/package.nix
+++ b/pkgs/by-name/pe/petsc/package.nix
@@ -16,6 +16,7 @@
   petsc-scalar-type ? "real",
   petsc-precision ? "double",
   mpiSupport ? true,
+  fortranSupport ? true,
   pythonSupport ? false, # petsc python binding
   withExamples ? false,
   withFullDeps ? false, # full External libraries support
@@ -130,6 +131,7 @@ stdenv.mkDerivation (finalAttrs: {
       "CXXOPTFLAGS=-O3"
       "CXXFLAGS=-O3"
     ]
+    ++ lib.optional (!fortranSupport) "--with-fortran-bindings=0"
     ++ lib.optional pythonSupport "--with-petsc4py=1"
     ++ lib.optional withMetis "--with-metis=1"
     ++ lib.optional withParmetis "--with-parmetis=1"
@@ -179,7 +181,11 @@ stdenv.mkDerivation (finalAttrs: {
   pythonImportsCheck = [ "petsc4py" ];
 
   passthru = {
-    inherit mpiSupport pythonSupport;
+    inherit
+      mpiSupport
+      pythonSupport
+      fortranSupport
+      ;
     tests = lib.optionalAttrs stdenv.hostPlatform.isLinux {
       fullDeps = petsc.override {
         withFullDeps = true;
