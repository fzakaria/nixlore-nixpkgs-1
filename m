From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python311Packages.orbax-checkpoint: init at 0.5.3
Date: Thu, 09 Nov 2023 14:11:47 +0000
Message-ID: <266467.patch.1a06b7f1290c@nixpkgs.nixlore.dev>
In-Reply-To: <266467@nixpkgs.nixlore.dev>
References: <266467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266467/commits/1a06b7f1290c535618df01cb65ce03dec36d0c45
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../orbax-checkpoint/default.nix              | 84 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 86 insertions(+)
 create mode 100644 pkgs/development/python-modules/orbax-checkpoint/default.nix

diff --git a/pkgs/development/python-modules/orbax-checkpoint/default.nix b/pkgs/development/python-modules/orbax-checkpoint/default.nix
new file mode 100644
index 000000000000..fc23d94e022d
--- /dev/null
+++ b/pkgs/development/python-modules/orbax-checkpoint/default.nix
@@ -0,0 +1,84 @@
+{ lib
+, buildPythonPackage
+, pythonOlder
+, fetchPypi
+, flit-core
+, absl-py
+, etils
+, importlib-resources
+, jax
+, jaxlib
+, msgpack
+, nest-asyncio
+, numpy
+, protobuf
+, pyyaml
+, tensorstore
+, typing-extensions
+, flax
+, pytest
+, pytest-xdist
+, pytestCheckHook
+}:
+
+let orbax-checkpoint = buildPythonPackage rec {
+  pname = "orbax-checkpoint";
+  version = "0.5.3";
+  pyproject = true;
+
+  disabled = pythonOlder "3.9";
+
+  src = fetchPypi {
+    pname = "orbax_checkpoint";
+    inherit version;
+    hash = "sha256-FXKQTLv+hROSfg2A+AtzDg7y9oAzLTwoENhENTKTi0U=";
+  };
+
+  nativeBuildInputs = [
+    flit-core
+  ];
+
+  propagatedBuildInputs = [
+    absl-py
+    etils
+    jax
+    jaxlib
+    importlib-resources
+    msgpack
+    nest-asyncio
+    numpy
+    protobuf
+    pyyaml
+    tensorstore
+    typing-extensions
+  ];
+
+  nativeCheckInputs = [
+    flax
+    pytest-xdist
+    pytestCheckHook
+  ];
+
+  preCheck = ''
+    export HOME=$(mktemp -d)
+  '';
+
+  doCheck = false;
+
+  # Tests depend on flax, which depends on this package.
+  # To avoid infinite recursion, we only enable tests when building passthru.tests.
+  passthru.tests = {
+    check = orbax-checkpoint.overridePythonAttrs (_: { doCheck = true; });
+  };
+
+  pythonImportsCheck = [ "orbax.checkpoint" ];
+
+  meta = with lib; {
+    description = "A checkpointing library oriented towards JAX users";
+    homepage = "https://pypi.org/project/orbax-checkpoint";
+    changelog = "https://github.com/google/orbax/blob/main/checkpoint/CHANGELOG.md";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ GaetanLepage ];
+  };
+};
+in orbax-checkpoint
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 03bb52d050b0..c7b0c6d49bba 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8892,6 +8892,8 @@ self: super: with self; {
 
   oras = callPackage ../development/python-modules/oras { };
 
+  orbax-checkpoint = callPackage ../development/python-modules/orbax-checkpoint { };
+
   orderedmultidict = callPackage ../development/python-modules/orderedmultidict { };
 
   ordered-set = callPackage ../development/python-modules/ordered-set { };
