From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/66] python312Packages.pysuez: 0.2.0 -> 0.2.2
Date: Wed, 06 Nov 2024 22:19:30 +0000
Message-ID: <354094.patch.9fe18a87243e@nixpkgs.nixlore.dev>
In-Reply-To: <354094@nixpkgs.nixlore.dev>
References: <354094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354094/commits/9fe18a87243e20b0e25902d73855583d4bc0f4f1
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes to the pySuezV2 (pypi name) fork.
---
 .../python-modules/pysuez/default.nix         | 21 +++++++------------
 1 file changed, 8 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/pysuez/default.nix b/pkgs/development/python-modules/pysuez/default.nix
index e78c7f36d81e..8c04887f758c 100644
--- a/pkgs/development/python-modules/pysuez/default.nix
+++ b/pkgs/development/python-modules/pysuez/default.nix
@@ -10,26 +10,21 @@
 
 buildPythonPackage rec {
   pname = "pysuez";
-  version = "0.2.0";
+  version = "0.2.2";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
 
   src = fetchFromGitHub {
-    owner = "ooii";
+    owner = "jb101010-2";
     repo = "pySuez";
-    rev = "refs/tags/v${version}";
-    hash = "sha256-Xgd0E/oFO2yyytBjuwr1vDJfKWC0Iw8P6GStCuCni/g=";
+    rev = "refs/tags/${version}";
+    hash = "sha256-+pLknJDF0SsC6OsmP64D/yZeu0sGNtKo8EBGlDewBug=";
   };
 
-  postPatch = ''
-    substituteInPlace setup.py \
-      --replace ", 'datetime'" ""
-  '';
+  build-system = [ setuptools ];
 
-  nativeBuildInputs = [ setuptools ];
-
-  propagatedBuildInputs = [
+  dependencies = [
     regex
     requests
   ];
@@ -42,8 +37,8 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Module to get water consumption data from Suez";
     mainProgram = "pysuez";
-    homepage = "https://github.com/ooii/pySuez";
-    changelog = "https://github.com/ooii/pySuez/releases/tag/v${version}";
+    homepage = "https://github.com/jb101010-2/pySuez";
+    changelog = "https://github.com/jb101010-2/pySuez/releases/tag/v${version}";
     license = licenses.asl20;
     maintainers = with maintainers; [ fab ];
   };
