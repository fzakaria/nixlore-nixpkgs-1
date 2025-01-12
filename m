From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pycparser: fix tests for clang stdenv
Date: Sun, 12 Jan 2025 17:49:05 +0000
Message-ID: <373247.patch.f337efba641f@nixpkgs.nixlore.dev>
In-Reply-To: <373247@nixpkgs.nixlore.dev>
References: <373247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373247/commits/f337efba641f79ae3b8d7bc14adfd522eb2e4ec1
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pycparser/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/pycparser/default.nix b/pkgs/development/python-modules/pycparser/default.nix
index 4372afb0efe1..fc1188d2ac2b 100644
--- a/pkgs/development/python-modules/pycparser/default.nix
+++ b/pkgs/development/python-modules/pycparser/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchPypi,
   setuptools,
@@ -22,6 +23,10 @@ buildPythonPackage rec {
   nativeCheckInputs = [ unittestCheckHook ];
   disabled = pythonOlder "3.8";
 
+  preCheck = ''
+    substituteInPlace examples/using_gcc_E_libc.py \
+      --replace-fail "'gcc'" "'${stdenv.cc.targetPrefix}cc'"
+  '';
   unittestFlagsArray = [
     "-s"
     "tests"
