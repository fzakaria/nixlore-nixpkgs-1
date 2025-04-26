From: "Stephen D" <webmaster@scd31.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] spandrel: init at 0.4.1
Date: Sat, 26 Apr 2025 19:51:07 +0000
Message-ID: <402112.patch.e3f278b98da3@nixpkgs.nixlore.dev>
In-Reply-To: <402112@nixpkgs.nixlore.dev>
References: <402112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402112/commits/e3f278b98da3184ac420f0a22e5dbcbceeb9a12c
X-GitHub-Login: scd31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/spandrel/default.nix       | 59 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 61 insertions(+)
 create mode 100644 pkgs/development/python-modules/spandrel/default.nix

diff --git a/pkgs/development/python-modules/spandrel/default.nix b/pkgs/development/python-modules/spandrel/default.nix
new file mode 100644
index 000000000000..85766f081d2b
--- /dev/null
+++ b/pkgs/development/python-modules/spandrel/default.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  torch,
+  torchWithCuda,
+  torchWithRocm,
+  torchvision,
+  safetensors,
+  einops,
+  config,
+  gpuBackend ? (
+    if config.cudaSupport then
+      "cuda"
+    else if config.rocmSupport then
+      "rocm"
+    else
+      "none"
+  ),
+}:
+let
+  myTorch =
+    if gpuBackend == "cuda" then
+      torchWithCuda
+    else if gpuBackend == "rocm" then
+      torchWithRocm
+    else
+      torch;
+in
+buildPythonPackage rec {
+  pname = "spandrel";
+  version = "0.4.1";
+  pyproject = true;
+
+  build-system = [ setuptools ];
+
+  buildInputs = [
+    myTorch
+    torchvision
+    safetensors
+    einops
+  ];
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-ZG2YFqlC5Z1WqrLckENTlS5X3uSyyz9Z9+pNwPsRofI=";
+  };
+
+  pythonImportsCheck = [ "spandrel" ];
+
+  meta = {
+    description = "Library for loading and running pre-trained PyTorch models";
+    homepage = "https://github.com/chaiNNer-org/spandrel/";
+    changelog = "https://github.com/chaiNNer-org/spandrel/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ scd31 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 49a6f16aa5bb..4682b3a99838 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16288,6 +16288,8 @@ self: super: with self; {
 
   spake2 = callPackage ../development/python-modules/spake2 { };
 
+  spandrel = callPackage ../development/python-modules/spandrel { };
+
   spark-parser = callPackage ../development/python-modules/spark-parser { };
 
   sparklines = callPackage ../development/python-modules/sparklines { };
