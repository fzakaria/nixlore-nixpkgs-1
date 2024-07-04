From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python311Packages.pytensor: 2.23.0 -> 2.25.1
Date: Thu, 04 Jul 2024 11:47:03 +0000
Message-ID: <324542.patch.aa2df5836c4c@nixpkgs.nixlore.dev>
In-Reply-To: <324542@nixpkgs.nixlore.dev>
References: <324542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324542/commits/aa2df5836c4c6d7d2c295719e906a1104a9ba8a2
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff:
https://github.com/pymc-devs/pytensor/compare/rel-2.23.0...rel-2.25.1

Changelog: https://github.com/pymc-devs/pytensor/releases/tag/rel-2.25.1
---
 pkgs/development/python-modules/pytensor/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pytensor/default.nix b/pkgs/development/python-modules/pytensor/default.nix
index bad53e61dfa5..171f71dfbe8b 100644
--- a/pkgs/development/python-modules/pytensor/default.nix
+++ b/pkgs/development/python-modules/pytensor/default.nix
@@ -15,7 +15,6 @@
   minikanren,
   numpy,
   scipy,
-  typing-extensions,
 
   # checks
   jax,
@@ -29,7 +28,7 @@
 
 buildPythonPackage rec {
   pname = "pytensor";
-  version = "2.23.0";
+  version = "2.25.1";
   pyproject = true;
 
   disabled = pythonOlder "3.10";
@@ -38,7 +37,7 @@ buildPythonPackage rec {
     owner = "pymc-devs";
     repo = "pytensor";
     rev = "refs/tags/rel-${version}";
-    hash = "sha256-r7ooPwZSEsypYAf+oWu7leuoIK39gFfHZACrxsbcIV0=";
+    hash = "sha256-Z0PQtuADqXiVnDcLoy+R5Mrg6KMGWILbLdMM5fNBqaM=";
   };
 
   postPatch = ''
@@ -46,6 +45,10 @@ buildPythonPackage rec {
       --replace "versioneer[toml]==0.28" "versioneer[toml]"
   '';
 
+  pythonRelaxDeps = [
+    "scipy"
+  ];
+
   build-system = [
     cython
     versioneer
@@ -59,7 +62,6 @@ buildPythonPackage rec {
     minikanren
     numpy
     scipy
-    typing-extensions
   ];
 
   nativeCheckInputs = [
