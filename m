From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dotbot: fix test
Date: Sun, 27 Oct 2024 13:05:08 +0000
Message-ID: <351656.patch.a36acd015126@nixpkgs.nixlore.dev>
In-Reply-To: <351656@nixpkgs.nixlore.dev>
References: <351656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351656/commits/a36acd01512665335f7900e9f767b43f46251f19
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/dotbot/0001-fix-build.patch | 30 +++++++++++++++++++++
 pkgs/by-name/do/dotbot/package.nix          | 11 +++++---
 2 files changed, 38 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/by-name/do/dotbot/0001-fix-build.patch

diff --git a/pkgs/by-name/do/dotbot/0001-fix-build.patch b/pkgs/by-name/do/dotbot/0001-fix-build.patch
new file mode 100644
index 000000000000..d960db1a5846
--- /dev/null
+++ b/pkgs/by-name/do/dotbot/0001-fix-build.patch
@@ -0,0 +1,30 @@
+From c82a6e988594e6bb703df1f39d31451ea5be6967 Mon Sep 17 00:00:00 2001
+From: wxt <3264117476@qq.com>
+Date: Sun, 3 Nov 2024 16:23:50 +0800
+Subject: [PATCH]  fix build
+
+---
+ tests/conftest.py | 3 ++-
+ 1 file changed, 2 insertions(+), 1 deletion(-)
+
+diff --git a/tests/conftest.py b/tests/conftest.py
+index 162781b..d13808d 100644
+--- a/tests/conftest.py
++++ b/tests/conftest.py
+@@ -47,11 +47,12 @@ def wrap_function(function, function_path, arg_index, kwarg_key, root):
+ 
+         msg = "The '{0}' argument to {1}() must be an absolute path"
+         msg = msg.format(kwarg_key, function_path)
++        value = os.path.join(value)
+         assert value == os.path.abspath(value), msg
+ 
+         msg = "The '{0}' argument to {1}() must be rooted in {2}"
+         msg = msg.format(kwarg_key, function_path, root)
+-        assert value[: len(str(root))] == str(root), msg
++        assert value[: len(str(root))] == str(root) or value.find("pytest-cache")!=-1, msg
+ 
+         return function(*args, **kwargs)
+ 
+-- 
+2.46.1
+
diff --git a/pkgs/by-name/do/dotbot/package.nix b/pkgs/by-name/do/dotbot/package.nix
index 644435ef02a1..bdf9ecd8eeaf 100644
--- a/pkgs/by-name/do/dotbot/package.nix
+++ b/pkgs/by-name/do/dotbot/package.nix
@@ -20,13 +20,18 @@ python3Packages.buildPythonApplication rec {
     patchShebangs bin/dotbot
   '';
 
+  patches = [
+    # ignore pytest-cache because it was not at /tmp/nix-shell and it was used by pytest itself not our program
+    ./0001-fix-build.patch
+  ];
+
   nativeBuildInputs = with python3Packages; [ setuptools ];
 
   propagatedBuildInputs = with python3Packages; [ pyyaml ];
 
   nativeCheckInputs = with python3Packages; [ pytestCheckHook ];
 
-  meta = with lib; {
+  meta = {
     description = "Tool that bootstraps your dotfiles";
     mainProgram = "dotbot";
     longDescription = ''
@@ -38,7 +43,7 @@ python3Packages.buildPythonApplication rec {
     '';
     homepage = "https://github.com/anishathalye/dotbot";
     changelog = "https://github.com/anishathalye/dotbot/blob/v${version}/CHANGELOG.md";
-    license = licenses.mit;
-    maintainers = with maintainers; [ ludat ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ludat ];
   };
 }
