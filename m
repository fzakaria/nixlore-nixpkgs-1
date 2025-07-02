From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.ckdl: init
Date: Wed, 02 Jul 2025 17:59:45 +0000
Message-ID: <421867.patch.5650fc2d5f75@nixpkgs.nixlore.dev>
In-Reply-To: <421867@nixpkgs.nixlore.dev>
References: <421867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421867/commits/5650fc2d5f752d5c89df9aa87319ab48695f00ee
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ckdl/default.nix           | 42 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/development/python-modules/ckdl/default.nix

diff --git a/pkgs/development/python-modules/ckdl/default.nix b/pkgs/development/python-modules/ckdl/default.nix
new file mode 100644
index 000000000000..9e3857c50df8
--- /dev/null
+++ b/pkgs/development/python-modules/ckdl/default.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  buildPythonPackage,
+  ckdl,
+  cmake,
+  ninja,
+  setuptools,
+  scikit-build,
+  cython,
+  unittestCheckHook,
+}:
+
+buildPythonPackage {
+  inherit (ckdl)
+    pname
+    version
+    src
+    ;
+  pyproject = true;
+
+  build-system = [
+    cmake
+    ninja
+    setuptools
+    scikit-build
+    cython
+  ];
+
+  dontUseCmakeConfigure = true;
+
+  checkPhase = ''
+    runHook preCheck
+
+    python3 bindings/python/tests/ckdl_test.py
+
+    runHook postCheck
+  '';
+
+  pythonImportsCheck = [ "ckdl" ];
+
+  meta = lib.removeAttrs ckdl.meta [ "outputsToInstall" ];
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 56ce5f4d779d..bc500ef7cba2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2522,6 +2522,8 @@ self: super: with self; {
 
   ckcc-protocol = callPackage ../development/python-modules/ckcc-protocol { };
 
+  ckdl = callPackage ../development/python-modules/ckdl { inherit (pkgs) ckdl; };
+
   ckzg = callPackage ../development/python-modules/ckzg { };
 
   clarabel = callPackage ../development/python-modules/clarabel { };
