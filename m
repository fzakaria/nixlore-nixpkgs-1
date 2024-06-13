From: =?utf-8?q?Matthias_Ri=C3=9Fe?= <m.risse@fz-juelich.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] pythonPackages.pygeoif: init at 0.7
Date: Thu, 13 Jun 2024 15:13:17 +0000
Message-ID: <319585.patch.da64014176eb@nixpkgs.nixlore.dev>
In-Reply-To: <319585@nixpkgs.nixlore.dev>
References: <319585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319585/commits/da64014176ebf6ceed6c71824d9e4cf1c62b05ac
X-GitHub-Login: matrss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pygeoif/0.7.nix            | 23 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/development/python-modules/pygeoif/0.7.nix

diff --git a/pkgs/development/python-modules/pygeoif/0.7.nix b/pkgs/development/python-modules/pygeoif/0.7.nix
new file mode 100644
index 000000000000..1b76a4ec54a6
--- /dev/null
+++ b/pkgs/development/python-modules/pygeoif/0.7.nix
@@ -0,0 +1,23 @@
+{ lib, buildPythonPackage, fetchPypi, pytestCheckHook, setuptools }:
+
+buildPythonPackage rec {
+  pname = "pygeoif";
+  version = "0.7";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-EaoMBx04vvpK870SPvqDSr4II6hz83RPCgcKRAJa/gQ=";
+  };
+
+  nativeBuildInputs = [ setuptools ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  meta = with lib; {
+    homepage = "https://github.com/cleder/pygeoif";
+    description = "Basic implementation of the __geo_interface__";
+    license = licenses.lgpl21Plus;
+    maintainers = with maintainers; [ matrss ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1b4f587e8116..052ca7c6aa4b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11205,6 +11205,8 @@ self: super: with self; {
 
   pygdbmi = callPackage ../development/python-modules/pygdbmi { };
 
+  pygeoif_0_7 = callPackage ../development/python-modules/pygeoif/0.7.nix { };
+
   pygeoip = callPackage ../development/python-modules/pygeoip { };
 
   pygetwindow = callPackage ../development/python-modules/pygetwindow { };
