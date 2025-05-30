From: "Allison Bentley" <allison@bentley.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/19] python3Packages.exspy: init at 0.3.2
Date: Fri, 30 May 2025 21:30:18 +0000
Message-ID: <412482.patch.a4f92effc82a@nixpkgs.nixlore.dev>
In-Reply-To: <412482@nixpkgs.nixlore.dev>
References: <412482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412482/commits/a4f92effc82aa831dc889adf9cc052ce2033bd66
X-GitHub-Login: hcenge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/exspy/default.nix          | 72 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 74 insertions(+)
 create mode 100644 pkgs/development/python-modules/exspy/default.nix

diff --git a/pkgs/development/python-modules/exspy/default.nix b/pkgs/development/python-modules/exspy/default.nix
new file mode 100644
index 000000000000..f148eb4c8b98
--- /dev/null
+++ b/pkgs/development/python-modules/exspy/default.nix
@@ -0,0 +1,72 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pythonOlder,
+
+  setuptools,
+  setuptools-scm,
+
+  dask,
+  hyperspy,
+  matplotlib,
+  numpy,
+  pint,
+  pooch,
+  prettytable,
+  requests,
+  scipy,
+  traits,
+  h5py,
+}:
+
+buildPythonPackage rec {
+  pname = "exspy";
+  version = "0.3.2";
+
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "hyperspy";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-llU5FwSmDbpEFCF9Vw8eEcSZcF9sm8Mk2lF98Ou94cI=";
+  };
+
+  disabled = pythonOlder "3.9";
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = [
+    dask
+    hyperspy
+    matplotlib
+    numpy
+    pint
+    pooch
+    prettytable
+    requests
+    scipy
+    traits
+    h5py
+  ];
+
+  preInstallCheck = ''
+    export HOME=$(mktemp -d)
+  '';
+
+  pythonImportsCheck = [ "exspy" ];
+
+  meta = with lib; {
+    description = "Helping with the analysis of X-rays Energy Dispersive Spectroscopy (EDS) and Electron Energy Loss Spectroscopy (EELS) with the HyperSpy library";
+    homepage = "https://hyperspy.org/exspy/";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [
+      classic-ally
+      hcenge
+    ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2e844bdeff86..44f3a6ea95e7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4711,6 +4711,8 @@ self: super: with self; {
 
   exrex = callPackage ../development/python-modules/exrex { };
 
+  exspy = callPackage ../development/python-modules/exspy { };
+
   extension-helpers = callPackage ../development/python-modules/extension-helpers { };
 
   extract-msg = callPackage ../development/python-modules/extract-msg { };
