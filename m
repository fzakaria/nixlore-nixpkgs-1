From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.bugsnag: refactor
Date: Wed, 23 Oct 2024 20:19:01 +0000
Message-ID: <350783.patch.0090ed3c6eec@nixpkgs.nixlore.dev>
In-Reply-To: <350783@nixpkgs.nixlore.dev>
References: <350783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350783/commits/0090ed3c6eec086b7a8a8f133c36f2afb339da10
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bugsnag/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/bugsnag/default.nix b/pkgs/development/python-modules/bugsnag/default.nix
index dd609be90c49..cb883efaa2f3 100644
--- a/pkgs/development/python-modules/bugsnag/default.nix
+++ b/pkgs/development/python-modules/bugsnag/default.nix
@@ -5,22 +5,25 @@
   fetchPypi,
   flask,
   pythonOlder,
+  setuptools,
   webob,
 }:
 
 buildPythonPackage rec {
   pname = "bugsnag";
   version = "4.7.1";
-  format = "setuptools";
+  pyproject = true;
 
-  disabled = pythonOlder "3.5";
+  disabled = pythonOlder "3.10";
 
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-mECP4X1KfzAKVlNUB6ZEi5hE2bUoxEUnkIho/DZG6HM=";
   };
 
-  propagatedBuildInputs = [ webob ];
+  build-system = [ setuptools ];
+
+  dependencies = [ webob ];
 
   optional-dependencies = {
     flask = [
