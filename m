From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python3Packages.pycppad: init at 1.2.4
Date: Mon, 17 Mar 2025 18:28:05 +0000
Message-ID: <390728.patch.bffc2b2229ff@nixpkgs.nixlore.dev>
In-Reply-To: <390728@nixpkgs.nixlore.dev>
References: <390728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390728/commits/bffc2b2229ffebf06712d66f68ae005d7a367b77
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pycppad/default.nix        | 100 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 2 files changed, 102 insertions(+)
 create mode 100644 pkgs/development/python-modules/pycppad/default.nix

diff --git a/pkgs/development/python-modules/pycppad/default.nix b/pkgs/development/python-modules/pycppad/default.nix
new file mode 100644
index 000000000000..11821ba23951
--- /dev/null
+++ b/pkgs/development/python-modules/pycppad/default.nix
@@ -0,0 +1,100 @@
+{
+  lib,
+
+  buildPythonPackage,
+  fetchFromGitHub,
+  fontconfig,
+
+  # buildInputs
+  boost,
+  jrl-cmakemodules,
+
+  # propagatedBuildInputs
+  cppad,
+  cppadcodegen,
+  eigen,
+  eigenpy,
+  numpy,
+
+  # nativeCheckInputs
+  ctestCheckHook,
+
+  nix-update-script,
+
+  codegenSupport ? true,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "pycppad";
+  version = "1.2.4";
+  pyproject = false; # Built with cmake
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "simple-robotics";
+    repo = "pycppad";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-f+Wz1w4hW2k2ZRrsBV0eVwxsdDGKlEUud6+YWNZbCHw=";
+    fetchSubmodules = true; # remove after next release
+  };
+
+  outputs = [
+    "out"
+    "dev"
+    "doc"
+  ];
+
+  nativeBuildInputs = jrl-cmakemodules.docsNativeBuildInputs;
+
+  buildInputs = [
+    boost
+    jrl-cmakemodules
+  ];
+
+  propagatedBuildInputs = [
+    cppad
+    eigen
+    eigenpy
+    numpy
+  ]
+  ++ lib.optional codegenSupport cppadcodegen;
+
+  nativeCheckInputs = [
+    ctestCheckHook
+  ];
+
+  cmakeFlags = jrl-cmakemodules.docsCmakeFlags ++ [
+    (lib.cmakeBool "BUILD_WITH_CPPAD_CODEGEN_BINDINGS" codegenSupport)
+    (lib.cmakeBool "BUILD_TESTING" finalAttrs.doInstallCheck)
+  ];
+
+  preInstallCheck = ''
+    ctestCheckHook
+  '';
+
+  pythonImportsCheck = [ "pycppad" ];
+
+  postFixup = ''
+    moveToOutput share/ament_index "$dev"
+    moveToOutput share/pycppad "$dev"
+  '';
+
+  passthru = {
+    inherit codegenSupport;
+    updateScript = nix-update-script { };
+  };
+
+  # Fontconfig error: Cannot load default config file: No such file: (null)
+  env.FONTCONFIG_FILE = "${fontconfig.out}/etc/fonts/fonts.conf";
+
+  meta = {
+    description = "Python bindings for CppAD and CppADCodeGen using Boost.Python";
+    homepage = "https://github.com/simple-robotics/pycppad";
+    changelog = "https://github.com/simple-robotics/pycppad/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ nim65s ];
+    platforms = lib.platforms.unix ++ lib.platforms.windows;
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 33447fd4ffaa..e892ed7fed42 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14670,6 +14670,8 @@ self: super: with self; {
 
   pycparser = callPackage ../development/python-modules/pycparser { };
 
+  pycppad = callPackage ../development/python-modules/pycppad { };
+
   pycrashreport = callPackage ../development/python-modules/pycrashreport { };
 
   pycrate = callPackage ../development/python-modules/pycrate { };
