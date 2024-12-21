From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pycatch22: fix build
Date: Sat, 21 Dec 2024 12:46:35 +0000
Message-ID: <367091.patch.ee2c91fe8ee8@nixpkgs.nixlore.dev>
In-Reply-To: <367091@nixpkgs.nixlore.dev>
References: <367091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367091/commits/ee2c91fe8ee81502f3424dddcd720252f43a52c1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2eee557cb4b2b3a2b03bcbb8434d1c6c33ae24a4)
---
 .../python-modules/pycatch22/default.nix      | 26 ++++++++-----------
 1 file changed, 11 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/python-modules/pycatch22/default.nix b/pkgs/development/python-modules/pycatch22/default.nix
index 69b218ec66b0..70b91224b54e 100644
--- a/pkgs/development/python-modules/pycatch22/default.nix
+++ b/pkgs/development/python-modules/pycatch22/default.nix
@@ -5,6 +5,8 @@
   setuptools,
   pandas,
   pythonOlder,
+  numpy,
+  pytestCheckHook,
 }:
 
 buildPythonPackage rec {
@@ -17,31 +19,25 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "DynamicsAndNeuralSystems";
     repo = "pycatch22";
-    rev = "refs/tags/v${version}";
+    tag = "v${version}";
     hash = "sha256-NvZrjOdC6rV4hwCuGcc2Br/VDhLwZcYpfnNvQpqU134=";
   };
 
   nativeBuildInputs = [ setuptools ];
 
-  nativeCheckInputs = [ pandas ];
-
-  # This packages does not have real tests
-  # But we can run this file as smoketest
-  checkPhase = ''
-    runHook preCheck
-
-    python tests/testing.py
-
-    runHook postCheck
-  '';
+  nativeCheckInputs = [
+    pandas
+    numpy
+    pytestCheckHook
+  ];
 
   pythonImportsCheck = [ "pycatch22" ];
 
-  meta = with lib; {
+  meta = {
     description = "Python implementation of catch22";
     homepage = "https://github.com/DynamicsAndNeuralSystems/pycatch22";
     changelog = "https://github.com/DynamicsAndNeuralSystems/pycatch22/releases/tag/v${version}";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ mbalatsko ];
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ mbalatsko ];
   };
 }
