From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python312Packages.linien-common: fix test
Date: Thu, 12 Sep 2024 14:16:26 +0000
Message-ID: <341388.patch.4c44f40cebf2@nixpkgs.nixlore.dev>
In-Reply-To: <341388@nixpkgs.nixlore.dev>
References: <341388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341388/commits/4c44f40cebf2bdc1149effa62eb0b8b90ab05c96
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/linien-common/tests.nix    | 25 ++++++++++++++++---
 1 file changed, 22 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/linien-common/tests.nix b/pkgs/development/python-modules/linien-common/tests.nix
index 40a69986187c..b95307fce9ac 100644
--- a/pkgs/development/python-modules/linien-common/tests.nix
+++ b/pkgs/development/python-modules/linien-common/tests.nix
@@ -1,26 +1,45 @@
 {
   buildPythonPackage,
-  linien-common,
+  cma,
   linien-client,
+  linien-common,
+  matplotlib,
+  migen,
+  misoc,
+  pytest-plt,
   pytestCheckHook,
 }:
 
 buildPythonPackage {
   pname = "linien-tests";
   inherit (linien-common) version src;
-  format = "other";
   pyproject = false;
 
   dontBuild = true;
   dontInstall = true;
 
   nativeCheckInputs = [
-    linien-common
+    cma
     linien-client
+    linien-common
+    matplotlib
+    migen
+    misoc
+    pytest-plt
     pytestCheckHook
   ];
 
   preCheck = ''
     export HOME=$(mktemp -d)
   '';
+
+  disabledTestPaths = [
+    # require linien-server which is not packaged
+    "tests/test_algorithm_selection.py"
+    "tests/test_approacher.py"
+    "tests/test_optimizer_engines.py"
+    "tests/test_optimizer_utils.py"
+    "tests/test_robust_autolock.py"
+    "tests/test_simple_autolock_cpu.py"
+  ];
 }
