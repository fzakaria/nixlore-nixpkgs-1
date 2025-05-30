From: "Allison Bentley" <allison@bentley.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/19] python3Packages.emdfile: init at 0.0.16
Date: Fri, 30 May 2025 21:30:15 +0000
Message-ID: <412482.patch.f5c32eb150ce@nixpkgs.nixlore.dev>
In-Reply-To: <412482@nixpkgs.nixlore.dev>
References: <412482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412482/commits/f5c32eb150cef02048173041e161dba0d98bf052
X-GitHub-Login: hcenge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/emdfile/default.nix        | 48 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 50 insertions(+)
 create mode 100644 pkgs/development/python-modules/emdfile/default.nix

diff --git a/pkgs/development/python-modules/emdfile/default.nix b/pkgs/development/python-modules/emdfile/default.nix
new file mode 100644
index 000000000000..12a93395ea67
--- /dev/null
+++ b/pkgs/development/python-modules/emdfile/default.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  pythonOlder,
+
+  hatchling,
+
+  h5py,
+  numpy,
+  tqdm,
+}:
+
+buildPythonPackage rec {
+  pname = "emdfile";
+  version = "0.0.16";
+
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-9HcEftAMXHHMfuLGUBuK49UR5fcZzOw8OkbjIDhC1u8=";
+  };
+
+  disabled = pythonOlder "3.8";
+
+  build-system = [
+    hatchling
+  ];
+
+  dependencies = [
+    h5py
+    numpy
+    tqdm
+  ];
+
+  pythonImportsCheck = [ "emdfile" ];
+
+  meta = with lib; {
+    description = "An interface for moving data between Python and EMD 1.0 formatted HDF5 files. EMD (Electron Microscopy Dataset) 1.0 is a file specification designed to carry arbitrary data and metadata in tree-like hierarchies.";
+    homepage = "https://github.com/py4dstem/emdfile";
+    license = licenses.mit;
+    maintainers = with maintainers; [
+      classic-ally
+      hcenge
+    ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index fe4b440e1fab..0ee9d0581129 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4484,6 +4484,8 @@ self: super: with self; {
 
   emcee = callPackage ../development/python-modules/emcee { };
 
+  emdfile = callPackage ../development/python-modules/emdfile { };
+
   emoji = callPackage ../development/python-modules/emoji { };
 
   emojis = callPackage ../development/python-modules/emojis { };
