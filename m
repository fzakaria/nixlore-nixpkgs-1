From: "Thierry Delafontaine" <delafthi@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python3Packages.pyobjc-framework-LocalAuthentication: init at 13.1
Date: Fri, 11 Dec 2026 13:54:32 +0000
Message-ID: <600809.patch.c13ece32d017@nixpkgs.nixlore.dev>
In-Reply-To: <600809@nixpkgs.nixlore.dev>
References: <600809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600809/commits/c13ece32d017ba3f120f1eca6222f05d654f3e75
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/ronaldoussoren/pyobjc/tree/main/pyobjc-framework-LocalAuthentication

(cherry picked from commit fd2049b79008915f1b11130ee96237bc2206bdd1)
---
 .../default.nix                               | 54 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 ++
 2 files changed, 58 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyobjc-framework-LocalAuthentication/default.nix

diff --git a/pkgs/development/python-modules/pyobjc-framework-LocalAuthentication/default.nix b/pkgs/development/python-modules/pyobjc-framework-LocalAuthentication/default.nix
new file mode 100644
index 000000000000..1a4b08693b10
--- /dev/null
+++ b/pkgs/development/python-modules/pyobjc-framework-LocalAuthentication/default.nix
@@ -0,0 +1,54 @@
+{
+  buildPythonPackage,
+  darwin,
+  lib,
+  pyobjc-core,
+  pyobjc-framework-Security,
+  setuptools,
+  unittestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "pyobjc-framework-localauthentication";
+  pyproject = true;
+
+  inherit (pyobjc-core) version src;
+
+  sourceRoot = "${finalAttrs.src.name}/pyobjc-framework-LocalAuthentication";
+
+  build-system = [
+    setuptools
+    darwin.DarwinTools # sw_vers
+  ];
+
+  buildInputs = [ darwin.libffi ];
+
+  nativeCheckInputs = [
+    unittestCheckHook
+  ];
+
+  patches = [ ../pyobjc-core/use-PATH-for-macOS-tools.patch ];
+
+  dependencies = [
+    pyobjc-core
+    pyobjc-framework-Security
+  ];
+
+  env.NIX_CFLAGS_COMPILE = toString [
+    "-I${darwin.libffi.dev}/include"
+    "-Wno-error=unused-command-line-argument"
+  ];
+
+  pythonImportsCheck = [
+    "LocalAuthentication"
+  ];
+
+  meta = {
+    description = "PyObjC wrappers for the LocalAuthentication framework on macOS";
+    homepage = "https://github.com/ronaldoussoren/pyobjc/tree/main/pyobjc-framework-LocalAuthentication";
+    changelog = "https://github.com/ronaldoussoren/pyobjc/releases/tag/${pyobjc-core.src.tag}";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.darwin;
+    maintainers = with lib.maintainers; [ delafthi ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index bdd7b24843fb..ece63282d480 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16004,6 +16004,10 @@ self: super: with self; {
 
   pyobjc-framework-CoreText = callPackage ../development/python-modules/pyobjc-framework-CoreText { };
 
+  pyobjc-framework-LocalAuthentication =
+    callPackage ../development/python-modules/pyobjc-framework-LocalAuthentication
+      { };
+
   pyobjc-framework-MediaPlayer =
     callPackage ../development/python-modules/pyobjc-framework-MediaPlayer
       { };
