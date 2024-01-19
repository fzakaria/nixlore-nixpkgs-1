From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.sphinx-comments: fix build
Date: Fri, 19 Jan 2024 03:57:30 +0000
Message-ID: <281950.patch.d0ce699c9740@nixpkgs.nixlore.dev>
In-Reply-To: <281950@nixpkgs.nixlore.dev>
References: <281950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281950/commits/d0ce699c9740b5978c4e1a683182b9296c1a9673
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sphinx-comments/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/sphinx-comments/default.nix b/pkgs/development/python-modules/sphinx-comments/default.nix
index 2ffed0c091fb..77f5b79519c1 100644
--- a/pkgs/development/python-modules/sphinx-comments/default.nix
+++ b/pkgs/development/python-modules/sphinx-comments/default.nix
@@ -1,19 +1,22 @@
 { lib
 , buildPythonPackage
 , fetchPypi
+, setuptools
 , sphinx
 }:
 
 buildPythonPackage rec {
   pname = "sphinx-comments";
   version = "0.0.3";
-  format = "pyproject";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
     sha256 = "00170afff27019fad08e421da1ae49c681831fb2759786f07c826e89ac94cf21";
   };
 
+  nativeBuildInputs = [ setuptools ];
+
   propagatedBuildInputs = [ sphinx ];
 
   pythonImportsCheck = [ "sphinx_comments" ];
