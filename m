From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.noise: refactor
Date: Thu, 12 Sep 2024 14:44:42 +0000
Message-ID: <341394.patch.6ed3573417ae@nixpkgs.nixlore.dev>
In-Reply-To: <341394@nixpkgs.nixlore.dev>
References: <341394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341394/commits/6ed3573417ae66774e614bd4f414d8da04f4cea4
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/noise/default.nix          | 19 +++++++++++++++----
 1 file changed, 15 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/noise/default.nix b/pkgs/development/python-modules/noise/default.nix
index 940447c711a8..fc00d09f8033 100644
--- a/pkgs/development/python-modules/noise/default.nix
+++ b/pkgs/development/python-modules/noise/default.nix
@@ -2,22 +2,33 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  setuptools,
+  pythonOlder,
 }:
 
 buildPythonPackage rec {
   pname = "noise";
   version = "1.2.2";
-  format = "setuptools";
+  pyproject = true;
+
+  disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "0rcv40dcshqpchwkdlhsv3n68h9swm9fh4d1cgzr2hsp6rs7k8jp";
+    hash = "sha256-V6J5dDZXQ5H/Y6ER6FLlOkFk7Nga0jY5ZBdDzRogm2U=";
   };
 
+  build-system = [ setuptools ];
+
+  # PyPI release don't contain tests
+  doCheck = false;
+
+  pythonImportsCheck = [ "noise" ];
+
   meta = with lib; {
-    homepage = "https://github.com/caseman/noise";
     description = "Native-code and shader implementations of Perlin noise";
+    homepage = "https://github.com/caseman/noise";
     license = licenses.mit;
-    platforms = platforms.all;
+    maintainers = [ ];
   };
 }
