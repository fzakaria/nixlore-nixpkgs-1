From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] python313Packages.jfx-bridge: refactor
Date: Mon, 30 Dec 2024 05:26:48 +0000
Message-ID: <369305.patch.38b3aba4b145@nixpkgs.nixlore.dev>
In-Reply-To: <369305@nixpkgs.nixlore.dev>
References: <369305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369305/commits/38b3aba4b14595bd8d5540be65873fe9771fb912
X-GitHub-Login: spencerpogo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/jfx-bridge/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/jfx-bridge/default.nix b/pkgs/development/python-modules/jfx-bridge/default.nix
index b2a5253bd149..2c261be4b96a 100644
--- a/pkgs/development/python-modules/jfx-bridge/default.nix
+++ b/pkgs/development/python-modules/jfx-bridge/default.nix
@@ -3,8 +3,8 @@
   buildPythonPackage,
   fetchFromGitHub,
   pytestCheckHook,
+  python,
   setuptools,
-  wheel,
 }:
 
 buildPythonPackage rec {
@@ -20,16 +20,17 @@ buildPythonPackage rec {
   };
 
   patches = [ ./no-invoke-git.patch ];
+
   postPatch = ''
     substituteInPlace ./setup.py --subst-var-by version ${version}
   '';
 
   build-system = [ setuptools ];
 
-  doCheck = true;
   nativeCheckInputs = [ pytestCheckHook ];
+
   preCheck = ''
-    python test_bridge_server.py &
+    ${python.interpreter} test_bridge_server.py &
   '';
 
   disabledTests = [
@@ -42,8 +43,9 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "jfx_bridge" ];
 
   meta = {
-    description = "Base Python2/3 RPC bridge used for ghidra_bridge";
+    description = "Base Python RPC bridge used for ghidra_bridge";
     homepage = "https://github.com/justfoxing/jfx_bridge";
+    changelog = "https://github.com/justfoxing/jfx_bridge/releases/tag/${src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ scoder12 ];
   };
