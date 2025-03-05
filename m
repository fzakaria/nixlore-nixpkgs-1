From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python312Packages.flowjax: init at 17.1.1
Date: Wed, 05 Mar 2025 15:34:25 +0000
Message-ID: <387320.patch.70686a808a3b@nixpkgs.nixlore.dev>
In-Reply-To: <387320@nixpkgs.nixlore.dev>
References: <387320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387320/commits/70686a808a3be0f197ce53eb1c0cea94194f2371
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/flowjax/default.nix        | 65 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 67 insertions(+)
 create mode 100644 pkgs/development/python-modules/flowjax/default.nix

diff --git a/pkgs/development/python-modules/flowjax/default.nix b/pkgs/development/python-modules/flowjax/default.nix
new file mode 100644
index 000000000000..c8a3a4ebd1f6
--- /dev/null
+++ b/pkgs/development/python-modules/flowjax/default.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  hatchling,
+
+  # dependencies
+  equinox,
+  jax,
+  jaxtyping,
+  optax,
+  paramax,
+  tqdm,
+
+  # tests
+  beartype,
+  numpyro,
+  pytest-xdist,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "flowjax";
+  version = "17.1.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "danielward27";
+    repo = "flowjax";
+    tag = "v${version}";
+    hash = "sha256-CLtkO7Lr+FpC/RHnqDSmevpJ3/3EfuILrQSbcdNTqsI=";
+  };
+
+  build-system = [
+    hatchling
+  ];
+
+  dependencies = [
+    equinox
+    jax
+    jaxtyping
+    optax
+    paramax
+    tqdm
+  ];
+
+  pythonImportsCheck = [ "flowjax" ];
+
+  nativeCheckInputs = [
+    beartype
+    numpyro
+    pytest-xdist
+    pytestCheckHook
+  ];
+
+  meta = {
+    description = "Distributions, bijections and normalizing flows using Equinox and JAX";
+    homepage = "https://github.com/danielward27/flowjax";
+    changelog = "https://github.com/danielward27/flowjax/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8656a88b2547..de00c9d97ee5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4934,6 +4934,8 @@ self: super: with self; {
 
   flower = callPackage ../development/python-modules/flower { };
 
+  flowjax = callPackage ../development/python-modules/flowjax { };
+
   flowlogs-reader = callPackage ../development/python-modules/flowlogs-reader { };
 
   flowmc = callPackage ../development/python-modules/flowmc { };
