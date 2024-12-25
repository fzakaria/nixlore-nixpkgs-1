From: "Anomalocaridid" <29845794+Anomalocaridid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.basic-colormath: init at 0.5.0
Date: Wed, 25 Dec 2024 01:27:22 +0000
Message-ID: <368041.patch.e32d5bd9a6d8@nixpkgs.nixlore.dev>
In-Reply-To: <368041@nixpkgs.nixlore.dev>
References: <368041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368041/commits/e32d5bd9a6d80a765e4c5799ed44c7117ee08642
X-GitHub-Login: Anomalocaridid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../basic-colormath/default.nix               | 45 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/basic-colormath/default.nix

diff --git a/pkgs/development/python-modules/basic-colormath/default.nix b/pkgs/development/python-modules/basic-colormath/default.nix
new file mode 100644
index 000000000000..1888b58fbde4
--- /dev/null
+++ b/pkgs/development/python-modules/basic-colormath/default.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  setuptools-scm,
+  pillow,
+  nix-update-script,
+  numpy,
+  colormath,
+  pytestCheckHook,
+}:
+buildPythonPackage rec {
+  pname = "basic-colormath";
+  version = "0.5.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit version;
+    pname = "basic_colormath";
+    hash = "sha256-p/uNuNg5kqKIkeMmX5sWY8umGAg0E4/otgQxhzIuo0E=";
+  };
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = [ pillow ];
+
+  passthru.updateScript = nix-update-script { };
+
+  nativeCheckInputs = [
+    numpy
+    colormath
+    pytestCheckHook
+  ];
+
+  meta = {
+    description = "Simple color conversion and perceptual (DeltaE CIE 2000) difference";
+    homepage = "https://github.com/ShayHill/basic_colormath";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ anomalocaris ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5566867bdfd2..9b903352f437 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1703,6 +1703,8 @@ self: super: with self; {
 
   bashlex = callPackage ../development/python-modules/bashlex { };
 
+  basic-colormath = callPackage ../development/python-modules/basic-colormath { };
+
   basiciw = callPackage ../development/python-modules/basiciw { };
 
   basswood-av = callPackage ../development/python-modules/basswood-av { };
