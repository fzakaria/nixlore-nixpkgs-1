From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python312Packages.pytapo: refactor
Date: Tue, 14 May 2024 05:18:55 +0000
Message-ID: <311563.patch.244a8de7ffd4@nixpkgs.nixlore.dev>
In-Reply-To: <311563@nixpkgs.nixlore.dev>
References: <311563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311563/commits/244a8de7ffd408082c9891c055d9c038899754d7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pytapo/default.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pytapo/default.nix b/pkgs/development/python-modules/pytapo/default.nix
index 2b5d64660b19..9de41fe5112b 100644
--- a/pkgs/development/python-modules/pytapo/default.nix
+++ b/pkgs/development/python-modules/pytapo/default.nix
@@ -2,18 +2,17 @@
 , buildPythonPackage
 , fetchPypi
 , pythonOlder
-
-# propagates
 , pycryptodome
 , requests
 , rtp
 , urllib3
+, setuptools
 }:
 
 buildPythonPackage rec {
   pname = "pytapo";
   version = "3.3.21";
-  format = "setuptools";
+  pyproject = true;
 
   disabled = pythonOlder "3.7";
 
@@ -22,7 +21,11 @@ buildPythonPackage rec {
     hash = "sha256-rc9XhV99vzgoUF5ERFmJHHB9GMwq5Y44CJKg+g5tjOo=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
     pycryptodome
     requests
     rtp
