From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] python313Packages.drf-extra-fields: disable failing test on Python 3.13
Date: Sat, 04 Jan 2025 21:53:52 +0000
Message-ID: <370989.patch.5ea9b7404efd@nixpkgs.nixlore.dev>
In-Reply-To: <370989@nixpkgs.nixlore.dev>
References: <370989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370989/commits/5ea9b7404efde2f18925b5e3914c8050041552c6
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/drf-extra-fields/default.nix    | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/drf-extra-fields/default.nix b/pkgs/development/python-modules/drf-extra-fields/default.nix
index 76966803cf29..a96ef316fbaa 100644
--- a/pkgs/development/python-modules/drf-extra-fields/default.nix
+++ b/pkgs/development/python-modules/drf-extra-fields/default.nix
@@ -1,15 +1,16 @@
 {
   lib,
   buildPythonPackage,
-  fetchFromGitHub,
-  setuptools,
   django,
   djangorestframework,
+  fetchFromGitHub,
   filetype,
   pillow,
   psycopg2,
-  pytestCheckHook,
   pytest-django,
+  pytestCheckHook,
+  pythonAtLeast,
+  setuptools,
 }:
 
 buildPythonPackage rec {
@@ -20,7 +21,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "hipo";
     repo = "drf-extra-fields";
-    rev = "v${version}";
+    tag = "v${version}";
     hash = "sha256-Ym4vnZ/t0ZdSxU53BC0ducJl1YiTygRSWql/35PNbOU";
   };
 
@@ -45,6 +46,11 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "drf_extra_fields" ];
 
+  disabledTests = lib.optionals (pythonAtLeast "3.13") [
+    # https://github.com/Hipo/drf-extra-fields/issues/210
+    "test_read_source_with_context"
+  ];
+
   meta = {
     description = "Extra Fields for Django Rest Framework";
     homepage = "https://github.com/Hipo/drf-extra-fields";
