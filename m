From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.clevercsv: 0.8.2 -> 0.8.3
Date: Mon, 23 Dec 2024 01:31:26 +0000
Message-ID: <367511.patch.3eb28e80ce44@nixpkgs.nixlore.dev>
In-Reply-To: <367511@nixpkgs.nixlore.dev>
References: <367511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367511/commits/3eb28e80ce44e74f2d5cec49308b0c5eda88df05
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/alan-turing-institute/CleverCSV/blob/refs/tags/v0.8.3/CHANGELOG.md
---
 .../python-modules/clevercsv/default.nix          | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/clevercsv/default.nix b/pkgs/development/python-modules/clevercsv/default.nix
index 91372bca1be7..e7308e453034 100644
--- a/pkgs/development/python-modules/clevercsv/default.nix
+++ b/pkgs/development/python-modules/clevercsv/default.nix
@@ -3,7 +3,10 @@
   buildPythonPackage,
   fetchFromGitHub,
 
-  # propagates
+  # build-system
+  setuptools,
+
+  # dependencies
   chardet,
   regex,
   packaging,
@@ -21,17 +24,19 @@
 
 buildPythonPackage rec {
   pname = "clevercsv";
-  version = "0.8.2";
-  format = "setuptools";
+  version = "0.8.3";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "alan-turing-institute";
     repo = "CleverCSV";
     rev = "refs/tags/v${version}";
-    hash = "sha256-yyPUNFDq9W5OW1muHtQ10QgAHhXI8w7CY77fsWhIy0k=";
+    hash = "sha256-T4eYTr3+MUr1fPWE490v1m8THdZrBUP4wODftjpvnLQ=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     chardet
     regex
     packaging
