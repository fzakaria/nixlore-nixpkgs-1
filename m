From: "Reno Dakota" <paparodeo@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.py3langid: pyproject, relax numpy
Date: Mon, 18 Nov 2024 13:33:57 +0000
Message-ID: <356956.patch.66892cb2d65e@nixpkgs.nixlore.dev>
In-Reply-To: <356956@nixpkgs.nixlore.dev>
References: <356956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356956/commits/66892cb2d65ef44ea246c599ea75c45ac64beb9a
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

allow use of numpy < 2.0.0

(cherry picked from commit b674ed3c19731c18257795883e5a567a80780cc3)
---
 pkgs/development/python-modules/py3langid/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/py3langid/default.nix b/pkgs/development/python-modules/py3langid/default.nix
index b4e001b20a24..bbc8b3492e80 100644
--- a/pkgs/development/python-modules/py3langid/default.nix
+++ b/pkgs/development/python-modules/py3langid/default.nix
@@ -3,6 +3,7 @@
   buildPythonPackage,
   fetchPypi,
   pythonOlder,
+  setuptools,
   numpy,
   pytestCheckHook,
 }:
@@ -10,7 +11,7 @@
 buildPythonPackage rec {
   pname = "py3langid";
   version = "0.3.0";
-  format = "setuptools";
+  pyproject = true;
 
   disabled = pythonOlder "3.6";
 
@@ -19,6 +20,8 @@ buildPythonPackage rec {
     hash = "sha256-CodaAxpYqvnb2nu4KF/XXoAae9J2IW/6vgN5AdS0Sew=";
   };
 
+  nativeBuildInputs = [ setuptools ];
+
   propagatedBuildInputs = [ numpy ];
 
   nativeCheckInputs = [ pytestCheckHook ];
@@ -26,6 +29,8 @@ buildPythonPackage rec {
   # nixify path to the courlan binary in the test suite
   postPatch = ''
     substituteInPlace tests/test_langid.py --replace "'langid'" "'$out/bin/langid'"
+    substituteInPlace pyproject.toml --replace-fail \
+      'numpy >= 2.0.0' numpy
   '';
 
   pythonImportsCheck = [ "py3langid" ];
