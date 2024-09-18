From: "Lily Foster" <lily@lily.flowers>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] pymupdf-fonts: init at 1.0.5
Date: Wed, 18 Sep 2024 22:31:52 +0000
Message-ID: <342894.patch.3d0c8d963a22@nixpkgs.nixlore.dev>
In-Reply-To: <342894@nixpkgs.nixlore.dev>
References: <342894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342894/commits/3d0c8d963a228c03ef6d0e621013ed1c69fc6aa3
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pymupdf-fonts/default.nix  | 31 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  1 +
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/development/python-modules/pymupdf-fonts/default.nix

diff --git a/pkgs/development/python-modules/pymupdf-fonts/default.nix b/pkgs/development/python-modules/pymupdf-fonts/default.nix
new file mode 100644
index 000000000000..b50e49e703de
--- /dev/null
+++ b/pkgs/development/python-modules/pymupdf-fonts/default.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "pymupdf-fonts";
+  version = "1.0.5";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "pymupdf_fonts";
+    inherit version;
+    hash = "sha256-rBLj7Er/o16aCsopE170HCO9vldYwzVdrCNphjCea8Y=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  pythonImportsCheck = [ "pymupdf_fonts" ];
+
+  meta = {
+    description = "Collection of optional fonts for PyMuPDF";
+    homepage = "https://github.com/pymupdf/pymupdf-fonts";
+    license = lib.licenses.ofl;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2c4b0027a301..48cd1fc57947 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11655,6 +11655,7 @@ self: super: with self; {
   };
 
   pymupdf = callPackage ../development/python-modules/pymupdf { };
+  pymupdf-fonts = callPackage ../development/python-modules/pymupdf-fonts { };
 
   pymvglive = callPackage ../development/python-modules/pymvglive { };
 
