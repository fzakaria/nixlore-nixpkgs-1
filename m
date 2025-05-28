From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hotdoc: patch libclang and clangd for runtime access
Date: Wed, 28 May 2025 14:17:40 +0000
Message-ID: <411748.patch.9eb0421cb376@nixpkgs.nixlore.dev>
In-Reply-To: <411748@nixpkgs.nixlore.dev>
References: <411748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411748/commits/9eb0421cb37642bccba019d6a580ffa267437ced
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without access to clang and libclang it is unable to find its extensions.
---
 pkgs/development/tools/hotdoc/clang.patch | 52 +++++++++++++++++++++++
 pkgs/development/tools/hotdoc/default.nix | 16 ++++---
 2 files changed, 63 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/development/tools/hotdoc/clang.patch

diff --git a/pkgs/development/tools/hotdoc/clang.patch b/pkgs/development/tools/hotdoc/clang.patch
new file mode 100644
index 000000000000..53334206b7d5
--- /dev/null
+++ b/pkgs/development/tools/hotdoc/clang.patch
@@ -0,0 +1,52 @@
+diff --git a/hotdoc/extensions/c/c_extension.py b/hotdoc/extensions/c/c_extension.py
+index 1cfd5b3..cff20c8 100644
+--- a/hotdoc/extensions/c/c_extension.py
++++ b/hotdoc/extensions/c/c_extension.py
+@@ -89,7 +89,7 @@ def get_clang_headers():
+     try:
+         # Clang 5.0+ can tell us directly
+         resource_dir = subprocess.check_output(
+-            ['clang', '--print-resource-dir']).strip().decode()
++            ['@clang@', '--print-resource-dir']).strip().decode()
+         if len(resource_dir) > 0:
+             include_dir = os.path.join(resource_dir, 'include')
+             if os.path.exists(include_dir):
+diff --git a/hotdoc/extensions/c/clang/cindex.py b/hotdoc/extensions/c/clang/cindex.py
+index fc93fda..2eb8eaf 100644
+--- a/hotdoc/extensions/c/clang/cindex.py
++++ b/hotdoc/extensions/c/clang/cindex.py
+@@ -3937,20 +3937,23 @@ class Config:
+         if Config.library_file:
+             return Config.library_file
+ 
+-        import platform
+-        name = platform.system()
++        if Config.library_path:
++            import platform
++            name = platform.system()
+ 
+-        if name == 'Darwin':
+-            file = 'libclang.dylib'
+-        elif name == 'Windows':
+-            file = 'libclang.dll'
+-        else:
+-            file = 'libclang.so'
++            if name == 'Darwin':
++                file = 'libclang.dylib'
++            elif name == 'Windows':
++                file = 'libclang.dll'
++            else:
++                file = 'libclang.so'
+ 
+-        if Config.library_path:
+-            file = Config.library_path + '/' + file
++            if Config.library_path:
++                file = Config.library_path + '/' + file
++
++            return file
+ 
+-        return file
++        return "@libclang@"
+ 
+     def get_cindex_library(self):
+         try:
diff --git a/pkgs/development/tools/hotdoc/default.nix b/pkgs/development/tools/hotdoc/default.nix
index b641e3fe126c..07dcefbebc8a 100644
--- a/pkgs/development/tools/hotdoc/default.nix
+++ b/pkgs/development/tools/hotdoc/default.nix
@@ -3,10 +3,12 @@
   stdenv,
   buildPythonApplication,
   fetchPypi,
+  replaceVars,
+  clang,
+  libclang,
   pytestCheckHook,
   pkg-config,
   cmake,
-  clang,
   flex,
   glib,
   json-glib,
@@ -38,6 +40,13 @@ buildPythonApplication rec {
     hash = "sha256-xNXf9kfwOqh6HS0GA10oGe3QmbkWNeOy7jkIKTV66fw=";
   };
 
+  patches = [
+    (replaceVars ./clang.patch {
+      clang = lib.getExe clang;
+      libclang = "${lib.getLib libclang}/lib/libclang${stdenv.hostPlatform.extensions.sharedLibrary}";
+    })
+  ];
+
   build-system = [ setuptools ];
 
   nativeBuildInputs = [
@@ -68,10 +77,7 @@ buildPythonApplication rec {
     wheezy-template
   ];
 
-  nativeCheckInputs = [
-    clang
-    pytestCheckHook
-  ];
+  nativeCheckInputs = [ pytestCheckHook ];
 
   # CMake is used to build CMARK, but the build system is still python
   dontUseCmakeConfigure = true;
