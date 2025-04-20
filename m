From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python312Packages.fenics-ffcx: init at 0.9.0
Date: Sun, 20 Apr 2025 17:02:12 +0000
Message-ID: <400358.patch.f40f30666a6b@nixpkgs.nixlore.dev>
In-Reply-To: <400358@nixpkgs.nixlore.dev>
References: <400358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400358/commits/f40f30666a6b33c616ad9a4a78d4e49713bb8de5
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/fenics-ffcx/default.nix    | 72 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 74 insertions(+)
 create mode 100644 pkgs/development/python-modules/fenics-ffcx/default.nix

diff --git a/pkgs/development/python-modules/fenics-ffcx/default.nix b/pkgs/development/python-modules/fenics-ffcx/default.nix
new file mode 100644
index 000000000000..e731b94fc00b
--- /dev/null
+++ b/pkgs/development/python-modules/fenics-ffcx/default.nix
@@ -0,0 +1,72 @@
+{
+  lib,
+  stdenv,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  numpy,
+  cffi,
+  fenics-ufl,
+  fenics-basix,
+  sympy,
+  numba,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "fenics-ffcx";
+  version = "0.9.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "fenics";
+    repo = "ffcx";
+    tag = "v${version}";
+    hash = "sha256-eAV//RLbrxyhqgbZ2DiR7qML7xfgPn0/Seh+2no0x8w=";
+  };
+
+  pythonRelaxDeps = [
+    "fenics-ufl"
+  ];
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    numpy
+    cffi
+    setuptools
+    fenics-ufl
+    fenics-basix
+  ];
+
+  pythonImportsCheck = [
+    "ffcx"
+  ];
+
+  preCheck = ''
+    export PATH=$out/bin:$PATH
+  '';
+
+  nativeCheckInputs = [
+    sympy
+    numba
+    pytestCheckHook
+  ];
+
+  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isDarwin "-Wno-error=unused-command-line-argument";
+
+  meta = {
+    homepage = "https://fenicsproject.org";
+    downloadPage = "https://github.com/fenics/ffcx";
+    description = "FEniCSx Form Compiler";
+    changelog = "https://github.com/fenics/ffcx/releases/tag/${src.tag}";
+    mainProgram = "ffcx";
+    license = with lib.licenses; [
+      unlicense
+      lgpl3Plus
+    ];
+    maintainers = with lib.maintainers; [ qbisi ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1c6b53fd74df..0e298b80750c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4857,6 +4857,8 @@ self: super: with self; {
 
   fenics-basix = callPackage ../development/python-modules/fenics-basix { };
 
+  fenics-ffcx = callPackage ../development/python-modules/fenics-ffcx { };
+
   fenics-ufl = callPackage ../development/python-modules/fenics-ufl { };
 
   ffcv = callPackage ../development/python-modules/ffcv { };
