From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pysyncobj: 0.3.12 -> 0.3.13
Date: Thu, 31 Oct 2024 22:40:13 +0000
Message-ID: <352728.patch.7489e7d689c4@nixpkgs.nixlore.dev>
In-Reply-To: <352728@nixpkgs.nixlore.dev>
References: <352728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352728/commits/7489e7d689c467a2bad2103b0bc0661000c6a319
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/bakwc/PySyncObj/compare/refs/tags/v0.3.12...v0.3.13

Changelog: https://github.com/bakwc/PySyncObj/releases/tag/v0.3.13
---
 .../python-modules/pysyncobj/default.nix          | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/pysyncobj/default.nix b/pkgs/development/python-modules/pysyncobj/default.nix
index 33671fb43314..f12ac02bdb92 100644
--- a/pkgs/development/python-modules/pysyncobj/default.nix
+++ b/pkgs/development/python-modules/pysyncobj/default.nix
@@ -3,22 +3,25 @@
   buildPythonPackage,
   fetchFromGitHub,
   pythonOlder,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "pysyncobj";
-  version = "0.3.12";
-  format = "setuptools";
+  version = "0.3.13";
+  pyproject = true;
 
   disabled = pythonOlder "3.7";
 
   src = fetchFromGitHub {
     owner = "bakwc";
     repo = "PySyncObj";
-    rev = "refs/tags/${version}";
+    rev = "refs/tags/v${version}";
     hash = "sha256-ZWzvvv13g/iypm+MIl5q0Y8ekqzZEY5upSTPk3MFTPI=";
   };
 
+  build-system = [ setuptools ];
+
   # Tests require network features
   doCheck = false;
 
@@ -26,10 +29,10 @@ buildPythonPackage rec {
 
   meta = with lib; {
     description = "Python library for replicating your class";
-    mainProgram = "syncobj_admin";
     homepage = "https://github.com/bakwc/PySyncObj";
-    changelog = "https://github.com/bakwc/PySyncObj/releases/tag/${version}";
-    license = with licenses; [ mit ];
+    changelog = "https://github.com/bakwc/PySyncObj/releases/tag/v${version}";
+    license = licenses.mit;
     maintainers = with maintainers; [ fab ];
+    mainProgram = "syncobj_admin";
   };
 }
