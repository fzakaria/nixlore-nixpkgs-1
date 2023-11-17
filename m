From: "annalee" <150648636+a-n-n-a-l-e-e@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python311Packages.scs: add BLAS & LAPACK env vars; fix build
Date: Fri, 17 Nov 2023 21:13:34 +0000
Message-ID: <268178.patch.f6cab26a11dd@nixpkgs.nixlore.dev>
In-Reply-To: <268178@nixpkgs.nixlore.dev>
References: <268178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268178/commits/f6cab26a11dd6fe621ce2e399e3211754c39d5e7
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

after numpy updated to 1.26.1 distutils no longer provides the lib
locations so use env vars for non-darwin. On darwin Accelerate library
is prioritized over BLAS so add Accelerate to buildInputs.
---
 pkgs/development/python-modules/scs/default.nix | 14 ++++++++++++--
 pkgs/top-level/python-packages.nix              |  4 +++-
 2 files changed, 15 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/scs/default.nix b/pkgs/development/python-modules/scs/default.nix
index 0a242e231373..fdad7daec2d0 100644
--- a/pkgs/development/python-modules/scs/default.nix
+++ b/pkgs/development/python-modules/scs/default.nix
@@ -2,6 +2,7 @@
 , stdenv
 , buildPythonPackage
 , fetchFromGitHub
+, Accelerate
 , blas
 , lapack
 , numpy
@@ -22,9 +23,18 @@ buildPythonPackage rec {
     fetchSubmodules = true;
   };
 
-  buildInputs = [
-    lapack
+  env = lib.optionalAttrs (!stdenv.isDarwin) {
+    # provide lib locations in env vars as numpy distutils 1.26.1 and later
+    # does not
+    BLAS   = lib.getLib blas;
+    LAPACK = lib.getLib lapack;
+  };
+
+  buildInputs = if stdenv.isDarwin then [
+    Accelerate
+  ] else [
     blas
+    lapack
   ];
 
   propagatedBuildInputs = [
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 13bd7d07d53a..4b29edee0ec6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12683,7 +12683,9 @@ self: super: with self; {
 
   scikit-survival = callPackage ../development/python-modules/scikit-survival { };
 
-  scs = callPackage ../development/python-modules/scs { };
+  scs = callPackage ../development/python-modules/scs {
+    inherit (pkgs.darwin.apple_sdk.frameworks) Accelerate;
+  };
 
   sdds = callPackage ../development/python-modules/sdds { };
 
