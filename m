From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.python-benedict: refactor
Date: Fri, 18 Oct 2024 18:35:27 +0000
Message-ID: <349594.patch.d5c9d7c54036@nixpkgs.nixlore.dev>
In-Reply-To: <349594@nixpkgs.nixlore.dev>
References: <349594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349594/commits/d5c9d7c54036242a846b5cf8af2992c7682845ae
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/python-benedict/default.nix            | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/python-benedict/default.nix b/pkgs/development/python-modules/python-benedict/default.nix
index e00f202b18a3..5f488ef1741e 100644
--- a/pkgs/development/python-modules/python-benedict/default.nix
+++ b/pkgs/development/python-modules/python-benedict/default.nix
@@ -28,7 +28,7 @@ buildPythonPackage rec {
   version = "0.34.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.7";
+  disabled = pythonOlder "3.10";
 
   src = fetchFromGitHub {
     owner = "fabiocaccamo";
@@ -39,11 +39,9 @@ buildPythonPackage rec {
 
   pythonRelaxDeps = [ "boto3" ];
 
-  nativeBuildInputs = [
-    setuptools
-  ];
+  build-system = [ setuptools ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     python-fsutil
     python-slugify
     requests
