From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] rst2html5: use nixfmt
Date: Thu, 04 Apr 2024 08:50:08 +0000
Message-ID: <301482.patch.f8565279a1c8@nixpkgs.nixlore.dev>
In-Reply-To: <301482@nixpkgs.nixlore.dev>
References: <301482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301482/commits/f8565279a1c8382697809d849d2fc35c8edd0585
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rs/rst2html5/package.nix | 17 +++++++----------
 1 file changed, 7 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/rs/rst2html5/package.nix b/pkgs/by-name/rs/rst2html5/package.nix
index 17e814bfea3a..988484237490 100644
--- a/pkgs/by-name/rs/rst2html5/package.nix
+++ b/pkgs/by-name/rs/rst2html5/package.nix
@@ -1,6 +1,7 @@
-{ lib
-, python3
-, fetchPypi
+{
+  lib,
+  python3,
+  fetchPypi,
 }:
 
 python3.pkgs.buildPythonPackage rec {
@@ -13,9 +14,7 @@ python3.pkgs.buildPythonPackage rec {
     hash = "sha256-MJmYyF+rAo8vywGizNyIbbCvxDmCYueVoC6pxNDzKuk=";
   };
 
-  build-system = with python3.pkgs; [
-    poetry-core
-  ];
+  build-system = with python3.pkgs; [ poetry-core ];
 
   dependencies = with python3.pkgs; [
     beautifulsoup4
@@ -27,11 +26,9 @@ python3.pkgs.buildPythonPackage rec {
   # Tests are not shipped as PyPI releases
   doCheck = false;
 
-  pythonImportsCheck = [
-    "rst2html5"
-  ];
+  pythonImportsCheck = [ "rst2html5" ];
 
-  meta = with lib;{
+  meta = with lib; {
     description = "Converts ReSTructuredText to (X)HTML5";
     homepage = "https://rst2html5.readthedocs.io/";
     license = licenses.mit;
