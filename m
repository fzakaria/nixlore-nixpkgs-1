From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python312Packages.axisregistry: refactor
Date: Fri, 09 Aug 2024 02:29:25 +0000
Message-ID: <333350.patch.6c29094a4dd2@nixpkgs.nixlore.dev>
In-Reply-To: <333350@nixpkgs.nixlore.dev>
References: <333350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333350/commits/6c29094a4dd243ae9a6fa5c57c92ddce027d953c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- disable on unsupported Python releases
- add pythonImportsCheck
- update ordering
---
 .../python-modules/axisregistry/default.nix   | 25 +++++++++++--------
 1 file changed, 14 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/axisregistry/default.nix b/pkgs/development/python-modules/axisregistry/default.nix
index 206dc39104e0..f4760c620076 100644
--- a/pkgs/development/python-modules/axisregistry/default.nix
+++ b/pkgs/development/python-modules/axisregistry/default.nix
@@ -6,34 +6,37 @@
   protobuf,
   pytestCheckHook,
   setuptools-scm,
+  pythonOlder,
 }:
 
 buildPythonPackage rec {
   pname = "axisregistry";
   version = "0.4.11";
-  format = "setuptools";
+  pyproject = true;
+
+  disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-p1/ocmWqrCJ4CylRgen/DR0LeqcwIxB1jAauJbw8ygY=";
   };
 
-  propagatedBuildInputs = [
+  # Relax the dependency on protobuf 3. Other packages in the Google Fonts
+  # ecosystem have begun upgrading from protobuf 3 to protobuf 4,
+  # so we need to use protobuf 4 here as well to avoid a conflict
+  # in the closure of fontbakery. It seems to be compatible enough.
+  pythonRelaxDeps = [ "protobuf" ];
+
+  build-system = [ setuptools-scm ];
+
+  dependencies = [
     fonttools
     protobuf
   ];
-  nativeBuildInputs = [
-    setuptools-scm
-  ];
 
-  doCheck = true;
   nativeCheckInputs = [ pytestCheckHook ];
 
-  # Relax the dependency on protobuf 3. Other packages in the Google Fonts
-  # ecosystem have begun upgrading from protobuf 3 to protobuf 4,
-  # so we need to use protobuf 4 here as well to avoid a conflict
-  # in the closure of fontbakery. It seems to be compatible enough.
-  pythonRelaxDeps = [ "protobuf" ];
+  pythonImportsCheck = [ "axisregistry" ];
 
   meta = with lib; {
     description = "Google Fonts registry of OpenType variation axis tags";
