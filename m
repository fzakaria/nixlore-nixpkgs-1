From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/28] python311Packages.entrance: modernize
Date: Mon, 12 Aug 2024 02:01:55 +0000
Message-ID: <334030.patch.0b0107407342@nixpkgs.nixlore.dev>
In-Reply-To: <334030@nixpkgs.nixlore.dev>
References: <334030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334030/commits/0b0107407342ee4f2ec16077c131723c285a76ee
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/entrance/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/entrance/default.nix b/pkgs/development/python-modules/entrance/default.nix
index 121c57a89106..960e629d1474 100644
--- a/pkgs/development/python-modules/entrance/default.nix
+++ b/pkgs/development/python-modules/entrance/default.nix
@@ -4,6 +4,7 @@
   buildPythonPackage,
   pythonOlder,
   routerFeatures,
+  setuptools,
   janus,
   ncclient,
   paramiko,
@@ -18,7 +19,7 @@ let
     if routerFeatures then
       {
         prePatch = ''
-          substituteInPlace ./setup.py --replace "extra_deps = []" "extra_deps = router_feature_deps"
+          substituteInPlace ./setup.py --replace-fail "extra_deps = []" "extra_deps = router_feature_deps"
         '';
         extraBuildInputs = [
           janus
@@ -36,7 +37,7 @@ in
 buildPythonPackage rec {
   pname = "entrance";
   version = "1.1.20";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
@@ -49,7 +50,9 @@ buildPythonPackage rec {
   # No useful tests
   doCheck = false;
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     pyyaml
     sanic
   ] ++ opts.extraBuildInputs;
