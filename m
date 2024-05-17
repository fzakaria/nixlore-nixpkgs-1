From: "Augustin Trancart" <augustin.trancart@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ifcopenshell: add a passthru.updateScript
Date: Fri, 17 May 2024 07:21:17 +0000
Message-ID: <312381.patch.7e80e03551c8@nixpkgs.nixlore.dev>
In-Reply-To: <312381@nixpkgs.nixlore.dev>
References: <312381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312381/commits/7e80e03551c89b04754aaa5f908c23b6c00166a9
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ifcopenshell/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ifcopenshell/default.nix b/pkgs/development/python-modules/ifcopenshell/default.nix
index a3e48222fb52..0ea5ee75d618 100644
--- a/pkgs/development/python-modules/ifcopenshell/default.nix
+++ b/pkgs/development/python-modules/ifcopenshell/default.nix
@@ -8,6 +8,7 @@
   pytestCheckHook,
   # fetchers
   fetchFromGitHub,
+  gitUpdater,
   # build tools
   cmake,
   swig,
@@ -178,8 +179,11 @@ buildPythonPackage rec {
     popd
   '';
 
-  passthru.tests = {
-    version = testers.testVersion { command = "IfcConvert --version"; };
+  passthru = {
+    updateScript = gitUpdater { rev-prefix = "ifcopenshell-python-"; };
+    tests = {
+      version = testers.testVersion { command = "IfcConvert --version"; };
+    };
   };
 
   meta = with lib; {
