From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.braceexpand: modernize, adopt
Date: Thu, 19 Sep 2024 23:17:49 +0000
Message-ID: <343142.patch.026eb8ea345a@nixpkgs.nixlore.dev>
In-Reply-To: <343142@nixpkgs.nixlore.dev>
References: <343142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343142/commits/026eb8ea345a8cb8762e208e2a0575d9e8837143
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/braceexpand/default.nix         | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/braceexpand/default.nix b/pkgs/development/python-modules/braceexpand/default.nix
index 0b32a37698be..ffa97d4c1909 100644
--- a/pkgs/development/python-modules/braceexpand/default.nix
+++ b/pkgs/development/python-modules/braceexpand/default.nix
@@ -3,13 +3,14 @@
   buildPythonPackage,
   pythonOlder,
   fetchPypi,
+  setuptools,
   pytestCheckHook,
 }:
 
 buildPythonPackage rec {
   pname = "braceexpand";
   version = "0.1.7";
-  format = "setuptools";
+  pyproject = true;
 
   disabled = pythonOlder "3.8";
 
@@ -18,15 +19,20 @@ buildPythonPackage rec {
     sha256 = "01gpcnksnqv6np28i4x8s3wkngawzgs99zvjfia57spa42ykkrg6";
   };
 
+  build-system = [ setuptools ];
+
   nativeCheckInputs = [ pytestCheckHook ];
 
   pythonImportsCheck = [ "braceexpand" ];
 
-  meta = with lib; {
+  meta = {
     description = "Bash-style brace expansion for Python";
     homepage = "https://github.com/trendels/braceexpand";
     changelog = "https://github.com/trendels/braceexpand/blob/v${version}/CHANGELOG.md";
-    license = licenses.mit;
-    maintainers = with maintainers; [ newam ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      newam
+      pbsds
+    ];
   };
 }
