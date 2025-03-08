From: =?utf-8?q?Lo=C3=AFc_Reynier?= <loic@loicreynier.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.myst-parser: 4.0.0 -> 4.0.1
Date: Sat, 08 Mar 2025 13:34:59 +0000
Message-ID: <388211.patch.61b6c40a1351@nixpkgs.nixlore.dev>
In-Reply-To: <388211@nixpkgs.nixlore.dev>
References: <388211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388211/commits/61b6c40a13510346dd3972eb83fbc569ab9b09b1
X-GitHub-Login: loicreynier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/myst-parser/default.nix          | 13 ++-----------
 1 file changed, 2 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/myst-parser/default.nix b/pkgs/development/python-modules/myst-parser/default.nix
index 681a73f05723..068c7902f714 100644
--- a/pkgs/development/python-modules/myst-parser/default.nix
+++ b/pkgs/development/python-modules/myst-parser/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  fetchpatch2,
   flit-core,
   pythonOlder,
   defusedxml,
@@ -21,7 +20,7 @@
 }:
 buildPythonPackage rec {
   pname = "myst-parser";
-  version = "4.0.0";
+  version = "4.0.1";
   format = "pyproject";
 
   disabled = pythonOlder "3.10";
@@ -30,17 +29,9 @@ buildPythonPackage rec {
     owner = "executablebooks";
     repo = pname;
     tag = "v${version}";
-    hash = "sha256-QbFENC/Msc4pkEOPdDztjyl+2TXtAbMTHPJNAsUB978=";
+    hash = "sha256-/Prauz4zuJY39EK2BmgBbH1uwjF4K38e5X5hPYwRBl0=";
   };
 
-  patches = [
-    (fetchpatch2 {
-      # Sphinx 8.1 compat
-      url = "https://github.com/executablebooks/MyST-Parser/commit/9fe724ebf1d02fd979632d82387f802c91e0d6f6.patch";
-      hash = "sha256-KkAV9tP+dFax9KuxqkhqNlGWx6wSO6M2dWpah+GYG0E=";
-    })
-  ];
-
   build-system = [ flit-core ];
 
   dependencies = [
