From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python311Packages.cherrypy: 18.8.0 -> 18.9.0
Date: Sat, 24 Feb 2024 15:26:03 +0000
Message-ID: <291170.patch.3a56a640c832@nixpkgs.nixlore.dev>
In-Reply-To: <291170@nixpkgs.nixlore.dev>
References: <291170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291170/commits/3a56a640c83227a94a5b3c2b0b33ffde3e3fafa6
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/cherrypy/cherrypy/blob/v18.9.0/CHANGES.rst
---
 pkgs/development/python-modules/cherrypy/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cherrypy/default.nix b/pkgs/development/python-modules/cherrypy/default.nix
index c653533f60d3..d68fcf565984 100644
--- a/pkgs/development/python-modules/cherrypy/default.nix
+++ b/pkgs/development/python-modules/cherrypy/default.nix
@@ -25,7 +25,7 @@
 
 buildPythonPackage rec {
   pname = "cherrypy";
-  version = "18.8.0";
+  version = "18.9.0";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -33,10 +33,12 @@ buildPythonPackage rec {
   src = fetchPypi {
     pname = "CherryPy";
     inherit version;
-    hash = "sha256-m0jPuoovFtW2QZzGV+bVHbAFujXF44JORyi7A7vH75s=";
+    hash = "sha256-awbBkc5xqGRh8wVyoatX/8CfQxQ7qOQsEDx7M0ciDrE=";
   };
 
   postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail '"setuptools_scm_git_archive >= 1.1",' ""
     # Disable doctest plugin because times out
     substituteInPlace pytest.ini \
       --replace-fail "--doctest-modules" "-vvv" \
