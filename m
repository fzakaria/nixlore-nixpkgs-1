From: "Antoine Viallon" <antoine@lesviallon.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pycparser: fix test failures
Date: Fri, 22 Nov 2024 13:56:16 +0000
Message-ID: <358147.patch.6fa1c2e517c3@nixpkgs.nixlore.dev>
In-Reply-To: <358147@nixpkgs.nixlore.dev>
References: <358147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358147/commits/6fa1c2e517c3b33232f75a81daedeeaf7e4d0524
X-GitHub-Login: aviallon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pycparser/default.nix           | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pycparser/default.nix b/pkgs/development/python-modules/pycparser/default.nix
index 4372afb0efe1..33a8b12fc707 100644
--- a/pkgs/development/python-modules/pycparser/default.nix
+++ b/pkgs/development/python-modules/pycparser/default.nix
@@ -5,6 +5,7 @@
   setuptools,
   unittestCheckHook,
   pythonOlder,
+  gcc,
 }:
 
 buildPythonPackage rec {
@@ -17,11 +18,22 @@ buildPythonPackage rec {
     hash = "sha256-SRyL6cBA9TkPW/RKWwd1K9B/Vu35kjgbBccBQ57sEPY=";
   };
 
+  postPatch = ''
+    substituteInPlace tests/test_util.py examples/using_cpp_libc.py pycparser/__init__.py \
+      --replace-fail "'cpp'" "'${lib.getBin gcc}/bin/cpp'"
+    substituteInPlace tests/test_util.py examples/using_gcc_E_libc.py \
+      --replace-warn "'gcc'" "'${lib.getBin gcc}/bin/gcc'"
+  '';
+
   build-system = [ setuptools ];
 
-  nativeCheckInputs = [ unittestCheckHook ];
   disabled = pythonOlder "3.8";
 
+  nativeCheckInputs = [
+    unittestCheckHook
+    gcc
+  ];
+
   unittestFlagsArray = [
     "-s"
     "tests"
