From: "jayrovacsek" <jay@rovacsek.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 43/45] python3Packages.dfwinreg: init at 20240229
Date: Mon, 29 Apr 2024 13:00:02 +0000
Message-ID: <307751.patch.3915355bd53b@nixpkgs.nixlore.dev>
In-Reply-To: <307751@nixpkgs.nixlore.dev>
References: <307751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307751/commits/3915355bd53b466b0cc4649993eaaccdd837a6cb
X-GitHub-Login: JayRovacsek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/dfwinreg/default.nix       | 43 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/development/python-modules/dfwinreg/default.nix

diff --git a/pkgs/development/python-modules/dfwinreg/default.nix b/pkgs/development/python-modules/dfwinreg/default.nix
new file mode 100644
index 000000000000..f56ce9072edd
--- /dev/null
+++ b/pkgs/development/python-modules/dfwinreg/default.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  buildPythonPackage,
+  dfdatetime,
+  dtfabric,
+  fetchPypi,
+  libcreg-python,
+  libregf-python,
+  pyyaml,
+  setuptools,
+  ...
+}:
+buildPythonPackage rec {
+  pname = "dfwinreg";
+  version = "20240229";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-guiWjSx3LsPkPOgqN6axfE36FOuZet5LrnYIHZqQ6WM=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    dfdatetime
+    libregf-python
+    libcreg-python
+    pyyaml
+    dtfabric
+  ];
+
+  pythonImportsCheck = [ pname ];
+
+  meta = with lib; {
+    changelog = "https://github.com/log2timeline/dfwinreg/releases/tag/${version}";
+    description = "dfWinReg, or Digital Forensics Windows Registry, provides read-only access to Windows Registry objects. The goal of dfWinReg is to provide a generic interface for accessing Windows Registry objects that resembles the Registry key hierarchy as seen on a live Windows system.";
+    downloadPage = "https://github.com/log2timeline/dfwinreg/releases";
+    homepage = "https://github.com/log2timeline/dfwinreg";
+    license = licenses.asl20;
+    maintainers = [ maintainers.jayrovacsek ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 43e1aa9e7ff6..34889ae34a50 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2968,6 +2968,8 @@ self: super: with self; {
 
   dfdiskcache = callPackage ../development/python-modules/dfdiskcache { };
 
+  dfwinreg = callPackage ../development/python-modules/dfwinreg { };
+
   diagrams = callPackage ../development/python-modules/diagrams { };
 
   diceware = callPackage ../development/python-modules/diceware { };
