From: =?utf-8?q?Matthias_Ri=C3=9Fe?= <m.risse@fz-juelich.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] pythonPackages.metpy: init at 1.6.2
Date: Thu, 13 Jun 2024 15:13:15 +0000
Message-ID: <319585.patch.e4e14cbce63c@nixpkgs.nixlore.dev>
In-Reply-To: <319585@nixpkgs.nixlore.dev>
References: <319585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319585/commits/e4e14cbce63c8ba6d465aad6fc7ce9b4ed4c5959
X-GitHub-Login: matrss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/metpy/default.nix          | 57 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 59 insertions(+)
 create mode 100644 pkgs/development/python-modules/metpy/default.nix

diff --git a/pkgs/development/python-modules/metpy/default.nix b/pkgs/development/python-modules/metpy/default.nix
new file mode 100644
index 000000000000..1b0ade75139f
--- /dev/null
+++ b/pkgs/development/python-modules/metpy/default.nix
@@ -0,0 +1,57 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, matplotlib
+, pint
+, pooch
+, pyproj
+, pytest-mpl
+, pytestCheckHook
+, scipy
+, setuptools
+, setuptools-scm
+, traitlets
+, xarray
+}:
+
+buildPythonPackage rec {
+  pname = "metpy";
+  version = "1.6.2";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "MetPy";
+    inherit version;
+    hash = "sha256-6wZbrA14GFh/o4+myW3+cg2dFbWa9OSGZUGJTiZ0drs=";
+  };
+
+  nativeBuildInputs = [ setuptools setuptools-scm ];
+
+  propagatedBuildInputs = [
+    matplotlib
+    pint
+    pooch
+    pyproj
+    scipy
+    traitlets
+    xarray
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  checkInputs = [ pytest-mpl ];
+
+  preCheck = ''
+    export HOME=$(mktemp -d)
+  '';
+
+  # Many tests require fetching data from GitHub
+  doCheck = false;
+
+  meta = with lib; {
+    homepage = "https://github.com/Unidata/MetPy";
+    description = "Tools for reading, visualizing and performing calculations with weather data";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ matrss ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4db3a9f186b9..40d6ac04ca3d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7513,6 +7513,8 @@ self: super: with self; {
 
   meteofrance-api = callPackage ../development/python-modules/meteofrance-api { };
 
+  metpy = callPackage ../development/python-modules/metpy { };
+
   mezzanine = callPackage ../development/python-modules/mezzanine { };
 
   mf2py = callPackage ../development/python-modules/mf2py { };
