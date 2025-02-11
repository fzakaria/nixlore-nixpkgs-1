From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.pyvera: refactor
Date: Tue, 11 Feb 2025 09:19:48 +0000
Message-ID: <381112.patch.a5d219cf850e@nixpkgs.nixlore.dev>
In-Reply-To: <381112@nixpkgs.nixlore.dev>
References: <381112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381112/commits/a5d219cf850e2e844480855b037ab086c425fc08
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyvera/default.nix | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/pyvera/default.nix b/pkgs/development/python-modules/pyvera/default.nix
index e9dc1888a5cb..bdcef9663071 100644
--- a/pkgs/development/python-modules/pyvera/default.nix
+++ b/pkgs/development/python-modules/pyvera/default.nix
@@ -8,24 +8,27 @@
   pytest-timeout,
   responses,
   pytestCheckHook,
+  pythonOlder,
   requests,
 }:
 
 buildPythonPackage rec {
   pname = "pyvera";
   version = "0.3.16";
-  format = "pyproject";
+  pyproject = true;
+
+  disabled = pythonOlder "3.11";
 
   src = fetchFromGitHub {
     owner = "pavoni";
-    repo = pname;
+    repo = "pyvera";
     tag = version;
     hash = "sha256-WLzVOQEykST2BsVRHmcBhrsd/am0jI/f7D0PmpCTbdQ=";
   };
 
-  nativeBuildInputs = [ poetry-core ];
+  build-system = [ poetry-core ];
 
-  propagatedBuildInputs = [ requests ];
+  dependencies = [ requests ];
 
   nativeCheckInputs = [
     pytest-asyncio
@@ -40,7 +43,8 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Python library to control devices via the Vera hub";
     homepage = "https://github.com/pavoni/pyvera";
-    license = with licenses; [ gpl2Only ];
+    changelog = "https://github.com/maximvelichko/pyvera/releases/tag/${version}";
+    license = licenses.gpl2Only;
     maintainers = with maintainers; [ fab ];
   };
 }
