From: =?utf-8?q?Matthias_Ri=C3=9Fe?= <m.risse@fz-juelich.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] pythonPackages.pynco: init at 1.1.2
Date: Thu, 13 Jun 2024 15:13:14 +0000
Message-ID: <319585.patch.6ae41eeb1536@nixpkgs.nixlore.dev>
In-Reply-To: <319585@nixpkgs.nixlore.dev>
References: <319585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319585/commits/6ae41eeb1536cf51a6f5eda373d1a524614631f5
X-GitHub-Login: matrss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pynco/default.nix          | 45 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/pynco/default.nix

diff --git a/pkgs/development/python-modules/pynco/default.nix b/pkgs/development/python-modules/pynco/default.nix
new file mode 100644
index 000000000000..c788bc6e9d95
--- /dev/null
+++ b/pkgs/development/python-modules/pynco/default.nix
@@ -0,0 +1,45 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, nco
+, netcdf4
+, numpy
+, pytestCheckHook
+, python-dateutil
+, scipy
+, setuptools
+}:
+
+buildPythonPackage rec {
+  pname = "pynco";
+  version = "1.1.2";
+  pyproject = true;
+
+  # The source tarball on PyPI does not contain at least tests/conftest.py, so is not testable.
+  # Fetching from GitHub gives the full source code.
+  src = fetchFromGitHub {
+    owner = "nco";
+    repo = pname;
+    rev = version;
+    hash = "sha256-zU0Y11zYQPQ4poyvbSxeOP7NVfEVd6zxDpgtYp4hLKA=";
+  };
+
+  nativeBuildInputs = [ setuptools ];
+
+  propagatedBuildInputs = [
+    netcdf4
+    numpy
+    scipy
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook nco ];
+
+  checkInputs = [ python-dateutil ];
+
+  meta = with lib; {
+    homepage = "https://github.com/nco/pynco";
+    description = "Python bindings for NCO";
+    license = licenses.mit;
+    maintainers = with maintainers; [ matrss ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ad6335977c8c..4db3a9f186b9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8808,6 +8808,8 @@ self: super: with self; {
 
   nclib = callPackage ../development/python-modules/nclib { };
 
+  pynco = callPackage ../development/python-modules/pynco { };
+
   ndeflib = callPackage ../development/python-modules/ndeflib { };
 
   ndg-httpsclient = callPackage ../development/python-modules/ndg-httpsclient { };
