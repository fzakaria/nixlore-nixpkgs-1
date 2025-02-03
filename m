From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pypy310Packages.cffi: make proper package
Date: Mon, 03 Feb 2025 16:35:18 +0000
Message-ID: <379130.patch.e0812fc1f8a7@nixpkgs.nixlore.dev>
In-Reply-To: <379130@nixpkgs.nixlore.dev>
References: <379130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379130/commits/e0812fc1f8a79eaff265e085fc7db78ebde365c3
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some packages, for example brotlicffi, expect to get pycparser.
Make a placeholder package for their benefit.

It remains to be seen whether the lack of a directory in
site-packages will cause trouble.
---
 .../python-modules/cffi/default.nix           | 24 +++++++++++++++++--
 1 file changed, 22 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cffi/default.nix b/pkgs/development/python-modules/cffi/default.nix
index d392915f05f8..bbdd6bf08cfc 100644
--- a/pkgs/development/python-modules/cffi/default.nix
+++ b/pkgs/development/python-modules/cffi/default.nix
@@ -11,12 +11,32 @@
   pycparser,
 }:
 
+let
+  version = "1.17.1";
+in
 if isPyPy then
-  null
+  buildPythonPackage {
+    pname = "cffi";
+    inherit version;
+    pyproject = false;
+
+    # cffi is bundled with PyPy.
+    dontUnpack = true;
+
+    # Some dependent packages expect to have pycparser available when using cffi.
+    dependencies = [ pycparser ];
+
+    meta = {
+      description = "Foreign Function Interface for Python calling C code (bundled with PyPy, placeholder package)";
+      homepage = "https://cffi.readthedocs.org/";
+      license = lib.licenses.mit;
+      maintainers = lib.teams.python.members;
+    };
+  }
 else
   buildPythonPackage rec {
     pname = "cffi";
-    version = "1.17.1";
+    inherit version;
     pyproject = true;
 
     src = fetchPypi {
