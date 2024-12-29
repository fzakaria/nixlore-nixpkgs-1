From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.cerberus: refactor
Date: Sun, 29 Dec 2024 08:25:49 +0000
Message-ID: <369027.patch.e8d1f5029473@nixpkgs.nixlore.dev>
In-Reply-To: <369027@nixpkgs.nixlore.dev>
References: <369027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369027/commits/e8d1f5029473399a5c34466b9e13e6c12b723b3b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cerberus/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cerberus/default.nix b/pkgs/development/python-modules/cerberus/default.nix
index 61eeaef3acf0..a7e47080e040 100644
--- a/pkgs/development/python-modules/cerberus/default.nix
+++ b/pkgs/development/python-modules/cerberus/default.nix
@@ -11,7 +11,7 @@
 buildPythonPackage rec {
   pname = "cerberus";
   version = "1.3.6";
-  format = "pyproject";
+  pyproject = true;
 
   disabled = pythonOlder "3.9";
 
@@ -22,7 +22,7 @@ buildPythonPackage rec {
     hash = "sha256-puQcU8USYtylW5XN0VQzG/dizQR24s7+YgrOxIwaDKQ=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [
     poetry-core
     setuptools
   ];
