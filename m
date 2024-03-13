From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python3Packages.daltonlens: init at 0.1.5
Date: Wed, 13 Mar 2024 11:10:54 +0000
Message-ID: <295583.patch.374bc9c89fc8@nixpkgs.nixlore.dev>
In-Reply-To: <295583@nixpkgs.nixlore.dev>
References: <295583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295583/commits/374bc9c89fc8d129147820dd3c4a98efa771eabe
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/daltonlens/default.nix     | 42 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/development/python-modules/daltonlens/default.nix

diff --git a/pkgs/development/python-modules/daltonlens/default.nix b/pkgs/development/python-modules/daltonlens/default.nix
new file mode 100644
index 000000000000..200f7caac90b
--- /dev/null
+++ b/pkgs/development/python-modules/daltonlens/default.nix
@@ -0,0 +1,42 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, pythonOlder
+, setuptools
+, setuptools-git
+, numpy
+, pillow
+}:
+
+buildPythonPackage rec {
+  version = "0.1.5";
+  pname = "daltonlens";
+  disabled = pythonOlder "3.7";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-T7fXlRdFtcVw5WURPqZhCmulUi1ZnCfCXgcLtTHeNas=";
+  };
+
+  buildInputs = [
+    setuptools
+    setuptools-git
+  ];
+
+  propagatedBuildInputs = [
+    numpy
+    pillow
+  ];
+
+  pythonImportsCheck = [
+    "daltonlens"
+  ];
+
+  meta = with lib; {
+    description = "R&D companion package for the desktop application DaltonLens";
+    homepage = "https://github.com/DaltonLens/DaltonLens-Python";
+    license = licenses.mit;
+    maintainers = with maintainers; [ aleksana ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9258f8652160..c0deb8daeb7c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2622,6 +2622,8 @@ self: super: with self; {
 
   dalle-mini = callPackage ../development/python-modules/dalle-mini { };
 
+  daltonlens = callPackage ../development/python-modules/daltonlens { };
+
   daphne = callPackage ../development/python-modules/daphne { };
 
   daqp = callPackage ../development/python-modules/daqp { };
