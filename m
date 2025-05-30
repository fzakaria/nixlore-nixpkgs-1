From: "Allison Bentley" <allison@bentley.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/19] python3Packages.ncempy: init at 1.12
Date: Fri, 30 May 2025 21:30:22 +0000
Message-ID: <412482.patch.080de4dfe49f@nixpkgs.nixlore.dev>
In-Reply-To: <412482@nixpkgs.nixlore.dev>
References: <412482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412482/commits/080de4dfe49f8c31ed72e6f8d684a7f1b3051d16
X-GitHub-Login: hcenge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ncempy/default.nix         | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/ncempy/default.nix

diff --git a/pkgs/development/python-modules/ncempy/default.nix b/pkgs/development/python-modules/ncempy/default.nix
new file mode 100644
index 000000000000..bb6ada34c87f
--- /dev/null
+++ b/pkgs/development/python-modules/ncempy/default.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  numpy,
+  scipy,
+  matplotlib,
+  h5py,
+}:
+
+buildPythonPackage rec {
+  pname = "ncempy";
+  version = "1.12";
+
+  src = fetchFromGitHub {
+    owner = "ercius";
+    repo = "openNCEM";
+    rev = "v${version}";
+    hash = "sha256-f5jI864sirV0o5R9TuMZkSOJE04U10iSUJAvb6b5OHg=";
+  };
+
+  dependencies = [
+    numpy
+    scipy
+    matplotlib
+    h5py
+  ];
+
+  pythonImportsCheck = [ "ncempy" ];
+
+  meta = with lib; {
+    description = "A collection of packages and tools for electron microscopy data analysis supported by the National Center for Electron Microscopy facility of the Molecular Foundry";
+    homepage = "https://openncem.readthedocs.io/en/latest/";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [
+      classic-ally
+      hcenge
+    ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e4b2f9d319bc..4a5cbed58927 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9871,6 +9871,8 @@ self: super: with self; {
 
   ncclient = callPackage ../development/python-modules/ncclient { };
 
+  ncempy = callPackage ../development/python-modules/ncempy { };
+
   nclib = callPackage ../development/python-modules/nclib { };
 
   ndcurves = toPythonModule (
