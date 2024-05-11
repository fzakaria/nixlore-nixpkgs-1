From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python312Packages.thriftpy2: refactor
Date: Sat, 11 May 2024 08:34:42 +0000
Message-ID: <310781.patch.bd99afd30378@nixpkgs.nixlore.dev>
In-Reply-To: <310781@nixpkgs.nixlore.dev>
References: <310781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310781/commits/bd99afd30378131a4420cc873cdeba11d8b21323
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/thriftpy2/default.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/thriftpy2/default.nix b/pkgs/development/python-modules/thriftpy2/default.nix
index ea6701bd1923..c8df37d6605e 100644
--- a/pkgs/development/python-modules/thriftpy2/default.nix
+++ b/pkgs/development/python-modules/thriftpy2/default.nix
@@ -5,28 +5,33 @@
 , ply
 , pythonOlder
 , six
+, setuptools
 , tornado
 }:
 
 buildPythonPackage rec {
   pname = "thriftpy2";
   version = "0.5.0";
-  format = "setuptools";
+  pyproject = true;
 
   disabled = pythonOlder "3.6";
 
   src = fetchFromGitHub {
     owner = "Thriftpy";
-    repo = pname;
+    repo = "thriftpy2";
     rev = "refs/tags/v${version}";
     hash = "sha256-Pjy9OPwFfKaw+XVl7IbbAKPz050TlqI4+yLqSITOkSY=";
   };
 
+  build-system = [
+    setuptools
+  ];
+
   nativeBuildInputs = [
     cython
   ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     ply
     six
     tornado
