From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.build: 1.2.1 -> 1.2.2
Date: Tue, 10 Sep 2024 14:56:09 +0000
Message-ID: <341030.patch.11b562f3bfea@nixpkgs.nixlore.dev>
In-Reply-To: <341030@nixpkgs.nixlore.dev>
References: <341030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341030/commits/11b562f3bfea35d7802cd7bf3968445cc8567d60
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/pypa/build/blob/1.2.2/CHANGELOG.rst
---
 pkgs/development/python-modules/build/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/build/default.nix b/pkgs/development/python-modules/build/default.nix
index b3a8c905bc8b..13fe6432d4e2 100644
--- a/pkgs/development/python-modules/build/default.nix
+++ b/pkgs/development/python-modules/build/default.nix
@@ -15,12 +15,13 @@
   pythonOlder,
   setuptools,
   tomli,
+  virtualenv,
   wheel,
 }:
 
 buildPythonPackage rec {
   pname = "build";
-  version = "1.2.1";
+  version = "1.2.2";
   format = "pyproject";
 
   disabled = pythonOlder "3.7";
@@ -29,7 +30,7 @@ buildPythonPackage rec {
     owner = "pypa";
     repo = "build";
     rev = "refs/tags/${version}";
-    hash = "sha256-G0g+1v19sQMUuQlZKGELZOwwX07i7TIdEdaYzr8bKtI=";
+    hash = "sha256-pord65+Mg3TmHpAtU6PQAzxAmGtNu6MSxTruJsnA0EE=";
   };
 
   postPatch = ''
@@ -65,6 +66,7 @@ buildPythonPackage rec {
         pytest-xdist
         pytestCheckHook
         setuptools
+        virtualenv
         wheel
       ];
 
@@ -85,6 +87,9 @@ buildPythonPackage rec {
           "test_init"
           "test_output"
           "test_wheel_metadata"
+          # Tests require network access to run pip install
+          "test_verbose_output"
+          "test_requirement_installation"
         ]
         ++ lib.optionals stdenv.isDarwin [
           # Expects Apple's Python and its quirks
