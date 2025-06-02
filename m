From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pygount: 2.0.0 -> 3.1.0
Date: Mon, 02 Jun 2025 23:03:21 +0000
Message-ID: <413409.patch.72ff2529d49a@nixpkgs.nixlore.dev>
In-Reply-To: <413409@nixpkgs.nixlore.dev>
References: <413409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413409/commits/72ff2529d49a7310d6d4482a6159be97b0d446a9
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/roskakori/pygount/compare/refs/tags/v2.0.0...refs/tags/v3.1.0

Changelog: https://github.com/roskakori/pygount/blob/refs/tags/v3.1.0/CHANGES.md
---
 .../python-modules/pygount/default.nix            | 15 ++++++---------
 1 file changed, 6 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/pygount/default.nix b/pkgs/development/python-modules/pygount/default.nix
index e6cc42c4a6b9..f7325b9bbf9b 100644
--- a/pkgs/development/python-modules/pygount/default.nix
+++ b/pkgs/development/python-modules/pygount/default.nix
@@ -12,29 +12,25 @@
 
 buildPythonPackage rec {
   pname = "pygount";
-  version = "2.0.0";
+  version = "3.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "roskakori";
     repo = "pygount";
     tag = "v${version}";
-    hash = "sha256-l2Rq+4u6NwUIwMYWY/qfne7DrG0guv6hwnqVq5wszAo=";
+    hash = "sha256-hoj27L1wXOjzU3jdWIP5MtlO6fzKOYXfW/Pf3AdYKc0=";
   };
 
   build-system = [
     hatchling
   ];
 
-  pythonRelaxDeps = [
-    "rich"
-  ];
-
   dependencies = [
-    pygments
     chardet
-    rich
     gitpython
+    pygments
+    rich
   ];
 
   nativeCheckInputs = [
@@ -45,6 +41,7 @@ buildPythonPackage rec {
     # requires network access
     "test_can_find_files_from_mixed_cloned_git_remote_url_and_local"
     "test_can_extract_and_close_and_find_files_from_cloned_git_remote_url_with_revision"
+    "test_succeeds_on_not_git_extension"
   ];
 
   pythonImportsCheck = [ "pygount" ];
@@ -53,7 +50,7 @@ buildPythonPackage rec {
     description = "Count lines of code for hundreds of languages using pygments";
     mainProgram = "pygount";
     homepage = "https://github.com/roskakori/pygount";
-    changelog = "https://github.com/roskakori/pygount/blob/${src.rev}/CHANGES.md";
+    changelog = "https://github.com/roskakori/pygount/blob/${src.tag}/docs/changes.md";
     license = with lib.licenses; [ bsd3 ];
     maintainers = with lib.maintainers; [ nickcao ];
   };
