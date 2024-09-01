From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.numba: only use numpy_2 in passthru.tests
Date: Sun, 01 Sep 2024 19:46:35 +0000
Message-ID: <338884.patch.2e5128416777@nixpkgs.nixlore.dev>
In-Reply-To: <338884@nixpkgs.nixlore.dev>
References: <338884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338884/commits/2e51284167774ad2465ce9a670a094cf404ca12b
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/numba/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/numba/default.nix b/pkgs/development/python-modules/numba/default.nix
index 9d6e7ff27bd5..10f622b37722 100644
--- a/pkgs/development/python-modules/numba/default.nix
+++ b/pkgs/development/python-modules/numba/default.nix
@@ -82,7 +82,7 @@ buildPythonPackage rec {
 
   build-system = [
     setuptools
-    numpy_2
+    numpy
   ];
 
   nativeBuildInputs = lib.optionals cudaSupport [
@@ -161,6 +161,9 @@ buildPythonPackage rec {
       doFullCheck = true;
       testsWithoutSandbox = false;
     };
+    numpy_2 = numba.override {
+      numpy = numpy_2;
+    };
   };
 
   meta = with lib; {
