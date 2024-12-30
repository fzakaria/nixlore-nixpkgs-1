From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] python313Packages.ghidra-bridge: refactor
Date: Mon, 30 Dec 2024 05:26:49 +0000
Message-ID: <369305.patch.f8f303279a6d@nixpkgs.nixlore.dev>
In-Reply-To: <369305@nixpkgs.nixlore.dev>
References: <369305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369305/commits/f8f303279a6de8f9570fe0eb32cdff9cf4297330
X-GitHub-Login: spencerpogo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ghidra-bridge/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ghidra-bridge/default.nix b/pkgs/development/python-modules/ghidra-bridge/default.nix
index 22683a46f6fc..2c50519da9bd 100644
--- a/pkgs/development/python-modules/ghidra-bridge/default.nix
+++ b/pkgs/development/python-modules/ghidra-bridge/default.nix
@@ -4,7 +4,6 @@
   fetchFromGitHub,
   jfx-bridge,
   setuptools,
-  wheel,
 }:
 
 buildPythonPackage rec {
@@ -20,6 +19,7 @@ buildPythonPackage rec {
   };
 
   patches = [ ./no-invoke-git.patch ];
+
   postPatch = ''
     substituteInPlace ./setup.py --subst-var-by version ${version}
   '';
@@ -28,11 +28,15 @@ buildPythonPackage rec {
 
   dependencies = [ jfx-bridge ];
 
+  # Tests require a running server instance
+  doCheck = false;
+
   pythonImportsCheck = [ "ghidra_bridge" ];
 
   meta = {
-    description = "Python 3 bridge to Ghidra's Python scripting";
+    description = "Python bridge to Ghidra's Python scripting";
     homepage = "https://github.com/justfoxing/ghidra_bridge";
+    changelog = "https://github.com/justfoxing/ghidra_bridge/releases/tag/${src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ scoder12 ];
   };
