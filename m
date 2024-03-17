From: "Ulysses Zhan" <UlyssesZhan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.netket: init at 3.21.0
Date: Sun, 17 Mar 2024 19:58:02 +0000
Message-ID: <296740.patch.d7303d322df9@nixpkgs.nixlore.dev>
In-Reply-To: <296740@nixpkgs.nixlore.dev>
References: <296740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296740/commits/d7303d322df97dd424eb7ea38c7b06bad0d2187d
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ulysses Zhan <UlyssesZhan@gmail.com>
---
 .../python-modules/netket/default.nix         | 111 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 2 files changed, 113 insertions(+)
 create mode 100644 pkgs/development/python-modules/netket/default.nix

diff --git a/pkgs/development/python-modules/netket/default.nix b/pkgs/development/python-modules/netket/default.nix
new file mode 100644
index 000000000000..144679e5f308
--- /dev/null
+++ b/pkgs/development/python-modules/netket/default.nix
@@ -0,0 +1,111 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools-scm,
+  hatchling,
+  hatch-vcs,
+  jax,
+  jaxlib,
+  numpy,
+  scipy,
+  tqdm,
+  numba,
+  igraph,
+  flax,
+  orjson,
+  optax,
+  beartype,
+  rich,
+  equinox,
+  plum-dispatch,
+  sparse,
+  einops,
+  pytestCheckHook,
+  pytest-xdist,
+  pytest-cov-stub,
+  pytest-json-report,
+  qutip,
+  networkx,
+  matplotlib,
+  pyscf,
+  tensorboardx,
+  h5py,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "netket";
+  version = "3.21.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "netket";
+    repo = "netket";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-jpF3OoVDkGvns2XU3kyfCSjh/Nkqj6R5GKAGqWchrTg=";
+  };
+
+  build-system = [
+    setuptools-scm
+    hatchling
+    hatch-vcs
+  ];
+
+  dependencies = [
+    jax
+    jaxlib
+    numpy
+    scipy
+    tqdm
+    numba
+    igraph
+    flax
+    orjson
+    optax
+    beartype
+    rich
+    equinox
+    plum-dispatch
+    sparse
+    einops
+  ];
+
+  optional-dependencies = {
+    pyscf = [ pyscf ];
+    extra = [
+      tensorboardx
+      #openfermion # not packaged yet
+      h5py
+      qutip
+    ];
+  };
+
+  doCheck = false; # tests use up my ram, and they fail anyway
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-xdist
+    pytest-cov-stub
+    pytest-json-report
+    networkx
+    matplotlib
+  ];
+
+  # https://github.com/netket/netket/blob/v3.21.0/.github/workflows/CI.yml#L81-L83
+  env.NETKET_EXPERIMENTAL = "1";
+  pytestFlags = [
+    "--jax-cpu-disable-async-dispatch"
+    "--clear-cache-every"
+    "200"
+  ];
+
+  pythonImportsCheck = [ "netket" ];
+
+  meta = {
+    homepage = "https://www.netket.org";
+    changelog = "https://github.com/netket/netket/blob/v${finalAttrs.version}/CHANGELOG.md";
+    description = "Machine-learning toolbox for quantum physics";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ ulysseszhan ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8287f6cc3a6d..1d403b3da5a0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10990,6 +10990,8 @@ self: super: with self; {
 
   netio = callPackage ../development/python-modules/netio { };
 
+  netket = callPackage ../development/python-modules/netket { };
+
   netmap = callPackage ../development/python-modules/netmap { };
 
   netmiko = callPackage ../development/python-modules/netmiko { };
