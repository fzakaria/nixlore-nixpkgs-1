From: "Allison Bentley" <allison@bentley.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/19] python3Packages.hyperspy: init at 2.3.0
Date: Fri, 30 May 2025 21:30:16 +0000
Message-ID: <412482.patch.09ddb2066ac3@nixpkgs.nixlore.dev>
In-Reply-To: <412482@nixpkgs.nixlore.dev>
References: <412482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412482/commits/09ddb2066ac335087778d61365c657843957a75a
X-GitHub-Login: hcenge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/hyperspy/default.nix       | 80 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 82 insertions(+)
 create mode 100644 pkgs/development/python-modules/hyperspy/default.nix

diff --git a/pkgs/development/python-modules/hyperspy/default.nix b/pkgs/development/python-modules/hyperspy/default.nix
new file mode 100644
index 000000000000..079496e4960d
--- /dev/null
+++ b/pkgs/development/python-modules/hyperspy/default.nix
@@ -0,0 +1,80 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pythonOlder,
+
+  setuptools,
+  setuptools-scm,
+
+  cloudpickle,
+  dask,
+  importlib-metadata,
+  jinja2,
+  matplotlib,
+  natsort,
+  numpy,
+  packaging,
+  pint,
+  prettytable,
+  pyyaml,
+  rosettasciio,
+  scikit-image,
+  scipy,
+  sympy,
+  tqdm,
+  traits,
+}:
+
+buildPythonPackage rec {
+  pname = "hyperspy";
+  version = "2.3.0";
+
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = pname;
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-s2HJu+Wtfhj1rQX0FhfaH0yMqpIecjtNwAEVJETIzUQ=";
+  };
+
+  disabled = pythonOlder "3.9";
+
+  buildInputs = [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = [
+    cloudpickle
+    dask
+    importlib-metadata
+    jinja2
+    matplotlib
+    natsort
+    numpy
+    packaging
+    pint
+    prettytable
+    pyyaml
+    rosettasciio
+    scikit-image
+    scipy
+    sympy
+    tqdm
+    traits
+  ];
+
+  pythonImportsCheck = [ "hyperspy" ];
+
+  meta = with lib; {
+    description = "Open source Python framework for exploring, visualizing and analyzing multi-dimensional data";
+    homepage = "https://hyperspy.org";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [
+      classic-ally
+      hcenge
+    ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0ee9d0581129..f49827b44a45 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6604,6 +6604,8 @@ self: super: with self; {
 
   hyperscan = callPackage ../development/python-modules/hyperscan { };
 
+  hyperspy = callPackage ../development/python-modules/hyperspy { };
+
   hypothesis = callPackage ../development/python-modules/hypothesis { };
 
   hypothesis-auto = callPackage ../development/python-modules/hypothesis-auto { };
