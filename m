From: "Anton Mosich" <anton@mosich.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.typogrify: 2.0.7 -> 2.1.0
Date: Thu, 16 Jan 2025 15:47:31 +0000
Message-ID: <374331.patch.267f96533e93@nixpkgs.nixlore.dev>
In-Reply-To: <374331@nixpkgs.nixlore.dev>
References: <374331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374331/commits/267f96533e9354d6e33fcbc2571fcefd2e8ee286
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Justin Mayer took over maintenance, and the former repo now links to his
one. Typogrify has been updated to use pyproject.toml. Tests can now be
enabled as well without encountering problems.
---
 .../python-modules/typogrify/default.nix      | 27 ++++++++++++++-----
 1 file changed, 20 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/typogrify/default.nix b/pkgs/development/python-modules/typogrify/default.nix
index a2a17791eaa9..333814717e69 100644
--- a/pkgs/development/python-modules/typogrify/default.nix
+++ b/pkgs/development/python-modules/typogrify/default.nix
@@ -1,31 +1,44 @@
 {
   lib,
   buildPythonPackage,
+  pythonOlder,
   fetchPypi,
   smartypants,
+  hatchling,
+  pytestCheckHook,
 }:
 
 buildPythonPackage rec {
   pname = "typogrify";
-  version = "2.0.7";
+  version = "2.1.0";
+  pyproject = true;
 
-  format = "setuptools";
+  disabled = pythonOlder "3.9";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "8be4668cda434163ce229d87ca273a11922cb1614cb359970b7dc96eed13cb38";
+    hash = "sha256-8KoATpgDKm5r5MnaZefrcVDjbKO/UIrbzagrTQA+Ye4=";
   };
 
-  propagatedBuildInputs = [ smartypants ];
+  build-system = [ hatchling ];
 
-  # Wants to set up Django
-  doCheck = false;
+  dependencies = [ smartypants ];
 
   pythonImportsCheck = [ "typogrify.filters" ];
 
+  pytestFlagsArray = [
+    "--doctest-modules"
+    "typogrify/filters.py"
+    "typogrify/packages/titlecase/tests.py"
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
   meta = with lib; {
     description = "Filters to enhance web typography, including support for Django & Jinja templates";
-    homepage = "https://github.com/mintchaos/typogrify";
+    homepage = "https://github.com/justinmayer/typogrify";
     license = licenses.bsd3;
     maintainers = with maintainers; [ dotlambda ];
   };
