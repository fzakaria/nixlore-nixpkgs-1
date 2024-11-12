From: "Federico Beffa" <beffa@fbengineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] python3Packages.kfactory: init at 0.21.7
Date: Tue, 12 Nov 2024 19:52:58 +0000
Message-ID: <355499.patch.2f21f6c2f5cf@nixpkgs.nixlore.dev>
In-Reply-To: <355499@nixpkgs.nixlore.dev>
References: <355499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355499/commits/2f21f6c2f5cfe28e6e98f9060b649604bd320014
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/kfactory/default.nix       | 90 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 92 insertions(+)
 create mode 100644 pkgs/development/python-modules/kfactory/default.nix

diff --git a/pkgs/development/python-modules/kfactory/default.nix b/pkgs/development/python-modules/kfactory/default.nix
new file mode 100644
index 000000000000..fe2a8dc19585
--- /dev/null
+++ b/pkgs/development/python-modules/kfactory/default.nix
@@ -0,0 +1,90 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pytestCheckHook,
+  setuptools_scm,
+  wheel,
+  klayout,
+  aenum,
+  cachetools,
+  gitpython,
+  loguru,
+  pydantic,
+  pydantic-settings,
+  rectangle-packer,
+  requests,
+  ruamel-yaml-string,
+  scipy,
+  tomli,
+  toolz,
+  typer,
+  numpy,
+  ruamel-yaml,
+}:
+
+buildPythonPackage rec {
+  pname = "kfactory";
+  version = "0.21.7";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "gdsfactory";
+    repo = "kfactory";
+    rev = "v${version}";
+    sha256 = "sha256-VLhAJ5rOBKEO1FDCnlaseA+SmrMSoyS+BaEzjdHm59Y=";
+  };
+
+  nativeBuildInputs = [
+    setuptools_scm
+    tomli
+    wheel
+  ];
+
+  pythonRemoveDeps = [
+    "klayout"
+  ];
+
+  buildInputs = [
+    klayout
+  ];
+
+  propagatedBuildInputs = [
+    aenum
+    cachetools
+    gitpython
+    loguru
+    numpy
+    pydantic
+    pydantic-settings
+    rectangle-packer
+    requests
+    ruamel-yaml
+    ruamel-yaml-string
+    scipy
+    tomli
+    toolz
+    typer
+  ];
+
+  postInstall = ''
+    ln -s "${klayout}/lib/pymod/klayout" "$out/lib/python$(python -V | sed -E 's/Python ([0-9]+\.[0-9]+).*/\1/')/site-packages/klayout"
+  '';
+
+  pythonImportsCheck = [ "kfactory" ];
+
+  doCheck = true;
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  disabledTestPaths = [
+    "tests/test_pdk.py"
+  ];
+
+  meta = with lib; {
+    description = "KLayout API implementation of gdsfactory";
+    homepage = "https://github.com/gdsfactory/kfactory";
+    license = licenses.mit;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e191d46a45c4..ab290ceb3fc8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6858,6 +6858,8 @@ self: super: with self; {
     inherit (pkgs) keyutils;
   };
 
+  kfactory = callPackage ../development/python-modules/kfactory { };
+
   khanaa = callPackage ../development/python-modules/khanaa {};
 
   kicad = toPythonModule (pkgs.kicad.override {
