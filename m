From: "SamLukeYes" <samlukeyes123@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] xonsh: 0.17.0 -> 0.18.2
Date: Tue, 09 Jul 2024 11:24:32 +0000
Message-ID: <325813.patch.633da8f7a0a0@nixpkgs.nixlore.dev>
In-Reply-To: <325813@nixpkgs.nixlore.dev>
References: <325813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325813/commits/633da8f7a0a05aca42f6cc23e53523e18ce10a4f
X-GitHub-Login: SamLukeYes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xo/xonsh/unwrapped.nix | 48 ++++++++++++++++-------------
 1 file changed, 26 insertions(+), 22 deletions(-)

diff --git a/pkgs/by-name/xo/xonsh/unwrapped.nix b/pkgs/by-name/xo/xonsh/unwrapped.nix
index 76c90af0a8f4..4b9f6c6e3cfc 100644
--- a/pkgs/by-name/xo/xonsh/unwrapped.nix
+++ b/pkgs/by-name/xo/xonsh/unwrapped.nix
@@ -12,7 +12,7 @@ let
 
   argset = {
     pname = "xonsh";
-    version = "0.17.0";
+    version = "0.18.2";
     pyproject = true;
 
     # PyPI package ships incomplete tests
@@ -20,7 +20,7 @@ let
       owner = "xonsh";
       repo = "xonsh";
       rev = "refs/tags/${argset.version}";
-      hash = "sha256-9sRY9aetWWXzCFfgdHCBCia48THIJcMxsYMnFR6Xa8A=";
+      hash = "sha256-iTdUu2yGixWwDJICDLfzRcwgGe+xlq2CvxUeSbmDiUU=";
     };
 
     nativeBuildInputs = with pythonPackages; [
@@ -28,23 +28,28 @@ let
       wheel
     ];
 
-    propagatedBuildInputs = (with pythonPackages; [
-      ply
-      prompt-toolkit
-      pygments
-    ]);
-
-    nativeCheckInputs = [
-      git
-      glibcLocales
-    ] ++ (with pythonPackages; [
-      pip
-      pyte
-      pytest-mock
-      pytest-subprocess
-      pytestCheckHook
-      requests
-    ]);
+    propagatedBuildInputs = (
+      with pythonPackages;
+      [
+        ply
+        prompt-toolkit
+        pygments
+      ]
+    );
+
+    nativeCheckInputs =
+      [
+        git
+        glibcLocales
+      ]
+      ++ (with pythonPackages; [
+        pip
+        pyte
+        pytest-mock
+        pytest-subprocess
+        pytestCheckHook
+        requests
+      ]);
 
     disabledTests = [
       # fails on sandbox
@@ -71,14 +76,13 @@ let
       "test_subproc_output_format"
 
       # https://github.com/xonsh/xonsh/issues/5569
-      "test_spec_modifier_alias_output_format"
+      "test_spec_decorator_alias_output_format"
     ];
 
     disabledTestPaths = [
       # fails on sandbox
       "tests/completers/test_command_completers.py"
-      "tests/test_ptk_highlight.py"
-      "tests/test_ptk_shell.py"
+      "tests/shell/test_ptk_highlight.py"
       # fails on non-interactive shells
       "tests/prompt/test_gitstatus.py"
       "tests/completers/test_bash_completer.py"
