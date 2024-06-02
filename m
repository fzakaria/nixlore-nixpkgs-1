From: "Alex" <12470950+alex-nt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/13] gaphor: 2.8.2 -> 2.26.0 Review comments
Date: Sun, 02 Jun 2024 14:59:46 +0000
Message-ID: <316688.patch.efcb6173e893@nixpkgs.nixlore.dev>
In-Reply-To: <316688@nixpkgs.nixlore.dev>
References: <316688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316688/commits/efcb6173e89358d391ef740c6459ed7335f0c965
X-GitHub-Login: alex-nt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/better-exceptions/default.nix | 16 +++++++++-------
 .../python-modules/pycairo/default.nix           |  2 +-
 pkgs/tools/misc/gaphor/default.nix               |  6 ++++--
 3 files changed, 14 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/better-exceptions/default.nix b/pkgs/development/python-modules/better-exceptions/default.nix
index 15c2f9d800e2..1f581749b95e 100644
--- a/pkgs/development/python-modules/better-exceptions/default.nix
+++ b/pkgs/development/python-modules/better-exceptions/default.nix
@@ -7,11 +7,7 @@
 buildPythonPackage rec {
   pname = "better-exceptions";
   version = "0.3.3";
-  format = "setuptools";
-
-  # As noted by @WolfangAukang, some check files need to be disabled because of various errors, same with some tests.
-  # After disabling and running the build, no tests are collected.
-  doCheck = false;
+  pyproject = true;
 
   src = fetchPypi {
     pname = "better_exceptions";
@@ -19,9 +15,15 @@ buildPythonPackage rec {
     hash = "sha256-5Oa8GERNXwTm6JSxA4Hl6SHT1UQkBBgWLH21fp6zRTs=";
   };
 
-  meta = with lib; {
+  build-system = [ setuptools ];
+
+  # As noted by @WolfangAukang, some check files need to be disabled because of various errors, same with some tests.
+  # After disabling and running the build, no tests are collected.
+  doCheck = false;
+
+  meta = {
     description = "Pretty and more helpful exceptions in Python, automatically.";
     homepage = "https://github.com/qix-/better-exceptions";
-    license = licenses.mit;
+    license = lib.licenses.mit;
   };
 }
diff --git a/pkgs/development/python-modules/pycairo/default.nix b/pkgs/development/python-modules/pycairo/default.nix
index b08ed923670f..4f4859e007c3 100644
--- a/pkgs/development/python-modules/pycairo/default.nix
+++ b/pkgs/development/python-modules/pycairo/default.nix
@@ -14,7 +14,7 @@
 
 buildPythonPackage rec {
   pname = "pycairo";
-  version = "1.26.1";
+  version = "1.26.0";
 
   disabled = pythonOlder "3.6";
 
diff --git a/pkgs/tools/misc/gaphor/default.nix b/pkgs/tools/misc/gaphor/default.nix
index 2c1bb2011859..6e8e07010567 100644
--- a/pkgs/tools/misc/gaphor/default.nix
+++ b/pkgs/tools/misc/gaphor/default.nix
@@ -29,7 +29,7 @@
 buildPythonApplication rec {
   pname = "gaphor";
   version = "2.26.0";
-  format = "pyproject";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
@@ -51,7 +51,9 @@ buildPythonApplication rec {
     libadwaita
   ];
 
-  propagatedBuildInputs = [
+  build-system = [ python3Packages.poetry-core ];
+
+  dependencies = [
     pycairo
     pygobject3
     gaphas
