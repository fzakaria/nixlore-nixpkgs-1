From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.ansible-compat: 25.1.2 -> 25.1.5
Date: Mon, 14 Apr 2025 22:58:42 +0000
Message-ID: <398705.patch.c96f661c08b7@nixpkgs.nixlore.dev>
In-Reply-To: <398705@nixpkgs.nixlore.dev>
References: <398705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398705/commits/c96f661c08b7d35cf5b681c019183d8ba9b2ee8e
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ansible-compat/default.nix  | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/ansible-compat/default.nix b/pkgs/development/python-modules/ansible-compat/default.nix
index 4098fa11b845..6f8f79c5fe2f 100644
--- a/pkgs/development/python-modules/ansible-compat/default.nix
+++ b/pkgs/development/python-modules/ansible-compat/default.nix
@@ -18,18 +18,19 @@
   pytest-mock,
   pytest-instafail,
   pytestCheckHook,
+  writableTmpDirAsHomeHook,
 }:
 
 buildPythonPackage rec {
   pname = "ansible-compat";
-  version = "25.1.2";
+  version = "25.1.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ansible";
     repo = "ansible-compat";
     tag = "v${version}";
-    hash = "sha256-AElonUB2zXB3ZcRTwuaYpEQJYHtPw2lD3tBNMEqwuKo=";
+    hash = "sha256-fc+PXw9sT+CQFwcajuJC1IcAECbNiklzVTGFsZWUJGY=";
   };
 
   build-system = [
@@ -42,20 +43,20 @@ buildPythonPackage rec {
     subprocess-tee
   ];
 
-  preCheck = ''
-    export HOME=$(mktemp -d)
-    substituteInPlace test/test_runtime.py \
-      --replace-fail "printenv" "${lib.getExe' coreutils "printenv"}"
-  '';
-
   nativeCheckInputs = [
     ansible-core
     flaky
     pytest-mock
     pytest-instafail
     pytestCheckHook
+    writableTmpDirAsHomeHook
   ];
 
+  preCheck = ''
+    substituteInPlace test/test_runtime.py \
+      --replace-fail "printenv" "${lib.getExe' coreutils "printenv"}"
+  '';
+
   disabledTests = [
     # require network
     "test_install_collection"
@@ -74,6 +75,7 @@ buildPythonPackage rec {
     "test_runtime_example"
     "test_scan_sys_path"
     "test_upgrade_collection"
+    "test_ro_venv"
   ];
 
   pythonImportsCheck = [ "ansible_compat" ];
