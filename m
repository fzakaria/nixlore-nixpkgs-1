From: "cfhammill" <christopher.hammill@unityhealth.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.flash-attn: init at 2.6.3
Date: Tue, 24 Sep 2024 21:04:48 +0000
Message-ID: <344306.patch.8cef20fcdd4b@nixpkgs.nixlore.dev>
In-Reply-To: <344306@nixpkgs.nixlore.dev>
References: <344306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344306/commits/8cef20fcdd4b41089fe774b944d9952c55c53aaa
X-GitHub-Login: cfhammill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/flash-attn/default.nix     | 86 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 88 insertions(+)
 create mode 100644 pkgs/development/python-modules/flash-attn/default.nix

diff --git a/pkgs/development/python-modules/flash-attn/default.nix b/pkgs/development/python-modules/flash-attn/default.nix
new file mode 100644
index 000000000000..cc4b25a083c8
--- /dev/null
+++ b/pkgs/development/python-modules/flash-attn/default.nix
@@ -0,0 +1,86 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  einops,
+  ninja,
+  setuptools,
+  torch,
+  transformers,
+  triton,
+  cudaPackages,
+  config,
+  cudaSupport ? config.cudaSupport,
+  which,
+  git,
+  psutil
+}:
+
+let
+  cutlass = fetchFromGitHub {
+    owner = "NVIDIA";
+    repo = "cutlass";
+    rev = "refs/tags/v3.5.0";
+    sha256 = "sha256-D/s7eYsa5l/mfx73tE4mnFcTQdYqGmXa9d9TCryw4e4=";
+  };
+in
+
+buildPythonPackage rec {
+  pname = "flash-attn";
+  version = "2.6.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Dao-AILab";
+    repo = "flash-attention";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-9AmmoUlyh4x0CuasZeXML7N3TETmG0vhHMm8cirsblk=";
+  };
+
+  build-system = [
+    ninja
+    setuptools
+    torch
+    psutil
+  ];
+
+  nativeBuildInputs = [ which git ];
+
+  buildInputs = (
+    lib.optionals cudaSupport (
+      with cudaPackages;
+      [
+        cuda_cudart # cuda_runtime.h, -lcudart
+        cuda_cccl
+        libcusparse # cusparse.h
+        libcusolver # cusolverDn.h
+        cuda_nvcc
+        libcublas
+        cutlass
+      ]
+    )
+  );
+
+  dependencies = [
+    einops
+    torch
+    triton
+  ];
+
+  env = {
+    FLASHATTENTION_FORCE_BUILD = "TRUE";
+  } // lib.optionalAttrs cudaSupport { CUDA_HOME = "${lib.getDev cudaPackages.cuda_nvcc}"; };
+
+  # pytest tests not enabled due to nvidia GPU dependency
+  pythonImportsCheck = [ "flash_attn" ];
+
+  meta = with lib; {
+    description = "Fast and Memory-Efficient Exact Attention with IO-Awareness";
+    homepage = "https://github.com/Dao-AILab/flash-attention";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ cfhammill ];
+    # The package requires CUDA or ROCm, the ROCm build hasn't
+    # been completed or tested, so broken if not using cuda.
+    broken = !cudaSupport;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1390548108c6..3406c5e08a97 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4454,6 +4454,8 @@ self: super: with self; {
 
   flashtext = callPackage ../development/python-modules/flashtext { };
 
+  flash-attn = callPackage ../development/python-modules/flash-attn { };
+
   flask-admin = callPackage ../development/python-modules/flask-admin { };
 
   flask-api = callPackage ../development/python-modules/flask-api { };
