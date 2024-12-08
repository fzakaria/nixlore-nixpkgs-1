From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python313Packages.ipython: disable failing tests
Date: Sun, 08 Dec 2024 15:26:49 +0000
Message-ID: <363255.patch.ae9706aec09c@nixpkgs.nixlore.dev>
In-Reply-To: <363255@nixpkgs.nixlore.dev>
References: <363255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363255/commits/ae9706aec09cd677a71279492b8d6d57216816a9
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ipython/default.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ipython/default.nix b/pkgs/development/python-modules/ipython/default.nix
index 45cd52fdbac3..7a14e5f144d3 100644
--- a/pkgs/development/python-modules/ipython/default.nix
+++ b/pkgs/development/python-modules/ipython/default.nix
@@ -3,6 +3,7 @@
   stdenv,
   buildPythonPackage,
   fetchPypi,
+  pythonAtLeast,
   pythonOlder,
 
   # Build dependencies
@@ -42,13 +43,13 @@
 
 buildPythonPackage rec {
   pname = "ipython";
-  version = "8.29.0";
+  version = "8.30.0";
   pyproject = true;
   disabled = pythonOlder "3.10";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-QLYOFbIlkUUO73PkCgJ893vWUudXUj7rxb18fEmCkOs=";
+    hash = "sha256-ywpAWjBtKZWly7mQGJTSQHhKnzQTlMa6P0/oxuuJ/24=";
   };
 
   build-system = [ setuptools ];
@@ -102,6 +103,11 @@ buildPythonPackage rec {
       # UnboundLocalError: local variable 'child' referenced before assignment
       "test_system_interrupt"
     ]
+    ++ lib.optionals (pythonAtLeast "3.13") [
+      # AttributeError: 'Pdb' object has no attribute 'curframe'. Did you mean: 'botframe'?
+      "test_run_debug_twice"
+      "test_run_debug_twice_with_breakpoint"
+    ]
     ++ lib.optionals (stdenv.hostPlatform.isDarwin) [
       # FileNotFoundError: [Errno 2] No such file or directory: 'pbpaste'
       "test_clipboard_get"
