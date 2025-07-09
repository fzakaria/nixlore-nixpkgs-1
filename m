From: "Nova Hahn" <mail@novahahn.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] python3Packages.quadrilateral-fitter: init at 1.12
Date: Wed, 09 Jul 2025 13:01:52 +0000
Message-ID: <423777.patch.46ee9c290deb@nixpkgs.nixlore.dev>
In-Reply-To: <423777@nixpkgs.nixlore.dev>
References: <423777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423777/commits/46ee9c290deb511a6d70525e1c94853eda6d95e1
X-GitHub-Login: novahahn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../quadrilateral-fitter/default.nix          | 40 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/python-modules/quadrilateral-fitter/default.nix

diff --git a/pkgs/development/python-modules/quadrilateral-fitter/default.nix b/pkgs/development/python-modules/quadrilateral-fitter/default.nix
new file mode 100644
index 000000000000..dcddb215e1d9
--- /dev/null
+++ b/pkgs/development/python-modules/quadrilateral-fitter/default.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  fetchPypi,
+  buildPythonPackage,
+  setuptools,
+
+  numpy,
+  scipy,
+  shapely,
+}:
+
+buildPythonPackage rec {
+  pname = "quadrilateral-fitter";
+  version = "1.12";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "quadrilateral_fitter";
+    inherit version;
+    hash = "sha256-NLFbBXxYz9fqYykiJ7FRPAsqZ0xj7XM5wkhHx4CsRlY=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    numpy
+    scipy
+    shapely
+  ];
+
+  meta = {
+    description = "Fits irregular quadrilaterals from polygons or point clouds";
+    homepage = "https://github.com/Eric-Canas/quadrilateral-fitter";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ nova ];
+    platforms = lib.platforms.all;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index cbe2d4b1dedc..974a79e45972 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15168,6 +15168,8 @@ self: super: with self; {
 
   quadprog = callPackage ../development/python-modules/quadprog { };
 
+  quadrilateral-fitter = callPackage ../development/python-modules/quadrilateral-fitter { };
+
   qualysclient = callPackage ../development/python-modules/qualysclient { };
 
   quandl = callPackage ../development/python-modules/quandl { };
