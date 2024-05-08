From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python312Packages.fuzzytm: refactor
Date: Wed, 08 May 2024 18:33:06 +0000
Message-ID: <310174.patch.a381bb051228@nixpkgs.nixlore.dev>
In-Reply-To: <310174@nixpkgs.nixlore.dev>
References: <310174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310174/commits/a381bb051228a38f28e18282695bb69c7ddad232
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fuzzytm/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/fuzzytm/default.nix b/pkgs/development/python-modules/fuzzytm/default.nix
index 7f0ac6c5df92..4a7d8ddbd930 100644
--- a/pkgs/development/python-modules/fuzzytm/default.nix
+++ b/pkgs/development/python-modules/fuzzytm/default.nix
@@ -5,6 +5,7 @@
 , numpy
 , pandas
 , pyfume
+, setuptools
 , scipy
 , pythonOlder
 }:
@@ -12,7 +13,7 @@
 buildPythonPackage rec {
   pname = "fuzzytm";
   version = "2.0.9";
-  format = "setuptools";
+  pyproject = true;
 
   disabled = pythonOlder "3.7";
 
@@ -22,7 +23,11 @@ buildPythonPackage rec {
     hash = "sha256-z0ESYtB7BqssxIHlrd0F+/qapOM1nrDi3Zih5SvgDGY=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
     gensim
     numpy
     pandas
