From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pytest-cases: 3.8.6 -> 3.9.1
Date: Fri, 20 Jun 2025 11:50:47 +0000
Message-ID: <418415.patch.16be21b1e4f4@nixpkgs.nixlore.dev>
In-Reply-To: <418415@nixpkgs.nixlore.dev>
References: <418415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418415/commits/16be21b1e4f42809abdcf4714eb34e58690f8cf3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pytest-cases/default.nix           | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-cases/default.nix b/pkgs/development/python-modules/pytest-cases/default.nix
index d74ffcb45d2a..f6fac10aaadf 100644
--- a/pkgs/development/python-modules/pytest-cases/default.nix
+++ b/pkgs/development/python-modules/pytest-cases/default.nix
@@ -4,6 +4,7 @@
   fetchPypi,
   makefun,
   decopatch,
+  packaging,
   pythonOlder,
   pytest,
   setuptools-scm,
@@ -11,24 +12,24 @@
 
 buildPythonPackage rec {
   pname = "pytest-cases";
-  version = "3.8.6";
+  version = "3.9.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
+  disabled = pythonOlder "3.9";
 
   src = fetchPypi {
     pname = "pytest_cases";
     inherit version;
-    hash = "sha256-XCTgqwy2+OgCpGm3llkGozPTuruHRYbrxW9+LL4afEQ=";
+    hash = "sha256-xOGB8bUlyTGjGNSBL6jeZWwsj7d/zPFXHs8Mxf6Of48=";
   };
 
   build-system = [ setuptools-scm ];
 
-  buildInputs = [ pytest ];
-
   dependencies = [
     decopatch
     makefun
+    packaging
+    pytest
   ];
 
   # Tests have dependencies (pytest-harvest, pytest-steps) which
