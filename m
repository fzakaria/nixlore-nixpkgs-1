From: "Isidor Zeuner" <nix@quidecco.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pytorch-ocl: init at 0.2.0
Date: Fri, 18 Oct 2024 14:27:01 +0000
Message-ID: <349547.patch.ec3981c5a76a@nixpkgs.nixlore.dev>
In-Reply-To: <349547@nixpkgs.nixlore.dev>
References: <349547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349547/commits/ec3981c5a76a7971f178d5e3bcbbc918d8e476c1
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pytorch-ocl/default.nix    | 57 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 59 insertions(+)
 create mode 100644 pkgs/development/python-modules/pytorch-ocl/default.nix

diff --git a/pkgs/development/python-modules/pytorch-ocl/default.nix b/pkgs/development/python-modules/pytorch-ocl/default.nix
new file mode 100644
index 000000000000..60efe00bf7ff
--- /dev/null
+++ b/pkgs/development/python-modules/pytorch-ocl/default.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  cmake,
+  torch,
+  ocl-icd,
+  opencl-clhpp,
+  sqlite,
+  python,
+}:
+buildPythonPackage rec {
+  pname = "pytorch-ocl";
+  version = "0.2.0";
+  format = "other";
+
+  src = fetchFromGitHub {
+    owner = "artyom-beilis";
+    repo = "pytorch_dlprim";
+    rev = "${version}";
+    hash = "sha256-N0NjpRWFAYeh2GQu8PPTtf4ZG2Jp9fgttjCbWOYQOmg=";
+    fetchSubmodules = true;
+  };
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  dependencies = [
+    torch
+    ocl-icd
+    opencl-clhpp
+    sqlite
+  ];
+
+  dontUseSetuptoolsBuild = true;
+  dontUsePipInstall = true;
+  dontUseSetuptoolsCheck = true;
+
+  postInstall = ''
+    mkdir -p $out/${python.sitePackages}
+    mv $out/python/* $out/${python.sitePackages}
+    rmdir $out/python
+  '';
+
+  pythonImportsCheck = [
+    "pytorch_ocl"
+  ];
+
+  meta = with lib; {
+    description = "DLPrimitives/OpenCL out of tree backend for pytorch";
+    maintainers = with maintainers; [ gm6k ];
+    license = licenses.mit;
+    homepage = "https://github.com/artyom-beilis/pytorch_dlprim";
+    changelog = "https://github.com/artyom-beilis/pytorch_dlprim/releases/tag/${src.rev}";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 32b58b06c195..fe888b360e4e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12993,6 +12993,8 @@ self: super: with self; {
 
   pytorch-msssim = callPackage ../development/python-modules/pytorch-msssim { };
 
+  pytorch-ocl = callPackage ../development/python-modules/pytorch-ocl { };
+
   pytorch-pfn-extras = callPackage ../development/python-modules/pytorch-pfn-extras { };
 
   pytraccar = callPackage ../development/python-modules/pytraccar { };
