From: "osbm" <osmanfbayram@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] add fast hadamard-transform
Date: Tue, 25 Mar 2025 14:45:06 +0000
Message-ID: <393101.patch.bb2e213e26ab@nixpkgs.nixlore.dev>
In-Reply-To: <393101@nixpkgs.nixlore.dev>
References: <393101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393101/commits/bb2e213e26ab6b2e5e05943a71461efc5432a1f1
X-GitHub-Login: osbm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../fast-hadamard-transform/default.nix       | 56 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 58 insertions(+)
 create mode 100644 pkgs/development/python-modules/fast-hadamard-transform/default.nix

diff --git a/pkgs/development/python-modules/fast-hadamard-transform/default.nix b/pkgs/development/python-modules/fast-hadamard-transform/default.nix
new file mode 100644
index 000000000000..2040dc4228a2
--- /dev/null
+++ b/pkgs/development/python-modules/fast-hadamard-transform/default.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  cudaPackages,
+  config,
+  setuptools,
+  torch,
+  cudaSupport ? config.cudaSupport,
+
+}:
+
+assert cudaSupport -> torch.cudaSupport;
+
+buildPythonPackage rec {
+  pname = "fast-hadamard-transform";
+  version = "1.0.4";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Dao-AILab";
+    repo = "fast-hadamard-transform";
+    tag = "v${version}";
+    hash = "sha256-WFrjTQac+mUcVqW1QmDxbcXzYLU/YSgTnjgQHImpoTc=";
+  };
+
+  nativeBuildInputs = lib.optionals cudaSupport [ cudaPackages.cuda_nvcc ];
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    torch
+  ];
+
+
+  env =
+    {
+      FORCE_CUDA = cudaSupport;
+    }
+    // lib.optionalAttrs cudaSupport {
+      TORCH_CUDA_ARCH_LIST = "${lib.concatStringsSep ";" torch.cudaCapabilities}";
+    };
+
+
+
+  pythonImportsCheck = [ "fast_hadamard_transform" ];
+
+  meta = {
+    description = "Fast Hadamard transform in CUDA";
+    homepage = "https://github.com/Dao-AILab/fast-hadamard-transform";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ osbm ];
+    broken = !cudaSupport;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9abac7174fad..53c0aaa480c6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4686,6 +4686,8 @@ self: super: with self; {
 
   farama-notifications = callPackage ../development/python-modules/farama-notifications { };
 
+  fast-hadamard-transform = callPackage ../development/python-modules/fast-hadamard-transform { };
+
   fast-histogram = callPackage ../development/python-modules/fast-histogram { };
 
   fastai = callPackage ../development/python-modules/fastai { };
