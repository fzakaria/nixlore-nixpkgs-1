From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python312Packages.awkward-pandas: init at 2023.8.0
Date: Thu, 07 Nov 2024 22:58:59 +0000
Message-ID: <354346.patch.f002b218c2a4@nixpkgs.nixlore.dev>
In-Reply-To: <354346@nixpkgs.nixlore.dev>
References: <354346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354346/commits/f002b218c2a408e3bb6e7d77bc9b8b2cf9e98701
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/awkward-pandas/default.nix | 49 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/development/python-modules/awkward-pandas/default.nix

diff --git a/pkgs/development/python-modules/awkward-pandas/default.nix b/pkgs/development/python-modules/awkward-pandas/default.nix
new file mode 100644
index 000000000000..fca22d234dee
--- /dev/null
+++ b/pkgs/development/python-modules/awkward-pandas/default.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+
+  # build-system
+  hatch-vcs,
+  hatchling,
+
+  # dependencies
+  awkward,
+  pandas,
+}:
+
+buildPythonPackage rec {
+  pname = "awkward-pandas";
+  version = "2023.8.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "awkward_pandas";
+    inherit version;
+    hash = "sha256-Vre3NSQVAkI6ya+0nbDdO7WQWlGlPN/kdunUMWqXX94=";
+  };
+
+  build-system = [
+    hatch-vcs
+    hatchling
+  ];
+
+  dependencies = [
+    awkward
+    pandas
+  ];
+
+  pythonImportsCheck = [
+    "awkward_pandas"
+  ];
+
+  # There are no tests in the Pypi archive
+  doCheck = false;
+
+  meta = {
+    description = "Awkward Array Pandas Extension";
+    homepage = "https://pypi.org/project/awkward-pandas/";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f4d6dea86887..b3199aac6d7e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1087,6 +1087,8 @@ self: super: with self; {
     inherit (pkgs) cmake ninja;
   };
 
+  awkward-pandas = callPackage ../development/python-modules/awkward-pandas { };
+
   aws-adfs = callPackage ../development/python-modules/aws-adfs { };
 
   aws-encryption-sdk = callPackage ../development/python-modules/aws-encryption-sdk { };
