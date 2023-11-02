From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python311Packages.sphinxcontrib_newsfeed: fix build
Date: Thu, 02 Nov 2023 02:29:31 +0000
Message-ID: <264924.patch.c1a3a829f9e7@nixpkgs.nixlore.dev>
In-Reply-To: <264924@nixpkgs.nixlore.dev>
References: <264924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264924/commits/c1a3a829f9e732d6ab5b2a01c8c88a038a10fbde
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../sphinxcontrib_newsfeed/default.nix            | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/sphinxcontrib_newsfeed/default.nix b/pkgs/development/python-modules/sphinxcontrib_newsfeed/default.nix
index a298025f8ba3..694cbe77baca 100644
--- a/pkgs/development/python-modules/sphinxcontrib_newsfeed/default.nix
+++ b/pkgs/development/python-modules/sphinxcontrib_newsfeed/default.nix
@@ -1,6 +1,8 @@
 { lib
 , buildPythonPackage
 , fetchPypi
+, setuptools
+, docutils
 , sphinx
 }:
 
@@ -8,12 +10,23 @@ buildPythonPackage rec {
   pname = "sphinxcontrib-newsfeed";
   version = "0.1.4";
 
+  pyproject = true;
+
   src = fetchPypi {
     inherit pname version;
     sha256 = "1d7gam3mn8v4in4p16yn3v10vps7nnaz6ilw99j4klij39dqd37p";
   };
 
-  propagatedBuildInputs = [ sphinx ];
+  nativeBuildInputs = [
+    setuptools
+  ];
+
+  propagatedBuildInputs = [
+    docutils
+    sphinx
+  ];
+
+  pythonImportsCheck = [ "sphinxcontrib.newsfeed" ];
 
   meta = with lib; {
     description = "Extension for adding a simple Blog, News or Announcements section to a Sphinx website";
