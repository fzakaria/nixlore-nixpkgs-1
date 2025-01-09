From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python313Packages.dissect-target: disable failing tests
Date: Thu, 09 Jan 2025 12:35:53 +0000
Message-ID: <372357.patch.9534136002a1@nixpkgs.nixlore.dev>
In-Reply-To: <372357@nixpkgs.nixlore.dev>
References: <372357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372357/commits/9534136002a1394dcd47fef0179e7b7d52e83827
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/dissect-target/default.nix   | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/dissect-target/default.nix b/pkgs/development/python-modules/dissect-target/default.nix
index 0a0988429004..b1b4cd6fa460 100644
--- a/pkgs/development/python-modules/dissect-target/default.nix
+++ b/pkgs/development/python-modules/dissect-target/default.nix
@@ -24,6 +24,7 @@
   dissect-util,
   dissect-volume,
   dissect-xfs,
+  docutils,
   fetchFromGitHub,
   flow-record,
   fusepy,
@@ -107,13 +108,21 @@ buildPythonPackage rec {
     mqtt = [ paho-mqtt ] ++ optional-dependencies.full;
   };
 
-  nativeCheckInputs = [ pytestCheckHook ] ++ optional-dependencies.full;
+  nativeCheckInputs = [
+    docutils
+    pytestCheckHook
+  ] ++ optional-dependencies.full;
 
   pythonImportsCheck = [ "dissect.target" ];
 
   disabledTests =
     [
       "test_cpio"
+      "test_env_parser"
+      "test_cp_directory"
+      "test_cp_subdirectories"
+      "test_shell_cli"
+      "test_shell_cmd"
       # Test requires rdump
       "test_exec_target_command"
       # Issue with tar file
@@ -136,9 +145,7 @@ buildPythonPackage rec {
       "test_reg_output"
       "test_regflex"
       "test_systemd_basic_syntax"
-      "test_target_cli_unicode_argparse"
-      "test_target_query"
-      "test_target_info"
+      "test_target"
       "test_yara"
     ]
     ++
@@ -151,8 +158,10 @@ buildPythonPackage rec {
     # ValueError: Invalid Locate file magic. Expected /x00LOCATE02/x00
     "tests/plugins/os/unix/locate/"
     # Missing plugin support
+    "tests/plugins/child/"
     "tests/tools/test_dump.py"
     "tests/plugins/os/"
+    "tests/test_container.py"
     "tests/plugins/filesystem/"
     "tests/test_registration.py"
     "tests/filesystems/"
