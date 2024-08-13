From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.medvol: init at 0.0.15
Date: Tue, 13 Aug 2024 20:31:06 +0000
Message-ID: <334471.patch.879717af9459@nixpkgs.nixlore.dev>
In-Reply-To: <334471@nixpkgs.nixlore.dev>
References: <334471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334471/commits/879717af94590275594975dcf594a804005d1e54
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/medvol/default.nix         | 43 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/development/python-modules/medvol/default.nix

diff --git a/pkgs/development/python-modules/medvol/default.nix b/pkgs/development/python-modules/medvol/default.nix
new file mode 100644
index 000000000000..79eec9d2cb64
--- /dev/null
+++ b/pkgs/development/python-modules/medvol/default.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  buildPythonPackage,
+  pythonOlder,
+  fetchFromGitHub,
+  setuptools,
+  numpy,
+  simpleitk,
+}:
+
+buildPythonPackage rec {
+  pname = "medvol";
+  version = "0.0.15";
+  pyproject = true;
+
+  disabled = pythonOlder "3.8";
+
+  src = fetchFromGitHub {
+    owner = "MIC-DKFZ";
+    repo = "medvol";
+    rev = "v${version}";
+    hash = "sha256-JOw0ODx5yuBY5FyXy9z5C/NE/iok5GwiInalgXW/1J8=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    numpy
+    simpleitk
+  ];
+
+  doCheck = false; # no tests
+
+  pythonImportsCheck = [ "medvol" ];
+
+  meta = {
+    description = "Wrapper for loading medical 3D image volumes such as NIFTI or NRRD images";
+    homepage = "https://github.com/MIC-DKFZ/medvol";
+    changelog = "https://github.com/MIC-DKFZ/MedVol/releases/tag/v${version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ bcdarwin ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b98b90954c29..01b118d830b7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7975,6 +7975,8 @@ self: super: with self; {
 
   medpy = callPackage ../development/python-modules/medpy { };
 
+  medvol = callPackage ../development/python-modules/medvol { };
+
   meeko = callPackage ../development/python-modules/meeko { };
 
   meep = callPackage ../development/python-modules/meep { };
