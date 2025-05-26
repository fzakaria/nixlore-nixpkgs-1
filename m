From: "Jason Yundt" <jason@jasonyundt.email>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_pre-commit:_4.0.1_=E2=86=92_4.2.0?=
Date: Mon, 26 May 2025 13:29:12 +0000
Message-ID: <411111.patch.c1afaee9edfe@nixpkgs.nixlore.dev>
In-Reply-To: <411111@nixpkgs.nixlore.dev>
References: <411111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411111/commits/c1afaee9edfeada46e3e8c5a2b2aa586860d4cf2
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes: <https://github.com/pre-commit/pre-commit/releases/tag/v4.2.0>
---
 pkgs/by-name/pr/pre-commit/package.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/pre-commit/package.nix b/pkgs/by-name/pr/pre-commit/package.nix
index 5bee2ddd0c3e..1e0791e70f16 100644
--- a/pkgs/by-name/pr/pre-commit/package.nix
+++ b/pkgs/by-name/pr/pre-commit/package.nix
@@ -11,6 +11,7 @@
   nodejs,
   perl,
   cabal-install,
+  julia,
   pre-commit,
 }:
 
@@ -20,7 +21,7 @@ let
 in
 buildPythonApplication rec {
   pname = "pre-commit";
-  version = "4.0.1";
+  version = "4.2.0";
   format = "setuptools";
 
   disabled = pythonOlder "3.9";
@@ -29,7 +30,7 @@ buildPythonApplication rec {
     owner = "pre-commit";
     repo = "pre-commit";
     tag = "v${version}";
-    hash = "sha256-qMNnzAxJOS7mabHmGYZ/VkDrpaZbqTJyETSCxq/OrGQ=";
+    hash = "sha256-rUhI9NaxyRfLu/mfLwd5B0ybSnlAQV2Urx6+fef0sGM=";
   };
 
   patches = [
@@ -60,6 +61,7 @@ buildPythonApplication rec {
       pytestCheckHook
       re-assert
       cabal-install
+      julia
     ]
     ++ lib.optionals (!i686Linux) [
       # coursier can be moved back to the main nativeCheckInputs list once we’re able to bootstrap a
@@ -135,6 +137,7 @@ buildPythonApplication rec {
       "test_additional_node_dependencies_installed"
       "test_additional_rust_cli_dependencies_installed"
       "test_additional_rust_lib_dependencies_installed"
+      "test_automatic_toolchain_switching"
       "test_coursier_hook"
       "test_coursier_hook_additional_dependencies"
       "test_dart"
@@ -150,6 +153,8 @@ buildPythonApplication rec {
       "test_language_version_with_rustup"
       "test_installs_rust_missing_rustup"
       "test_installs_without_links_outside_env"
+      "test_julia_hook"
+      "test_julia_repo_local"
       "test_local_golang_additional_deps"
       "test_lua"
       "test_lua_additional_dependencies"
