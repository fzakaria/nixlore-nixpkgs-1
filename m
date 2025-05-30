From: "Allison Bentley" <allison@bentley.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/19] python3Packages.orix: init at 0.13.3
Date: Fri, 30 May 2025 21:30:13 +0000
Message-ID: <412482.patch.b752a1bc6ad7@nixpkgs.nixlore.dev>
In-Reply-To: <412482@nixpkgs.nixlore.dev>
References: <412482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412482/commits/b752a1bc6ad7517af99dfebaec2317922d84193b
X-GitHub-Login: hcenge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/orix/default.nix           | 73 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 75 insertions(+)
 create mode 100644 pkgs/development/python-modules/orix/default.nix

diff --git a/pkgs/development/python-modules/orix/default.nix b/pkgs/development/python-modules/orix/default.nix
new file mode 100644
index 000000000000..83f821560e2b
--- /dev/null
+++ b/pkgs/development/python-modules/orix/default.nix
@@ -0,0 +1,73 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pythonOlder,
+
+  hatchling,
+
+  dask,
+  diffpy-structure,
+  h5py,
+  matplotlib,
+  numba,
+  numpy,
+  pooch,
+  pycifrw,
+  scipy,
+  tqdm,
+  typing-extensions,
+  matplotlib-scalebar,
+}:
+
+buildPythonPackage rec {
+  pname = "orix";
+  version = "0.13.3";
+
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "pyxem";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-nXLRdv96fkq5ADlgoGzFKJudD+aRH/gdCbipDcqj0x0=";
+  };
+
+  postPatch = ''
+    # Ignore pinned versions
+    sed -i "s/\"\(.*\)\(==\|>=\).*\"/\"\1\"/g" pyproject.toml
+  '';
+
+  disabled = pythonOlder "3.10";
+
+  buildInputs = [
+    hatchling
+  ];
+
+  dependencies = [
+    dask
+    diffpy-structure
+    h5py
+    matplotlib
+    numba
+    numpy
+    pooch
+    pycifrw
+    scipy
+    tqdm
+    typing-extensions
+    matplotlib-scalebar
+  ];
+
+  pythonImportsCheck = [ "orix" ];
+
+  meta = with lib; {
+    description = "An open-source Python library for analysing orientations and crystal symmetry";
+    homepage = "https://github.com/pyxem/orix";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [
+      classic-ally
+      hcenge
+    ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 046dd84c52e5..0f1d84cd94a3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10665,6 +10665,8 @@ self: super: with self; {
 
   orgparse = callPackage ../development/python-modules/orgparse { };
 
+  orix = callPackage ../development/python-modules/orix { };
+
   orjson = callPackage ../development/python-modules/orjson { };
 
   orm = callPackage ../development/python-modules/orm { };
