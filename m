From: =?utf-8?q?Oliv=C3=A9r_Falvai?= <ofalvai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.ansible-compat: 25.0.0 -> 25.1.1
Date: Sun, 02 Feb 2025 12:15:20 +0000
Message-ID: <378795.patch.f40e76ea6b06@nixpkgs.nixlore.dev>
In-Reply-To: <378795@nixpkgs.nixlore.dev>
References: <378795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378795/commits/f40e76ea6b06b93c36e4799671f62bfa67635fa5
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes a test failure that 25.0.0 introduced
---
 .../python-modules/ansible-compat/default.nix         | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ansible-compat/default.nix b/pkgs/development/python-modules/ansible-compat/default.nix
index c35d692ec064..9662853c3cbe 100644
--- a/pkgs/development/python-modules/ansible-compat/default.nix
+++ b/pkgs/development/python-modules/ansible-compat/default.nix
@@ -16,19 +16,20 @@
   ansible-core,
   flaky,
   pytest-mock,
+  pytest-instafail,
   pytestCheckHook,
 }:
 
 buildPythonPackage rec {
   pname = "ansible-compat";
-  version = "25.0.0";
+  version = "25.1.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ansible";
     repo = "ansible-compat";
     tag = "v${version}";
-    hash = "sha256-9ETe9LiisPOaRxfwqj3O5iXljoIABkku4DXVaIerlkA=";
+    hash = "sha256-uchju9ZxmoqZX3xlAC9lXc+DPpbG71xq1mIHwtaiB9c=";
   };
 
   build-system = [
@@ -51,11 +52,13 @@ buildPythonPackage rec {
     ansible-core
     flaky
     pytest-mock
+    pytest-instafail
     pytestCheckHook
   ];
 
   disabledTests = [
     # require network
+    "test_install_collection"
     "test_install_collection_from_disk"
     "test_install_collection_git"
     "test_load_plugins"
@@ -64,9 +67,13 @@ buildPythonPackage rec {
     "test_prerun_reqs_v2"
     "test_require_collection_install"
     "test_require_collection_no_cache_dir"
+    "test_require_collection_preexisting_broken"
+    "test_require_collection_not_isolated"
     "test_runtime_has_playbook"
     "test_runtime_plugins"
+    "test_runtime_example"
     "test_scan_sys_path"
+    "test_upgrade_collection"
   ];
 
   pythonImportsCheck = [ "ansible_compat" ];
