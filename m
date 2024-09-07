From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python312Packages.vllm-flash-attn: init at 2.6.2
Date: Sat, 07 Sep 2024 15:11:29 +0000
Message-ID: <340321.patch.9febe683912d@nixpkgs.nixlore.dev>
In-Reply-To: <340321@nixpkgs.nixlore.dev>
References: <340321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340321/commits/9febe683912de0bc56a0a2975bd93a500c1114e1
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vllm-flash-attn/default.nix               | 61 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 63 insertions(+)
 create mode 100644 pkgs/development/python-modules/vllm-flash-attn/default.nix

diff --git a/pkgs/development/python-modules/vllm-flash-attn/default.nix b/pkgs/development/python-modules/vllm-flash-attn/default.nix
new file mode 100644
index 000000000000..d4332682586b
--- /dev/null
+++ b/pkgs/development/python-modules/vllm-flash-attn/default.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # nativeBuildInputs
+  git,
+  which,
+
+  # build-system
+  setuptools,
+
+  # dependencies
+  psutil,
+  torch,
+
+  cudaPackages,
+}:
+
+buildPythonPackage rec {
+  pname = "flash-attention";
+  version = "2.6.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "vllm-project";
+    repo = "flash-attention";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-dsD8/4RsWFvB5eQo8BG4uN3s7+7v8qPdBWTQrqMsVAc=";
+    leaveDotGit = true;
+  };
+
+  nativeBuildInputs = [
+    git
+    which
+  ];
+
+  buildInputs = [
+    cudaPackages.cuda_nvcc
+  ];
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    psutil
+    torch
+  ];
+
+  env.CUDA_HOME = "${lib.getDev cudaPackages.cuda_nvcc}";
+
+  pythonImportsCheck = [
+    "flash_attention"
+  ];
+
+  meta = {
+    description = "Fast and memory-efficient exact attention";
+    homepage = "https://github.com/vllm-project/flash-attention";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 798fa96fc6c7..dfc79a9b08a8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17157,6 +17157,8 @@ self: super: with self; {
 
   vllm = callPackage ../development/python-modules/vllm { };
 
+  vllm-flash-attn = callPackage ../development/python-modules/vllm-flash-attn { };
+
   vmprof = callPackage ../development/python-modules/vmprof { };
 
   vncdo = callPackage ../development/python-modules/vncdo { };
