From: "DavHau" <hsngrmpf+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python.withPackages: raise error on incompatible modules
Date: Sun, 10 Dec 2023 09:07:25 +0000
Message-ID: <273302.patch.6c32be883026@nixpkgs.nixlore.dev>
In-Reply-To: <273302@nixpkgs.nixlore.dev>
References: <273302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273302/commits/6c32be883026eae89feafd9e10f0b0035c588fc6
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/python/passthrufun.nix |  2 +-
 pkgs/development/interpreters/python/wrapper.nix     | 10 +++++++++-
 2 files changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/python/passthrufun.nix b/pkgs/development/interpreters/python/passthrufun.nix
index b06433113b6b..6c04ec27e657 100644
--- a/pkgs/development/interpreters/python/passthrufun.nix
+++ b/pkgs/development/interpreters/python/passthrufun.nix
@@ -82,7 +82,7 @@ in rec {
     isPy3k = isPy3;
     isPyPy = lib.hasInfix "pypy" interpreter;
 
-    buildEnv = callPackage ./wrapper.nix { python = self; inherit (pythonPackages) requiredPythonModules; };
+    buildEnv = callPackage ./wrapper.nix { python = self; inherit (pythonPackages) hasPythonModule requiredPythonModules; };
     withPackages = import ./with-packages.nix { inherit buildEnv pythonPackages;};
     pkgs = pythonPackages;
     interpreter = "${self}/bin/${executable}";
diff --git a/pkgs/development/interpreters/python/wrapper.nix b/pkgs/development/interpreters/python/wrapper.nix
index f5f9b03e0fd3..629db616a91a 100644
--- a/pkgs/development/interpreters/python/wrapper.nix
+++ b/pkgs/development/interpreters/python/wrapper.nix
@@ -1,6 +1,7 @@
 { lib, stdenv, buildEnv, makeBinaryWrapper
 
 # manually pased
+, hasPythonModule
 , python
 , requiredPythonModules
 
@@ -18,9 +19,16 @@
 let
   env = let
     paths = requiredPythonModules (extraLibs ++ [ python ] ) ;
+    badExtraLibs = lib.filter (p: ! (hasPythonModule p)) extraLibs;
     pythonPath = "${placeholder "out"}/${python.sitePackages}";
     pythonExecutable = "${placeholder "out"}/bin/${python.executable}";
-  in buildEnv {
+  in
+  assert lib.assertMsg (badExtraLibs == []) ''
+    Encountered incompatible packages while constructing a python environment.
+    The following paths do not represent a python package compatible with the interpreter ${python.name}:
+      ${lib.concatStringsSep "\n  " badExtraLibs}
+  '';
+  buildEnv {
     name = "${python.name}-env";
 
     inherit paths;
