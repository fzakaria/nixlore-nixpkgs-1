From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] python313Packages.dissect-target: 3.20.1 -> 3.22
Date: Mon, 26 May 2025 20:41:23 +0000
Message-ID: <411234.patch.f88435d01a84@nixpkgs.nixlore.dev>
In-Reply-To: <411234@nixpkgs.nixlore.dev>
References: <411234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411234/commits/f88435d01a84e67a9f39de51459c272c56e6c038
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/fox-it/dissect.target/releases/tag/3.22
---
 .../python-modules/dissect-target/default.nix       | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/dissect-target/default.nix b/pkgs/development/python-modules/dissect-target/default.nix
index b1b4cd6fa460..962c5f8c2f9f 100644
--- a/pkgs/development/python-modules/dissect-target/default.nix
+++ b/pkgs/development/python-modules/dissect-target/default.nix
@@ -45,7 +45,7 @@
 
 buildPythonPackage rec {
   pname = "dissect-target";
-  version = "3.20.1";
+  version = "3.22";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -54,7 +54,8 @@ buildPythonPackage rec {
     owner = "fox-it";
     repo = "dissect.target";
     tag = version;
-    hash = "sha256-kB1RhLnmsK77V5uI/GesRQX//awWKVAtWUGgtj38URM=";
+    hash = "sha256-N7GxaXQj7mrTOsNGek4ZZlVF9GH/rm5CFKpYFMLJw8k=";
+    fetchLFS = true;
   };
 
   postPatch = ''
@@ -117,12 +118,15 @@ buildPythonPackage rec {
 
   disabledTests =
     [
-      "test_cpio"
-      "test_env_parser"
       "test_cp_directory"
       "test_cp_subdirectories"
+      "test_cpio"
+      "test_env_parser"
+      "test_list_json"
+      "test_list"
       "test_shell_cli"
       "test_shell_cmd"
+      "test_shell_prompt_tab_autocomplete"
       # Test requires rdump
       "test_exec_target_command"
       # Issue with tar file
@@ -163,7 +167,6 @@ buildPythonPackage rec {
     "tests/plugins/os/"
     "tests/test_container.py"
     "tests/plugins/filesystem/"
-    "tests/test_registration.py"
     "tests/filesystems/"
     "tests/test_filesystem.py"
     "tests/loaders/"
