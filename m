From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.pyhealth: init at 2.0.1
Date: Mon, 28 Apr 2025 19:06:17 +0000
Message-ID: <402600.patch.306920fa3983@nixpkgs.nixlore.dev>
In-Reply-To: <402600@nixpkgs.nixlore.dev>
References: <402600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402600/commits/306920fa398337545e91168d3725073c5c85c027
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyhealth/default.nix       | 118 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 2 files changed, 120 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyhealth/default.nix

diff --git a/pkgs/development/python-modules/pyhealth/default.nix b/pkgs/development/python-modules/pyhealth/default.nix
new file mode 100644
index 000000000000..8d8b167f0b4b
--- /dev/null
+++ b/pkgs/development/python-modules/pyhealth/default.nix
@@ -0,0 +1,118 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  hatchling,
+
+  # dependencies
+  accelerate,
+  dask,
+  einops,
+  #linear-attention-transformer,
+  litdata,
+  mne,
+  more-itertools,
+  narwhals,
+  networkx,
+  numpy,
+  #ogb,
+  orjson,
+  pandas,
+  peft,
+  platformdirs,
+  polars,
+  pyarrow,
+  pydantic,
+  rdkit,
+  scikit-learn,
+  torch,
+  torchvision,
+  tqdm,
+  transformers,
+  urllib3,
+
+  # checkInputs
+  pytestCheckHook,
+  writableTmpDirAsHomeHook,
+
+  # optional-dependencies.nlp
+  rapidfuzz,
+  nltk,
+  rouge-score,
+}:
+
+buildPythonPackage rec {
+  pname = "pyhealth";
+  version = "2.0.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "sunlabuiuc";
+    repo = "PyHealth";
+    tag = "v${version}";
+    hash = "sha256-8JpDwtMmfdDLegeq6jNiiTh0MmLjefsfshPHB8d5jyY=";
+  };
+
+  build-system = [
+    hatchling
+  ];
+
+  dependencies = [
+    accelerate
+    dask
+    einops
+    #linear-attention-transformer
+    litdata
+    mne
+    more-itertools
+    narwhals
+    networkx
+    numpy
+    #ogb
+    orjson
+    pandas
+    peft
+    platformdirs
+    polars
+    pyarrow
+    pydantic
+    rdkit
+    scikit-learn
+    torch
+    torchvision
+    tqdm
+    transformers
+    urllib3
+  ] ++ dask.optional-dependencies.complete;
+
+  passthru.optional-dependencies.nlp = [
+    rapidfuzz
+    nltk
+    rouge-score
+  ];
+
+  pythonRelaxDeps = true;
+
+  # Nixpkgs rdkit does not create a -dist-info directory site-packages:
+  #pythonRemoveDeps = [ "rdkit" ];
+  pythonRemoveDeps = [ "rdkit" "ogb" "linear-attention-transformer" ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    writableTmpDirAsHomeHook
+  ];
+
+  # tries to write to $HOME
+  pythonImportsCheck = [
+    "pyhealth"
+  ];
+
+  meta = {
+    description = "Deep learning toolkit for healthcare applications";
+    homepage = "https://pyhealth.readthedocs.io";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ bcdarwin ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e3d938aa4d96..1af75456d5a5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14718,6 +14718,8 @@ self: super: with self; {
 
   pyhdfe = callPackage ../development/python-modules/pyhdfe { };
 
+  pyhealth = callPackage ../development/python-modules/pyhealth { };
+
   pyheck = callPackage ../development/python-modules/pyheck { };
 
   pyhelty = callPackage ../development/python-modules/pyhelty { };
