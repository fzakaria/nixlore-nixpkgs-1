From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.plotly: refactor
Date: Wed, 24 Jul 2024 21:09:46 +0000
Message-ID: <329735.patch.718bd3d7ce5f@nixpkgs.nixlore.dev>
In-Reply-To: <329735@nixpkgs.nixlore.dev>
References: <329735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329735/commits/718bd3d7ce5fc13633992ddccb80f9fd897c308d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/plotly/default.nix         | 24 ++++++++++++-------
 1 file changed, 16 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/plotly/default.nix b/pkgs/development/python-modules/plotly/default.nix
index 7a29c75b5f10..8c7751b766b5 100644
--- a/pkgs/development/python-modules/plotly/default.nix
+++ b/pkgs/development/python-modules/plotly/default.nix
@@ -2,29 +2,37 @@
   lib,
   buildPythonPackage,
   fetchPypi,
-  pytz,
-  requests,
-  six,
+  setuptools,
+  packaging,
   tenacity,
 }:
 
 buildPythonPackage rec {
   pname = "plotly";
   version = "5.23.0";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-ieV9ADoRYwOjTeZwCGI5E2fdVkIiq3H4Ux33Ann8AZM=";
   };
 
-  propagatedBuildInputs = [
-    pytz
-    requests
-    six
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "\"jupyterlab~=3.0;python_version>='3.6'\"," ""
+  '';
+
+  env.SKIP_NPM = true;
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    packaging
     tenacity
   ];
 
+  pythonImportsCheck = [ "plotly" ];
+
   # No tests in archive
   doCheck = false;
 
