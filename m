From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hassil: 1.6.1 -> 1.7.0
Date: Sun, 05 May 2024 14:52:56 +0000
Message-ID: <309287.patch.4ee26bf1bba2@nixpkgs.nixlore.dev>
In-Reply-To: <309287@nixpkgs.nixlore.dev>
References: <309287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309287/commits/4ee26bf1bba27c637d6f170642fc0ff6140d18ba
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/home-assistant/hassil/blob/1.7.0/CHANGELOG.md
---
 .../python-modules/hassil/default.nix         | 25 +++++++++++++------
 1 file changed, 17 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/hassil/default.nix b/pkgs/development/python-modules/hassil/default.nix
index 98c4181d48c2..e4ea243f9765 100644
--- a/pkgs/development/python-modules/hassil/default.nix
+++ b/pkgs/development/python-modules/hassil/default.nix
@@ -1,9 +1,12 @@
 { lib
 , buildPythonPackage
-, fetchPypi
+, fetchFromGitHub
 , pythonOlder
 
-# propagates
+# build-system
+, setuptools
+
+# dependencies
 , pyyaml
 , unicode-rbnf
 
@@ -13,20 +16,26 @@
 
 let
   pname = "hassil";
-  version = "1.6.1";
+  version = "1.7.0";
 in
 buildPythonPackage {
   inherit pname version;
-  format = "setuptools";
+  pyproject = true;
 
   disabled = pythonOlder "3.9";
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-jkPo02Jy6UqyC5YvwMw+DDkT8rG5Xe4EiNVED/JHzKc=";
+  src = fetchFromGitHub {
+    owner = "home-assistant";
+    repo = "hassil";
+    rev = "refs/tags/${version}";
+    hash = "sha256-v9MhW+6sEdZkscMvT9scqKLIUmIyTwXyYPcDK4b4faY=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
     pyyaml
     unicode-rbnf
   ];
