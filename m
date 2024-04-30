From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.pyotgw: 2.1.3 -> 2.2.0
Date: Tue, 30 Apr 2024 08:13:14 +0000
Message-ID: <307942.patch.53e88a76315c@nixpkgs.nixlore.dev>
In-Reply-To: <307942@nixpkgs.nixlore.dev>
References: <307942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307942/commits/53e88a76315ccb2d21543cbde77e7c326312dfc2
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mvn23/pyotgw/compare/refs/tags/2.1.3...2.2.0

Changelog: https://github.com/mvn23/pyotgw/blob/2.2.0/CHANGELOG.md
---
 .../python-modules/pyotgw/default.nix          | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/pyotgw/default.nix b/pkgs/development/python-modules/pyotgw/default.nix
index 71ef391cb49f..576490e07f56 100644
--- a/pkgs/development/python-modules/pyotgw/default.nix
+++ b/pkgs/development/python-modules/pyotgw/default.nix
@@ -2,27 +2,33 @@
 , buildPythonPackage
 , fetchFromGitHub
 , pyserial-asyncio
+, pyserial-asyncio-fast
 , pytest-asyncio
 , pytestCheckHook
 , pythonOlder
+, setuptools
 }:
 
 buildPythonPackage rec {
   pname = "pyotgw";
-  version = "2.1.3";
-  format = "setuptools";
+  version = "2.2.0";
+  pyproject = true;
 
   disabled = pythonOlder "3.8";
 
   src = fetchFromGitHub {
     owner = "mvn23";
-    repo = pname;
+    repo = "pyotgw";
     rev = "refs/tags/${version}";
-    hash = "sha256-XIwBGjvIulKLmYZIorKIJwoHTNOIYYX8US2Na8MZ2LA=";
+    hash = "sha256-SowM+glni1PGkM87JT9+QWTD4Tu9XmsfXg99GZzSCJM=";
   };
 
-  propagatedBuildInputs = [
-    pyserial-asyncio
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    pyserial-asyncio-fast
   ];
 
   nativeCheckInputs = [
