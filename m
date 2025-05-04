From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.pyadjoint-ad: init at 2025.04.0
Date: Sun, 04 May 2025 03:35:53 +0000
Message-ID: <404041.patch.36e386deccc1@nixpkgs.nixlore.dev>
In-Reply-To: <404041@nixpkgs.nixlore.dev>
References: <404041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404041/commits/36e386deccc142544f298839cc0f908a5f8f0f64
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyadjoint-ad/default.nix   | 52 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 54 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyadjoint-ad/default.nix

diff --git a/pkgs/development/python-modules/pyadjoint-ad/default.nix b/pkgs/development/python-modules/pyadjoint-ad/default.nix
new file mode 100644
index 000000000000..e7ac53ec386a
--- /dev/null
+++ b/pkgs/development/python-modules/pyadjoint-ad/default.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  scipy,
+  checkpoint-schedules,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "pyadjoint-ad";
+  version = "2025.04.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "dolfin-adjoint";
+    repo = "pyadjoint";
+    tag = version;
+    hash = "sha256-ZNd8aJJ87OfQakScrkYqhCAh7qGctW/uqIoQjX5VEhI=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    scipy
+    checkpoint-schedules
+  ];
+
+  pythonImportsCheck = [
+    # The firedrake_adjoint module is deprecated and requires a cyclic dependency of firedrake
+    # "firedrake_adjoint"
+    "numpy_adjoint"
+    "pyadjoint"
+    "pyadjoint.optimization"
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pytestFlagsArray = [
+    "tests/pyadjoint"
+  ];
+
+  meta = {
+    homepage = "https://github.com/dolfin-adjoint/pyadjoint";
+    description = "High-level automatic differentiation library";
+    license = lib.licenses.lgpl3Only;
+    maintainers = with lib.maintainers; [ qbisi ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index cfcb472d58d0..1424397b0035 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11824,6 +11824,8 @@ self: super: with self; {
 
   pyacoustid = callPackage ../development/python-modules/pyacoustid { };
 
+  pyadjoint-ad = callPackage ../development/python-modules/pyadjoint-ad { };
+
   pyads = callPackage ../development/python-modules/pyads { };
 
   pyaehw4a1 = callPackage ../development/python-modules/pyaehw4a1 { };
