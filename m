From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python312Packages.language-data: 1.0.1 -> 1.2.0
Date: Sun, 12 May 2024 14:12:15 +0000
Message-ID: <311075.patch.aa01c7a453c0@nixpkgs.nixlore.dev>
In-Reply-To: <311075@nixpkgs.nixlore.dev>
References: <311075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311075/commits/aa01c7a453c00a3647a0bb72e2f5365556dbbf0f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/georgkrause/language_data/compare/refs/tags/v1.0.1...v1.2.0

Changelog: https://github.com/georgkrause/language_data/releases/tag/v1.2.0
---
 .../python-modules/language-data/default.nix  | 26 ++++++++-----------
 1 file changed, 11 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/python-modules/language-data/default.nix b/pkgs/development/python-modules/language-data/default.nix
index 3a051afba1d8..da1a35456152 100644
--- a/pkgs/development/python-modules/language-data/default.nix
+++ b/pkgs/development/python-modules/language-data/default.nix
@@ -3,41 +3,37 @@
   buildPythonPackage,
   fetchFromGitHub,
   marisa-trie,
-  poetry-core,
   pythonOlder,
-  setuptools,
+  setuptools-scm,
 }:
 
 buildPythonPackage rec {
   pname = "language-data";
-  version = "1.0.1";
+  version = "1.2.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
+  disabled = pythonOlder "3.8";
 
   src = fetchFromGitHub {
-    owner = "rspeer";
+    owner = "georgkrause";
     repo = "language_data";
     rev = "refs/tags/v${version}";
-    hash = "sha256-51TUVHXPHG6ofbnxI6+o5lrtr+QCIpGKu+OjDK3l7Mc=";
+    hash = "sha256-TVWyDEDI6NBioc8DqhXzpLS22EFKsZ/nan2vfgFsieQ=";
   };
 
-  build-system = [
-    poetry-core
-    setuptools
-  ];
+  build-system = [ setuptools-scm ];
 
   dependencies = [ marisa-trie ];
 
-  # Module has no tests
-  doCheck = false;
-
   pythonImportsCheck = [ "language_data" ];
 
+  # No unittests
+  doCheck = false;
+
   meta = with lib; {
     description = "Supplement module for langcodes";
-    homepage = "https://github.com/rspeer/language_data";
-    changelog = "https://github.com/rspeer/language_data/releases/tag/v${version}";
+    homepage = "https://github.com/georgkrause/language_data";
+    changelog = "https://github.com/georgkrause/language_data/releases/tag/v${version}";
     license = licenses.mit;
     maintainers = with maintainers; [ fab ];
   };
