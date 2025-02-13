From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 071/100] python3Packages.pydevd: 3.2.3 -> 3.3.0
Date: Thu, 13 Feb 2025 22:06:32 +0000
Message-ID: <381874.patch.befafa5657f7@nixpkgs.nixlore.dev>
In-Reply-To: <381874@nixpkgs.nixlore.dev>
References: <381874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381874/commits/befafa5657f72c064cfb835461e4cc9f35b7670d
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pydevd/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/pydevd/default.nix b/pkgs/development/python-modules/pydevd/default.nix
index 2de0d42c6755..e138896db2d4 100644
--- a/pkgs/development/python-modules/pydevd/default.nix
+++ b/pkgs/development/python-modules/pydevd/default.nix
@@ -17,7 +17,7 @@
 
 buildPythonPackage rec {
   pname = "pydevd";
-  version = "3.2.3";
+  version = "3.3.0";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -26,7 +26,7 @@ buildPythonPackage rec {
     owner = "fabioz";
     repo = "PyDev.Debugger";
     rev = "pydev_debugger_${lib.replaceStrings [ "." ] [ "_" ] version}";
-    hash = "sha256-IJSy6BoQCHNo2YsnrHGXsEaWsLy5dq3jG6Jn4MgpgCg=";
+    hash = "sha256-V5pM0xnMFnpR1oK0purHFCV3wu+4fOmd72kmy7pVeyk=";
   };
 
   postPatch = ''
@@ -79,11 +79,11 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "pydevd" ];
 
-  meta = with lib; {
+  meta = {
     description = "PyDev.Debugger (used in PyDev, PyCharm and VSCode Python)";
     homepage = "https://github.com/fabioz/PyDev.Debugger";
-    license = licenses.epl10;
-    maintainers = with maintainers; [ onny ];
+    license = lib.licenses.epl10;
+    maintainers = with lib.maintainers; [ onny ];
     mainProgram = "pydevd";
   };
 }
