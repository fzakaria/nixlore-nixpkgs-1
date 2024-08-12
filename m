From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/28] python311Packages.databricks-connect: modernize
Date: Mon, 12 Aug 2024 02:01:51 +0000
Message-ID: <334030.patch.387a8f0d6eb1@nixpkgs.nixlore.dev>
In-Reply-To: <334030@nixpkgs.nixlore.dev>
References: <334030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334030/commits/387a8f0d6eb141e6ddf262555bbba4eb45428849
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/databricks-connect/default.nix  | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/databricks-connect/default.nix b/pkgs/development/python-modules/databricks-connect/default.nix
index 89e85bcd7b0b..7f06b59df3e2 100644
--- a/pkgs/development/python-modules/databricks-connect/default.nix
+++ b/pkgs/development/python-modules/databricks-connect/default.nix
@@ -3,6 +3,7 @@
   jdk8,
   buildPythonPackage,
   fetchPypi,
+  setuptools,
   six,
   py4j,
   pythonOlder,
@@ -11,7 +12,7 @@
 buildPythonPackage rec {
   pname = "databricks-connect";
   version = "11.3.33";
-  format = "setuptools";
+  pyproject = true;
 
   disabled = pythonOlder "3.7";
 
@@ -22,7 +23,9 @@ buildPythonPackage rec {
 
   sourceRoot = ".";
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     py4j
     six
     jdk8
@@ -31,14 +34,11 @@ buildPythonPackage rec {
   # requires network access
   doCheck = false;
 
-  prePatch = ''
-    substituteInPlace setup.py \
-      --replace "py4j==0.10.9" "py4j"
-  '';
+  pythonRelaxDeps = [ "py4j" ];
 
   preFixup = ''
     substituteInPlace "$out/bin/find-spark-home" \
-      --replace find_spark_home.py .find_spark_home.py-wrapped
+      --replace-fail find_spark_home.py .find_spark_home.py-wrapped
   '';
 
   pythonImportsCheck = [
