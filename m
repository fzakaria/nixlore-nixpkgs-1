From: "Hugo Herter" <git@hugoherter.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] python312Packages.cut-cross-entropy: init at 25.3.1
Date: Mon, 10 Mar 2025 16:13:38 +0000
Message-ID: <388735.patch.ac3441361a9d@nixpkgs.nixlore.dev>
In-Reply-To: <388735@nixpkgs.nixlore.dev>
References: <388735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388735/commits/ac3441361a9d2de4b68f54c48dc1978960a3a37b
X-GitHub-Login: hoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: OTABI Tomoya <tomoya.otabi@gmail.com>
---
 .../cut-cross-entropy/default.nix             | 83 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 85 insertions(+)
 create mode 100644 pkgs/development/python-modules/cut-cross-entropy/default.nix

diff --git a/pkgs/development/python-modules/cut-cross-entropy/default.nix b/pkgs/development/python-modules/cut-cross-entropy/default.nix
new file mode 100644
index 000000000000..df404e9c508a
--- /dev/null
+++ b/pkgs/development/python-modules/cut-cross-entropy/default.nix
@@ -0,0 +1,83 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  setuptools,
+  setuptools-scm,
+
+  # dependencies
+  torch,
+  triton,
+
+  # optional-dependencies
+  accelerate,
+  datasets,
+  fire,
+  huggingface-hub,
+  pandas,
+  pytestCheckHook,
+  pythonAtLeast,
+  tqdm,
+  transformers,
+}:
+
+buildPythonPackage {
+  pname = "cut-cross-entropy";
+  version = "25.3.1";
+  pyproject = true;
+
+  # The `ml-cross-entropy` Pypi comes from a third-party.
+  # Apple recommends installing from the repo's main branch directly
+  src = fetchFromGitHub {
+    owner = "apple";
+    repo = "ml-cross-entropy";
+    rev = "24fbe4b5dab9a6c250a014573613c1890190536c"; # no tags
+    hash = "sha256-BVPon+T7chkpozX/IZU3KZMw1zRzlYVvF/22JWKjT2Y=";
+  };
+
+  # Python 3.13 support requires PyTorch 2.6, which is not merged into master yet
+  # https://github.com/NixOS/nixpkgs/pull/377785
+  disabled = pythonAtLeast "3.13";
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = [
+    torch
+    triton
+  ];
+
+  optional-dependencies = {
+    transformers = [ transformers ];
+    all = [
+      accelerate
+      datasets
+      fire
+      huggingface-hub
+      pandas
+      tqdm
+      transformers
+    ];
+    # `deepspeed` is not yet packaged in nixpkgs
+    # ++ lib.optionals (!stdenv.isDarwin) [
+    #   deepspeed
+    # ];
+  };
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [
+    "cut_cross_entropy"
+  ];
+
+  meta = {
+    description = "Memory-efficient cross-entropy loss implementation using Cut Cross-Entropy (CCE)";
+    homepage = "https://github.com/apple/ml-cross-entropy";
+    license = lib.licenses.aml;
+    maintainers = with lib.maintainers; [ hoh ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e1419c3fe8f7..dfce50496beb 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3042,6 +3042,8 @@ self: super: with self; {
 
   customtkinter = callPackage ../development/python-modules/customtkinter { };
 
+  cut-cross-entropy = callPackage ../development/python-modules/cut-cross-entropy { };
+
   cvelib = callPackage ../development/python-modules/cvelib { };
 
   cvss = callPackage ../development/python-modules/cvss { };
