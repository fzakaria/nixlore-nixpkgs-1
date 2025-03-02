From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gcovr: 8.2 -> 8.3
Date: Sun, 02 Mar 2025 23:55:29 +0000
Message-ID: <386508.patch.bdc4a33e1355@nixpkgs.nixlore.dev>
In-Reply-To: <386508@nixpkgs.nixlore.dev>
References: <386508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386508/commits/bdc4a33e1355eea2c1e87d19e9604702d4d29a5d
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/gcovr/default.nix          | 19 +++++++++++++++----
 1 file changed, 15 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/gcovr/default.nix b/pkgs/development/python-modules/gcovr/default.nix
index 0344d56a5dfe..47e352314744 100644
--- a/pkgs/development/python-modules/gcovr/default.nix
+++ b/pkgs/development/python-modules/gcovr/default.nix
@@ -7,34 +7,45 @@
   lxml,
   pygments,
   pythonOlder,
-  setuptools,
+  hatchling,
+  hatch-fancy-pypi-readme,
+  hatch-vcs,
   tomli,
 }:
 
 buildPythonPackage rec {
   pname = "gcovr";
-  version = "8.2";
+  version = "8.3";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-mh3d1FhdE+x3VV211rajHugVh+pvxgT/n80jLLB4LfU=";
+    hash = "sha256-+qNx+cSn94yYANplUQfU+Z8EtxjRwNn0jK/cvvAEkHk=";
   };
 
-  build-system = [ setuptools ];
+  build-system = [ hatchling ];
+
+  # pythonRelaxDeps do not work on pyproject.toml
+  preBuild = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "hatchling==1.26.1" "hatchling"
+  '';
 
   dependencies = [
     colorlog
     jinja2
     lxml
     pygments
+    hatch-fancy-pypi-readme
+    hatch-vcs
   ] ++ lib.optionals (pythonOlder "3.11") [ tomli ];
 
   # There are no unit tests in the pypi tarball. Most of the unit tests on the
   # github repository currently only work with gcc5, so we just disable them.
   # See also: https://github.com/gcovr/gcovr/issues/206
+  # Despite the CI passing many GCC version, ~300 tests are failing on nixos
   doCheck = false;
 
   pythonImportsCheck = [
