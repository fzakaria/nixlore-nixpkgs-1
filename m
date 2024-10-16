From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.gcovr: refactor
Date: Wed, 16 Oct 2024 03:03:27 +0000
Message-ID: <348947.patch.52ff10f24045@nixpkgs.nixlore.dev>
In-Reply-To: <348947@nixpkgs.nixlore.dev>
References: <348947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348947/commits/52ff10f24045b81502a2912805023030228ead2a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gcovr/default.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/gcovr/default.nix b/pkgs/development/python-modules/gcovr/default.nix
index 6507943d3f55..0344d56a5dfe 100644
--- a/pkgs/development/python-modules/gcovr/default.nix
+++ b/pkgs/development/python-modules/gcovr/default.nix
@@ -7,22 +7,25 @@
   lxml,
   pygments,
   pythonOlder,
+  setuptools,
   tomli,
 }:
 
 buildPythonPackage rec {
   pname = "gcovr";
   version = "8.2";
-  format = "setuptools";
+  pyproject = true;
 
-  disabled = pythonOlder "3.7";
+  disabled = pythonOlder "3.9";
 
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-mh3d1FhdE+x3VV211rajHugVh+pvxgT/n80jLLB4LfU=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     colorlog
     jinja2
     lxml
@@ -41,10 +44,10 @@ buildPythonPackage rec {
 
   meta = {
     description = "Python script for summarizing gcov data";
-    mainProgram = "gcovr";
     homepage = "https://www.gcovr.com/";
     changelog = "https://github.com/gcovr/gcovr/blob/${version}/CHANGELOG.rst";
     license = lib.licenses.bsd0;
     maintainers = with lib.maintainers; [ sigmanificient ];
+    mainProgram = "gcovr";
   };
 }
