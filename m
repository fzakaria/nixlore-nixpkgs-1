From: =?utf-8?q?Matthias_Ri=C3=9Fe?= <m.risse@fz-juelich.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] pythonPackages.fastkml: init at 0.12
Date: Thu, 13 Jun 2024 15:13:18 +0000
Message-ID: <319585.patch.7153e40271d7@nixpkgs.nixlore.dev>
In-Reply-To: <319585@nixpkgs.nixlore.dev>
References: <319585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319585/commits/7153e40271d77835f97ac36b22f57a688163f01c
X-GitHub-Login: matrss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/fastkml/default.nix        | 25 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/development/python-modules/fastkml/default.nix

diff --git a/pkgs/development/python-modules/fastkml/default.nix b/pkgs/development/python-modules/fastkml/default.nix
new file mode 100644
index 000000000000..8ccca6d2f9bf
--- /dev/null
+++ b/pkgs/development/python-modules/fastkml/default.nix
@@ -0,0 +1,25 @@
+{ lib, buildPythonPackage, fetchPypi, pytestCheckHook, setuptools, python-dateutil, pygeoif_0_7 }:
+
+buildPythonPackage rec {
+  pname = "fastkml";
+  version = "0.12";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-NNjrL3e1VAAnQ7uL5WePidjs6lpk3tFIACj0NAXYtjg=";
+  };
+
+  nativeBuildInputs = [ setuptools ];
+
+  propagatedBuildInputs = [ python-dateutil pygeoif_0_7 ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  meta = with lib; {
+    homepage = "https://github.com/cleder/fastkml";
+    description = "Fast KML processing for python";
+    license = licenses.lgpl21Plus;
+    maintainers = with maintainers; [ matrss ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 052ca7c6aa4b..7d1f0cb45a80 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4195,6 +4195,8 @@ self: super: with self; {
     inherit (self) python;
   });
 
+  fastkml = callPackage ../development/python-modules/fastkml { };
+
   fastnumbers = callPackage ../development/python-modules/fastnumbers { };
 
   fastparquet = callPackage ../development/python-modules/fastparquet { };
