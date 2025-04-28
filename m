From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python312Packages.batchspawner: fix
Date: Mon, 28 Apr 2025 08:38:06 +0000
Message-ID: <402473.patch.5e483b267048@nixpkgs.nixlore.dev>
In-Reply-To: <402473@nixpkgs.nixlore.dev>
References: <402473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402473/commits/5e483b267048dd1ccce657a9e457baa341a3b868
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/batchspawner/default.nix   | 24 +++++++++++++------
 1 file changed, 17 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/batchspawner/default.nix b/pkgs/development/python-modules/batchspawner/default.nix
index d53834e60b18..a4658f9b0694 100644
--- a/pkgs/development/python-modules/batchspawner/default.nix
+++ b/pkgs/development/python-modules/batchspawner/default.nix
@@ -2,11 +2,15 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+
+  # build-system
   setuptools,
-  wheel,
+
+  # dependencies
   jinja2,
   jupyterhub,
-  pythonOlder,
+
+  # tests
   pytest-asyncio,
   pytest-cov-stub,
   pytestCheckHook,
@@ -17,8 +21,6 @@ buildPythonPackage rec {
   version = "1.3.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "jupyterhub";
     repo = "batchspawner";
@@ -26,9 +28,17 @@ buildPythonPackage rec {
     hash = "sha256-Z7kB8b7s11wokTachLI/N+bdUV+FfCRTemL1KYQpzio=";
   };
 
+  # When using pytest-asyncio>=0.24, jupyterhub no longer re-defines the event_loop function in its
+  # conftest.py, so it cannot be imported from there.
+  postPatch = ''
+    substituteInPlace batchspawner/tests/conftest.py \
+      --replace-fail \
+        "from jupyterhub.tests.conftest import db, event_loop  # noqa" \
+        "from jupyterhub.tests.conftest import db"
+  '';
+
   build-system = [
     setuptools
-    wheel
   ];
 
   dependencies = [
@@ -44,12 +54,12 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "batchspawner" ];
 
-  meta = with lib; {
+  meta = {
     description = "Spawner for Jupyterhub to spawn notebooks using batch resource managers";
     mainProgram = "batchspawner-singleuser";
     homepage = "https://github.com/jupyterhub/batchspawner";
     changelog = "https://github.com/jupyterhub/batchspawner/blob/v${version}/CHANGELOG.md";
-    license = licenses.bsd3;
+    license = lib.licenses.bsd3;
     maintainers = [ ];
   };
 }
