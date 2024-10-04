From: "ocfox" <i@ocfox.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.brian: 2.7.0 -> 2.7.1
Date: Fri, 04 Oct 2024 04:21:07 +0000
Message-ID: <346322.patch.0c8fd3fb97fc@nixpkgs.nixlore.dev>
In-Reply-To: <346322@nixpkgs.nixlore.dev>
References: <346322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346322/commits/0c8fd3fb97fc7761328aad929fb978885d4492e0
X-GitHub-Login: ocfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/brian2/default.nix | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/brian2/default.nix b/pkgs/development/python-modules/brian2/default.nix
index c6a31766078b..cd62f58120f9 100644
--- a/pkgs/development/python-modules/brian2/default.nix
+++ b/pkgs/development/python-modules/brian2/default.nix
@@ -4,9 +4,10 @@
   fetchPypi,
   cython,
   jinja2,
-  numpy,
+  numpy_2,
   pyparsing,
-  setuptools,
+  setuptools-scm,
+  distutils,
   sympy,
   pytest,
   pytest-xdist,
@@ -15,22 +16,22 @@
 
 buildPythonPackage rec {
   pname = "brian2";
-  version = "2.7.0";
+  version = "2.7.1";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-d9GDWp8CGIjeprWf4TtchVd36gmo36HBRkBOLaRXbpo=";
+    hash = "sha256-mp1xo6ooYm21s6FYcegQdsHmVgH81usV9IfIM0GM7lc=";
   };
 
-  build-system = [ setuptools ];
+  build-system = [ setuptools-scm ];
 
   dependencies = [
     cython
     jinja2
-    numpy
+    numpy_2
     pyparsing
-    setuptools
+    distutils
     sympy
   ];
 
