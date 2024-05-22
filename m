From: "Jonas Meurer" <jmpunkt@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cutter: fix build error caused by pyside 6.7.0
Date: Wed, 22 May 2024 20:58:08 +0000
Message-ID: <313786.patch.c06f44457943@nixpkgs.nixlore.dev>
In-Reply-To: <313786@nixpkgs.nixlore.dev>
References: <313786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313786/commits/c06f44457943c0ed72db34adee114aa60049b76e
X-GitHub-Login: jmpunkt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pyside 6.7.0 (more specific 5d05065b57f5e37c2229ff6a2d98d936c5c7f2bb)
introduced a change incompatible with the current version of
Cutter. Pyside deprecated 'SbkCutterBindingsTypes' and does not emit
it to 'cutterbindings_python.cpp' during code generation.
---
 .../tools/analysis/rizin/cutter-pyside-6.7.0.patch   | 12 ++++++++++++
 pkgs/development/tools/analysis/rizin/cutter.nix     |  2 ++
 2 files changed, 14 insertions(+)
 create mode 100644 pkgs/development/tools/analysis/rizin/cutter-pyside-6.7.0.patch

diff --git a/pkgs/development/tools/analysis/rizin/cutter-pyside-6.7.0.patch b/pkgs/development/tools/analysis/rizin/cutter-pyside-6.7.0.patch
new file mode 100644
index 000000000000..a3bb0de09e6b
--- /dev/null
+++ b/pkgs/development/tools/analysis/rizin/cutter-pyside-6.7.0.patch
@@ -0,0 +1,12 @@
+git --diff a/src/plugins/PluginManager.cpp b/src/plugins/PluginManager.cpp
+--- a/src/plugins/PluginManager.cpp
++++ b/src/plugins/PluginManager.cpp
+@@ -215,7 +215,7 @@
+     }
+ 
+     PythonToCppFunc pythonToCpp = Shiboken::Conversions::isPythonToCppPointerConvertible(
+-            reinterpret_cast<SbkObjectType *>(SbkCutterBindingsTypes[SBK_CUTTERPLUGIN_IDX]),
++            reinterpret_cast<SbkObjectType *>(SbkCutterBindingsTypeStructs[SBK_CUTTERPLUGIN_IDX].type),
+             pluginObject);
+     if (!pythonToCpp) {
+         qWarning() << "Plugin's create_cutter_plugin() function did not return an instance of "
diff --git a/pkgs/development/tools/analysis/rizin/cutter.nix b/pkgs/development/tools/analysis/rizin/cutter.nix
index 44954c62a3c2..b696b27c2f5a 100644
--- a/pkgs/development/tools/analysis/rizin/cutter.nix
+++ b/pkgs/development/tools/analysis/rizin/cutter.nix
@@ -32,6 +32,8 @@ let cutter = stdenv.mkDerivation rec {
     fetchSubmodules = true;
   };
 
+  patches = [ ./cutter-pyside-6.7.0.patch ];
+
   nativeBuildInputs = [
     cmake
     pkg-config
