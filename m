From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python312Packages.jax-triton: init at 0.2.0
Date: Thu, 02 Jan 2025 14:36:51 +0000
Message-ID: <370254.patch.8f77c09b2d31@nixpkgs.nixlore.dev>
In-Reply-To: <370254@nixpkgs.nixlore.dev>
References: <370254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370254/commits/8f77c09b2d31ff91c47c23143d40525a076eb46e
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/jax-triton/default.nix     | 51 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 53 insertions(+)
 create mode 100644 pkgs/development/python-modules/jax-triton/default.nix

diff --git a/pkgs/development/python-modules/jax-triton/default.nix b/pkgs/development/python-modules/jax-triton/default.nix
new file mode 100644
index 000000000000..4d9a88007618
--- /dev/null
+++ b/pkgs/development/python-modules/jax-triton/default.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  config,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  setuptools-scm,
+  absl-py,
+  jax,
+  triton,
+  cudaSupport ? config.cudaSupport,
+}:
+
+buildPythonPackage rec {
+  pname = "jax-triton";
+  version = "0.2.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "jax-ml";
+    repo = "jax-triton";
+    tag = "v${version}";
+    hash = "sha256-1zqCYA/iGKt2GQvGywwT+56GnGgvxh8RR99RRpDjvYg=";
+  };
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = [
+    absl-py
+    jax
+    triton
+  ];
+
+  # require CUDA supported jax
+  dontUsePythonImportsCheck = !cudaSupport;
+
+  pythonImportsCheck = [ "jax_triton" ];
+
+  # require GPU access
+  doCheck = false;
+
+  meta = {
+    description = "Jax-triton contains integrations between JAX and OpenAI Triton";
+    homepage = "https://github.com/jax-ml/jax-triton";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ natsukium ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 15475d6aae87..96387175417b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6576,6 +6576,8 @@ self: super: with self; {
 
   jaxlib-bin = callPackage ../development/python-modules/jaxlib/bin.nix { };
 
+  jax-triton = callPackage ../development/python-modules/jax-triton { };
+
   jaxlib-build = callPackage ../development/python-modules/jaxlib rec {
     # Some platforms don't have `cudaSupport` defined, hence the need for 'or false'.
     inherit (pkgs.config) cudaSupport;
