From: "Lan Tian" <xuyh0120@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/13] python3Packages.torch-complex: init at 0.4.4
Date: Sat, 14 Dec 2024 08:52:44 +0000
Message-ID: <365139.patch.65120a118a2a@nixpkgs.nixlore.dev>
In-Reply-To: <365139@nixpkgs.nixlore.dev>
References: <365139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365139/commits/65120a118a2a3116b7fa53ac54762558d64da678
X-GitHub-Login: xddxdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/torch-complex/default.nix  | 35 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/python-modules/torch-complex/default.nix

diff --git a/pkgs/development/python-modules/torch-complex/default.nix b/pkgs/development/python-modules/torch-complex/default.nix
new file mode 100644
index 000000000000..c9803ba19ee6
--- /dev/null
+++ b/pkgs/development/python-modules/torch-complex/default.nix
@@ -0,0 +1,35 @@
+{
+  fetchurl,
+  lib,
+  buildPythonPackage,
+  # Dependencies
+  torch,
+  packaging,
+}:
+buildPythonPackage rec {
+  pname = "torch-complex";
+  version = "0.4.4";
+  src = fetchurl {
+    url = "https://pypi.org/packages/source/t/torch_complex/torch_complex-${version}.tar.gz";
+    hash = "sha256-QVP9aySgutaJ5vGTv70A84KDsYkNgIvvaE3cbR9j/T8=";
+  };
+
+  propagatedBuildInputs = [
+    torch
+    packaging
+  ];
+
+  postPatch = ''
+    substituteInPlace "setup.py" \
+      --replace-fail "'pytest-runner'" ""
+  '';
+
+  pythonImportsCheck = [ "torch_complex" ];
+
+  meta = {
+    maintainers = with lib.maintainers; [ xddxdd ];
+    description = "Temporal python class for PyTorch-ComplexTensor";
+    homepage = "https://pypi.org/project/torch-complex";
+    license = with lib.licenses; [ asl20 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 00cc6a35d54d..8d294fe4858d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16180,6 +16180,8 @@ self: super: with self; {
     rocmSupport = false;
   };
 
+  torch-complex = callPackage ../development/python-modules/torch-complex/default.nix { };
+
   torch-tb-profiler = callPackage ../development/python-modules/torch-tb-profiler/default.nix { };
 
   torchaudio = callPackage ../development/python-modules/torchaudio { };
