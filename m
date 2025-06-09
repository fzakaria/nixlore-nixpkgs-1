From: =?utf-8?q?Anders_Christiansen_S=C3=B8rby?= <anders@sorby.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] python3Packages.pennylane: init at 0.43.0
Date: Mon, 09 Jun 2025 16:35:43 +0000
Message-ID: <415364.patch.7e9b9e21eb85@nixpkgs.nixlore.dev>
In-Reply-To: <415364@nixpkgs.nixlore.dev>
References: <415364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415364/commits/7e9b9e21eb850e3ed5b062d807ed2d0475c8a8d5
X-GitHub-Login: Anderssorby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pennylane/default.nix      | 88 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 90 insertions(+)
 create mode 100644 pkgs/development/python-modules/pennylane/default.nix

diff --git a/pkgs/development/python-modules/pennylane/default.nix b/pkgs/development/python-modules/pennylane/default.nix
new file mode 100644
index 000000000000..7c8fe6888a68
--- /dev/null
+++ b/pkgs/development/python-modules/pennylane/default.nix
@@ -0,0 +1,88 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildPythonPackage,
+  setuptools,
+  # Python dependencies
+  scipy,
+  networkx,
+  rustworkx,
+  autograd,
+  appdirs,
+  autoray,
+  cachetools,
+  requests,
+  tomlkit,
+  typing-extensions,
+  packaging,
+  diastatic-malt,
+  numpy,
+  # test
+  jax, # only full support for 0.6.0
+  jaxlib,
+  optax,
+  pytestCheckHook,
+  sybil,
+  flaky,
+  matplotlib,
+}:
+
+buildPythonPackage rec {
+  pname = "pennylane";
+  version = "0.43.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "PennyLaneAI";
+    repo = "pennylane";
+    tag = "v${version}";
+    hash = "sha256-in57w19nWUUqVhK63ObQ3HSnphKmcmw8feqh/Aypm7c=";
+  };
+
+  build-system = [ setuptools ];
+
+  pythonRelaxDeps = true;
+
+  dependencies = [
+    scipy
+    networkx
+    rustworkx
+    autograd
+    appdirs
+    autoray
+    cachetools
+    requests
+    tomlkit
+    typing-extensions
+    packaging
+    diastatic-malt
+    numpy
+  ];
+
+  pythonRemoveDeps = [
+    "pennylane-lightning" # Circular runtime only dependency
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    matplotlib
+    sybil
+    flaky
+    jax
+    jaxlib
+    optax
+  ];
+
+  # Tests are very time consuming and many will fail since it only supports jax and jaxlib 0.6.0
+  doCheck = false;
+
+  pythonImportsCheck = [ "pennylane" ];
+
+  meta = {
+    homepage = "https://pennylane.ai";
+    changelog = "https://github.com/PennyLaneAI/pennylane/releases/tag/${src.tag}";
+    description = "Python framework for quantum programming";
+    teams = [ lib.teams.quantum ];
+    license = lib.licenses.asl20;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 47b65cef6df2..4fd746e21706 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11986,6 +11986,8 @@ self: super: with self; {
 
   pendulum = callPackage ../development/python-modules/pendulum { };
 
+  pennylane = callPackage ../development/python-modules/pennylane { };
+
   pentapy = callPackage ../development/python-modules/pentapy { };
 
   pep440 = callPackage ../development/python-modules/pep440 { };
