From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/14] python312Packages.numpy_2: add a coreIncludeDir passthru attribute
Date: Fri, 30 Aug 2024 06:40:46 +0000
Message-ID: <338334.patch.be5829aa6c26@nixpkgs.nixlore.dev>
In-Reply-To: <338334@nixpkgs.nixlore.dev>
References: <338334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338334/commits/be5829aa6c26915a2ad22c5479338e729cac5a79
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/numpy/2.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/numpy/2.nix b/pkgs/development/python-modules/numpy/2.nix
index aa85aaeb7cf5..dabcaf09539d 100644
--- a/pkgs/development/python-modules/numpy/2.nix
+++ b/pkgs/development/python-modules/numpy/2.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchPypi,
   python,
+  numpy_2,
   pythonAtLeast,
   pythonOlder,
   buildPythonPackage,
@@ -167,6 +168,7 @@ buildPythonPackage rec {
     blasImplementation = blas.implementation;
     inherit cfg;
     isNumpy2 = true;
+    coreIncludeDir = "${numpy_2}/${python.sitePackages}/numpy/_core/include";
     tests = {
       inherit sage;
     };
