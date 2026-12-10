From: "charps" <charps@charps.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.dedalus: init at 3.0.5
Date: Thu, 10 Dec 2026 07:28:17 +0000
Message-ID: <600199.patch.c27e2aaa4449@nixpkgs.nixlore.dev>
In-Reply-To: <600199@nixpkgs.nixlore.dev>
References: <600199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600199/commits/c27e2aaa44490fd4a5639ee05a99e64a46d3adcd
X-GitHub-Login: Bailey-Moir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/dedalus/default.nix        | 117 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 2 files changed, 119 insertions(+)
 create mode 100644 pkgs/development/python-modules/dedalus/default.nix

diff --git a/pkgs/development/python-modules/dedalus/default.nix b/pkgs/development/python-modules/dedalus/default.nix
new file mode 100644
index 000000000000..036440d9ea36
--- /dev/null
+++ b/pkgs/development/python-modules/dedalus/default.nix
@@ -0,0 +1,117 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # Non-python deps
+  openmpi,
+  fftw,
+
+  # Build-time deps
+  cython,
+  setuptools,
+  wheel,
+
+  # Runtime deps
+  docopt,
+  h5py,
+  matplotlib,
+  numexpr,
+  scipy,
+  xarray,
+
+  # Build- & runtime deps
+  mpi4py,
+  numpy,
+
+  # Test-runner deps
+  pytest,
+  pytest-benchmark,
+  pytest-cov,
+  pytest-xdist,
+}:
+
+let
+  fftw' = fftw.override { enableMpi = true; };
+in
+buildPythonPackage (finalAttrs: {
+  pname = "dedalus";
+  version = "3.0.5";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "DedalusProject";
+    repo = "dedalus";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-/XooCYiA2NdPS9Djzwe4SymPnZNNpfYoGHKxd68kSmc=";
+  };
+
+  env = {
+    FFTW_PATH = "${lib.getDev fftw'}";
+    MPI_PATH = "${lib.getDev openmpi}";
+    CC = "${openmpi}/bin/mpicc";
+    OMP_NUM_THREADS = 1;
+    NUMEXPR_MAX_THREADS = 1;
+  };
+
+  buildInputs = [
+    openmpi
+    fftw'
+  ];
+
+  build-system = [
+    cython
+    mpi4py
+    numpy
+    setuptools
+    wheel
+  ];
+
+  dependencies = [
+    docopt
+    # NOTE: Supposed to use h5py with parallel HDF5 (MPI), but nixpkgs' h5py uses serial HDF (no MPI), so distributed/multi-process file output may not work.
+    h5py
+    matplotlib
+    mpi4py
+    numexpr
+    numpy
+    scipy
+    xarray
+  ];
+
+  doCheck = true;
+
+  pythonRemoveDeps = [
+    "py"
+    "pytest"
+    "pytest-benchmark"
+    "pytest-cov"
+    "pytest-xdist"
+  ];
+
+  nativeCheckInputs = [
+    pytest
+    pytest-benchmark
+    pytest-cov
+    pytest-xdist
+  ];
+
+  checkPhase = ''
+    runHook preCheck
+    mkdir -p "$TMPDIR/dedalus-tests" && cd "$TMPDIR/dedalus-tests"
+    python -m dedalus test
+    runHook postCheck
+  '';
+
+  pythonImportsCheck = [ "dedalus" ];
+
+  meta = {
+    description = "A flexible framework for solving PDEs with modern spectral methods";
+    longDescription = "Dedalus is a flexible framework for solving partial differential equations using modern spectral methods. The code is open-source and developed by a team of researchers studying astrophysical, geophysical, and biological fluid dynamics.";
+    homepage = "https://dedalus-project.github.io/";
+    changelog = "https://github.com/DedalusProject/dedalus/releases/tag/v${finalAttrs.version}";
+    downloadPage = "https://github.com/DedalusProject/dedalus";
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [ charps ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 62caea454682..69aa1747641c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4336,6 +4336,8 @@ self: super: with self; {
 
   decorator = callPackage ../development/python-modules/decorator { };
 
+  dedalus = callPackage ../development/python-modules/dedalus { };
+
   dedupe = callPackage ../development/python-modules/dedupe { };
 
   dedupe-levenshtein-search = callPackage ../development/python-modules/dedupe-levenshtein-search { };
