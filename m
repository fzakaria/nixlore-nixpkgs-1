From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python312Packages.fabric: update check dependencies
Date: Sun, 20 Oct 2024 17:07:23 +0000
Message-ID: <350059.patch.5ff9a53b08eb@nixpkgs.nixlore.dev>
In-Reply-To: <350059@nixpkgs.nixlore.dev>
References: <350059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350059/commits/5ff9a53b08eb34111315d0c0a3735f0d34d36d18
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems we're still not able to use them, though :(
---
 .../python-modules/fabric/default.nix           | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/fabric/default.nix b/pkgs/development/python-modules/fabric/default.nix
index 9ecbffaea457..e066b28f9652 100644
--- a/pkgs/development/python-modules/fabric/default.nix
+++ b/pkgs/development/python-modules/fabric/default.nix
@@ -2,13 +2,15 @@
   lib,
   buildPythonPackage,
   fetchPypi,
-  cryptography,
   decorator,
+  deprecated,
+  icecream,
+  invocations,
   invoke,
-  mock,
   paramiko,
   pynacl,
   pypaInstallHook,
+  pytest-cov,
   pytest-relaxed,
   pytestCheckHook,
   setuptoolsBuildHook,
@@ -30,23 +32,22 @@ buildPythonPackage rec {
   ];
 
   dependencies = [
-    cryptography
     decorator
+    deprecated
     invoke
     paramiko
     pynacl
   ];
 
   nativeCheckInputs = [
-    mock
+    icecream
+    invocations
+    pytest-cov
     pytest-relaxed
     pytestCheckHook
   ];
 
-  # ==================================== ERRORS ====================================
-  # ________________________ ERROR collecting test session _________________________
-  # Direct construction of SpecModule has been deprecated, please use SpecModule.from_parent
-  # See https://docs.pytest.org/en/stable/deprecations.html#node-construction-changed-to-node-from-parent for more details.
+  # distutils.errors.DistutilsArgError: no commands supplied
   doCheck = false;
 
   pythonImportsCheck = [ "fabric" ];
