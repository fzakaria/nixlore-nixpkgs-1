From: "lize.live" <git@lize.live>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.diffusers: init at 0.21.4
Date: Sat, 21 Oct 2023 06:35:36 +0000
Message-ID: <262469.patch.f29794f6f512@nixpkgs.nixlore.dev>
In-Reply-To: <262469@nixpkgs.nixlore.dev>
References: <262469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262469/commits/f29794f6f512ca47ad9563a656e0558d64cfd6b2
X-GitHub-Login: lizelive
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/diffusers/default.nix      | 69 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 71 insertions(+)
 create mode 100644 pkgs/development/python-modules/diffusers/default.nix

diff --git a/pkgs/development/python-modules/diffusers/default.nix b/pkgs/development/python-modules/diffusers/default.nix
new file mode 100644
index 000000000000..6a848994b93e
--- /dev/null
+++ b/pkgs/development/python-modules/diffusers/default.nix
@@ -0,0 +1,69 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  pythonOlder,
+  # propagated build inputs
+  pillow,
+  filelock,
+  huggingface-hub,
+  importlib-metadata,
+  numpy,
+  regex,
+  requests,
+  safetensors,
+  # optional dependencies
+  torch,
+  accelerate,
+  jinja2,
+  datasets,
+  protobuf3,
+  tensorboard,
+}:
+buildPythonPackage rec {
+  pname = "diffusers";
+  version = "0.21.4";
+
+  disabled = pythonOlder "3.7.0"; # requires python version >=3.7.0
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-P6w4gzF5Qn8WfGdd2nHue09eYnIARXqNUn5Aza+XJog=";
+  };
+
+  propagatedBuildInputs = [
+    pillow
+    filelock
+    huggingface-hub
+    importlib-metadata
+    numpy
+    regex
+    requests
+    safetensors
+  ];
+
+  passthru.optional-dependencies = {
+    torch = [
+      torch
+      accelerate
+    ];
+    training = [
+      jinja2
+      accelerate
+      datasets
+      protobuf3
+      tensorboard
+    ];
+  };
+
+  # all tests rely on acess to the hugingface hub
+  doCheck = false;
+  pythonImportsCheck = [pname];
+
+  meta = with lib; {
+    description = "State-of-the-art diffusion in PyTorch and JAX";
+    homepage = "https://github.com/huggingface/diffusers";
+    license = licenses.asl20;
+    maintainers = [maintainers.lizelive];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 43a62d19c1a6..ce14182142fa 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2776,6 +2776,8 @@ self: super: with self; {
 
   diffsync = callPackage ../development/python-modules/diffsync { };
 
+  diffusers = callPackage ../development/python-modules/diffusers { };
+
   digital-ocean = callPackage ../development/python-modules/digitalocean { };
 
   digi-xbee = callPackage ../development/python-modules/digi-xbee { };
