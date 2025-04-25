From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.sphinx-automodapi: refactor
Date: Fri, 25 Apr 2025 18:35:58 +0000
Message-ID: <401837.patch.d5cef62ddaeb@nixpkgs.nixlore.dev>
In-Reply-To: <401837@nixpkgs.nixlore.dev>
References: <401837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401837/commits/d5cef62ddaeb05ebd3a8b72c5bdc1f0e4f2d2c39
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sphinx-automodapi/default.nix   | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/sphinx-automodapi/default.nix b/pkgs/development/python-modules/sphinx-automodapi/default.nix
index fa83758747d4..b2f294335a5d 100644
--- a/pkgs/development/python-modules/sphinx-automodapi/default.nix
+++ b/pkgs/development/python-modules/sphinx-automodapi/default.nix
@@ -3,7 +3,6 @@
   buildPythonPackage,
   fetchFromGitHub,
   fetchurl,
-  pythonOlder,
   setuptools-scm,
   git,
   sphinx,
@@ -17,22 +16,20 @@ buildPythonPackage rec {
   pname = "sphinx-automodapi";
   version = "0.19.0";
   pyproject = true;
-  disabled = pythonOlder "3.7";
 
   src = fetchFromGitHub {
     owner = "astropy";
-    repo = pname;
+    repo = "sphinx-automodapi";
     tag = "v${version}";
     hash = "sha256-idz14x6ErHqkbAYzEpBmZFpv2lY+dJqhM2ChJys+Ed8=";
     leaveDotGit = true;
   };
 
-  nativeBuildInputs = [
-    setuptools-scm
-    git
-  ];
+  build-system = [ setuptools-scm ];
+
+  nativeBuildInputs = [ git ];
 
-  propagatedBuildInputs = [ sphinx ];
+  dependencies = [ sphinx ];
 
   # https://github.com/astropy/sphinx-automodapi/issues/155
   testInventory = fetchurl {
@@ -58,6 +55,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Sphinx extension for generating API documentation";
     homepage = "https://github.com/astropy/sphinx-automodapi";
+    changelog = "https://github.com/astropy/sphinx-automodapi/releases/tag/${src.tag}";
     license = licenses.bsd3;
     maintainers = with maintainers; [ lovesegfault ];
   };
