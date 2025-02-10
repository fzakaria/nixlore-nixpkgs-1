From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] python313Packages.htmlmin: mark broken on python 3.13
Date: Mon, 10 Feb 2025 14:15:56 +0000
Message-ID: <380908.patch.4f4a5b83d7eb@nixpkgs.nixlore.dev>
In-Reply-To: <380908@nixpkgs.nixlore.dev>
References: <380908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380908/commits/4f4a5b83d7eb1c242a0cbb9b16d8b1a2ba4ad36f
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/htmlmin/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/htmlmin/default.nix b/pkgs/development/python-modules/htmlmin/default.nix
index fd19103e41ac..be5f6c485cfa 100644
--- a/pkgs/development/python-modules/htmlmin/default.nix
+++ b/pkgs/development/python-modules/htmlmin/default.nix
@@ -2,12 +2,14 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  pythonAtLeast,
 }:
 
 buildPythonPackage rec {
   pname = "htmlmin";
   version = "0.1.12";
   format = "setuptools";
+
   src = fetchPypi {
     inherit pname version;
     sha256 = "50c1ef4630374a5d723900096a961cff426dff46b48f34d194a81bbe14eca178";
@@ -22,5 +24,6 @@ buildPythonPackage rec {
     homepage = "https://pypi.python.org/pypi/htmlmin";
     license = licenses.bsd3;
     maintainers = [ ];
+    broken = pythonAtLeast "3.13"; # requires removed cgi module
   };
 }
