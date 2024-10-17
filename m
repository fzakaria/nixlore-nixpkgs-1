From: "Ali Rizvi" <perm-iterate-0b@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.taskw: fix failing build
Date: Thu, 17 Oct 2024 02:51:03 +0000
Message-ID: <349185.patch.c9d0bdb9ca09@nixpkgs.nixlore.dev>
In-Reply-To: <349185@nixpkgs.nixlore.dev>
References: <349185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349185/commits/c9d0bdb9ca0943462a7ed0ae3bf2f47fc5b8c7be
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/taskw/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/taskw/default.nix b/pkgs/development/python-modules/taskw/default.nix
index 9e4ad7c8bbcc..8e3e33cac1ed 100644
--- a/pkgs/development/python-modules/taskw/default.nix
+++ b/pkgs/development/python-modules/taskw/default.nix
@@ -2,13 +2,13 @@
   lib,
   buildPythonPackage,
   fetchPypi,
-  pythonAtLeast,
 
   # build-system
   setuptools,
 
   # native dependencies
   taskwarrior2,
+  distutils,
 
   # dependencies
   kitchen,
@@ -24,9 +24,6 @@ buildPythonPackage rec {
   version = "2.0.0";
   pyproject = true;
 
-  # ModuleNotFoundError: No module named 'distutils'
-  disabled = pythonAtLeast "3.12";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-EQm9+b3nqbMqUAejAsh4MD/2UYi2QiWsdKMomkxUi90=";
@@ -44,7 +41,10 @@ buildPythonPackage rec {
 
   build-system = [ setuptools ];
 
-  buildInputs = [ taskwarrior2 ];
+  buildInputs = [
+    taskwarrior2
+    distutils
+  ];
 
   dependencies = [
     kitchen
