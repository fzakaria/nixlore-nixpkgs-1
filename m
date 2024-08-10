From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.tensorflow-bin: unbreak
Date: Sat, 10 Aug 2024 00:19:31 +0000
Message-ID: <333568.patch.29cef3de5c17@nixpkgs.nixlore.dev>
In-Reply-To: <333568@nixpkgs.nixlore.dev>
References: <333568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333568/commits/29cef3de5c17aaa0f5499d5ad8651c58814b96b3
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reason we have a distutils package now, and that unbreaks it
until tensorflow upstream gets its shit together.
---
 pkgs/development/python-modules/tensorflow/bin.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/tensorflow/bin.nix b/pkgs/development/python-modules/tensorflow/bin.nix
index bb476a724052..140a77942dab 100644
--- a/pkgs/development/python-modules/tensorflow/bin.nix
+++ b/pkgs/development/python-modules/tensorflow/bin.nix
@@ -4,7 +4,6 @@
   fetchurl,
   buildPythonPackage,
   isPy3k,
-  pythonAtLeast,
   astor,
   gast,
   google-pasta,
@@ -18,6 +17,7 @@
   grpcio,
   mock,
   scipy,
+  distutils,
   wheel,
   jax,
   opt-einsum,
@@ -90,7 +90,10 @@ buildPythonPackage {
     h5py
   ] ++ lib.optional (!isPy3k) mock;
 
-  build-system = [ wheel ] ++ lib.optionals cudaSupport [ addDriverRunpath ];
+  build-system = [
+    distutils
+    wheel
+  ] ++ lib.optionals cudaSupport [ addDriverRunpath ];
 
   preConfigure = ''
     unset SOURCE_DATE_EPOCH
@@ -217,9 +220,5 @@ buildPythonPackage {
       abbradar
     ];
     badPlatforms = [ "x86_64-darwin" ];
-    # Cannot import tensortfow on python 3.12 as it still dependends on distutils:
-    # ModuleNotFoundError: No module named 'distutils'
-    # https://github.com/tensorflow/tensorflow/issues/58073
-    broken = pythonAtLeast "3.12";
   };
 }
