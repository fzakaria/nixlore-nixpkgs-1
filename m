From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.universal-pathlib: refactor
Date: Sun, 08 Sep 2024 02:33:44 +0000
Message-ID: <340424.patch.32d76082eca5@nixpkgs.nixlore.dev>
In-Reply-To: <340424@nixpkgs.nixlore.dev>
References: <340424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340424/commits/32d76082eca50b296b42de88c61d31048e1920e7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/universal-pathlib/default.nix            | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/universal-pathlib/default.nix b/pkgs/development/python-modules/universal-pathlib/default.nix
index ba1eb83c4706..32b79b3e22ce 100644
--- a/pkgs/development/python-modules/universal-pathlib/default.nix
+++ b/pkgs/development/python-modules/universal-pathlib/default.nix
@@ -11,7 +11,7 @@
 buildPythonPackage rec {
   pname = "universal-pathlib";
   version = "0.2.4";
-  format = "pyproject";
+  pyproject = true;
 
   disabled = pythonOlder "3.8";
 
@@ -21,12 +21,12 @@ buildPythonPackage rec {
     hash = "sha256-VXChH9iMrRu8YiCz5yP92K38XF4AhlIJ6IrwP/SqFUs=";
   };
 
-  nativeBuildInputs = [
+  build-system = [
     setuptools
     setuptools-scm
   ];
 
-  propagatedBuildInputs = [ fsspec ];
+  dependencies = [ fsspec ];
 
   pythonImportsCheck = [ "upath" ];
 
