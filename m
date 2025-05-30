From: "Allison Bentley" <allison@bentley.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/19] python3Packages.diffpy-structure: init at 3.3.0
Date: Fri, 30 May 2025 21:30:11 +0000
Message-ID: <412482.patch.2323c6e6d0e7@nixpkgs.nixlore.dev>
In-Reply-To: <412482@nixpkgs.nixlore.dev>
References: <412482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412482/commits/2323c6e6d0e7a28074933b676b758e41e247d87a
X-GitHub-Login: hcenge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../diffpy-structure/default.nix              | 55 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  3 +
 2 files changed, 58 insertions(+)
 create mode 100644 pkgs/development/python-modules/diffpy-structure/default.nix

diff --git a/pkgs/development/python-modules/diffpy-structure/default.nix b/pkgs/development/python-modules/diffpy-structure/default.nix
new file mode 100644
index 000000000000..7caea27b337d
--- /dev/null
+++ b/pkgs/development/python-modules/diffpy-structure/default.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pythonOlder,
+
+  setuptools,
+  setuptools-git-versioning,
+
+  numpy,
+  pycifrw,
+}:
+
+buildPythonPackage rec {
+  pname = "diffpy.structure";
+  version = "3.3.0";
+
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "diffpy";
+    repo = pname;
+    rev = version;
+    hash = "sha256-GB/Ps38Dt0saA516ILSNc90N/P5/AK6VeSxotGhoRxA=";
+  };
+
+  postPatch = ''
+    # Ignore pinned versions
+    sed -i "s/\"\(.*\)\(==\|>=\).*\"/\"\1\"/g" pyproject.toml
+  '';
+
+  disabled = pythonOlder "3.11";
+
+  build-system = [
+    setuptools
+    setuptools-git-versioning
+  ];
+
+  dependencies = [
+    numpy
+    pycifrw
+  ];
+
+  pythonImportsCheck = [ "diffpy.structure" ];
+
+  meta = with lib; {
+    description = "Provides objects for storing atomic coordinates, displacement parameters and other crystal structure data. diffpy.structure supports import and export of structure data in several structure formats such as CIF, PDB, and xyz.";
+    homepage = "https://github.com/diffpy/diffpy.structure";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [
+      classic-ally
+      hcenge
+    ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0439ba4ca3d5..7c33b3050bb6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3499,6 +3499,9 @@ self: super: with self; {
 
   diffimg = callPackage ../development/python-modules/diffimg { };
 
+  diffpy-structure = callPackage ../development/python-modules/diffpy-structure { };
+
+
   diffsync = callPackage ../development/python-modules/diffsync { };
 
   diffusers = callPackage ../development/python-modules/diffusers { };
