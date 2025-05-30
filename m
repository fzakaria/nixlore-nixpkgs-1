From: "Helen Engelhardt" <me@helenengelhardt.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/19] python3Packages.pycifrw: init at 5.0.1
Date: Fri, 30 May 2025 21:30:07 +0000
Message-ID: <412482.patch.60687d6bc193@nixpkgs.nixlore.dev>
In-Reply-To: <412482@nixpkgs.nixlore.dev>
References: <412482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412482/commits/60687d6bc193e91b79e8d22119818323e3a3cf28
X-GitHub-Login: hcenge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pycifrw/default.nix        | 42 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/development/python-modules/pycifrw/default.nix

diff --git a/pkgs/development/python-modules/pycifrw/default.nix b/pkgs/development/python-modules/pycifrw/default.nix
new file mode 100644
index 000000000000..c7ee5639a094
--- /dev/null
+++ b/pkgs/development/python-modules/pycifrw/default.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  pythonOlder,
+
+  prettytable,
+  ply,
+  numpy,
+}:
+
+buildPythonPackage rec {
+  pname = "pycifrw";
+  version = "5.0.1";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-5ja4C+aivhWyFeaezsDAp4Try/7YseO6xLzG5rqadeA=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    prettytable
+    ply
+    numpy
+  ];
+
+  pythonImportsCheck = [ "CifFile" ];
+
+  meta = with lib; {
+    description = "Library for reading and writing CIF (Crystallographic Information Format) files";
+    homepage = "https://pypi.org/project/pycifrw/";
+    license = licenses.psfl;
+    maintainers = with maintainers; [
+      hcenge
+      classic-ally
+    ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index daaf98b06d4c..c513e0309655 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12115,6 +12115,8 @@ self: super: with self; {
 
   pychromecast = callPackage ../development/python-modules/pychromecast { };
 
+  pycifrw = callPackage ../development/python-modules/pycifrw { };
+
   pycketcasts = callPackage ../development/python-modules/pycketcasts { };
 
   pyclimacell = callPackage ../development/python-modules/pyclimacell { };
