From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.mrjob: unbreak
Date: Sat, 14 Dec 2024 22:58:19 +0000
Message-ID: <365260.patch.b07befddc334@nixpkgs.nixlore.dev>
In-Reply-To: <365260@nixpkgs.nixlore.dev>
References: <365260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365260/commits/b07befddc3348b441d79db69ab22c7bac50b3772
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mrjob/default.nix            | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/mrjob/default.nix b/pkgs/development/python-modules/mrjob/default.nix
index 35af2272ff58..7e84de8bc866 100644
--- a/pkgs/development/python-modules/mrjob/default.nix
+++ b/pkgs/development/python-modules/mrjob/default.nix
@@ -4,7 +4,11 @@
   pythonAtLeast,
   fetchFromGitHub,
 
+  # build-system
+  setuptools,
+
   # propagates
+  distutils,
   pyyaml,
 
   # optionals
@@ -26,9 +30,7 @@
 buildPythonPackage rec {
   pname = "mrjob";
   version = "0.7.4";
-
-  # https://github.com/Yelp/mrjob/issues/2222
-  disabled = pythonAtLeast "3.12";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Yelp";
@@ -37,7 +39,14 @@ buildPythonPackage rec {
     hash = "sha256-Yp4yUx6tkyGB622I9y+AWK2AkIDVGKQPMM+LtB/M3uo=";
   };
 
-  propagatedBuildInputs = [ pyyaml ];
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    distutils
+    pyyaml
+  ];
 
   optional-dependencies = {
     aws = [
