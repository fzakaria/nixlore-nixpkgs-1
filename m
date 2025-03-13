From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 072/100] python313Packages.types-mock: 5.1.0.20240425 -> 5.2.0.20250306
Date: Thu, 13 Mar 2025 18:13:28 +0000
Message-ID: <389579.patch.c12963b600a5@nixpkgs.nixlore.dev>
In-Reply-To: <389579@nixpkgs.nixlore.dev>
References: <389579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389579/commits/c12963b600a525af42117277e4dce55e671f52f2
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/types-mock/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/types-mock/default.nix b/pkgs/development/python-modules/types-mock/default.nix
index 37b313bc59e9..0f9dac90ddd8 100644
--- a/pkgs/development/python-modules/types-mock/default.nix
+++ b/pkgs/development/python-modules/types-mock/default.nix
@@ -7,15 +7,16 @@
 
 buildPythonPackage rec {
   pname = "types-mock";
-  version = "5.1.0.20240425";
+  version = "5.2.0.20250306";
   pyproject = true;
 
   src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-UoGmRdcugn1wBD48wUT+M7HAA9sIT3idwgOqkOgSpaQ=";
+    pname = "types_mock";
+    inherit version;
+    hash = "sha256-FYgstc+ZgFh6dgfjGJCAEiOAHXmX9VloaAXOCbZTYIc=";
   };
 
-  nativeBuildInputs = [ setuptools ];
+  build-system = [ setuptools ];
 
   # Module has no tests
   doCheck = false;
