From: "Martin Thuemmler" <martin.thuemmler@uni-jena.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fortio: init at 0.4
Date: Tue, 11 Feb 2025 15:14:07 +0000
Message-ID: <381189.patch.ccb60b2b8d4f@nixpkgs.nixlore.dev>
In-Reply-To: <381189@nixpkgs.nixlore.dev>
References: <381189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381189/commits/ccb60b2b8d4fedcc6e55c799ce5aa89c033a4fb5
X-GitHub-Login: mathunje
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/fortio/default.nix         | 39 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/development/python-modules/fortio/default.nix

diff --git a/pkgs/development/python-modules/fortio/default.nix b/pkgs/development/python-modules/fortio/default.nix
new file mode 100644
index 000000000000..fc7a75d39f66
--- /dev/null
+++ b/pkgs/development/python-modules/fortio/default.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  buildPythonPackage,
+  setuptools,
+  fetchFromGitHub,
+  numpy
+}:
+
+buildPythonPackage rec {
+  pname = "fortio";
+  version = "0.4";
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "syrte";
+    repo = pname;
+    rev = "87c9b343abff88df9331423ba918e622b00cccfc";
+    hash = "sha256-qI6wkgpzArfaazRbzv2IA6+1UU3QAF/GnCmJUiNDm0Y=";
+  };
+
+  nativeBuildInputs = [
+    setuptools
+  ];
+
+  propagatedBuildInputs = [
+     numpy
+  ];
+
+  doCheck = true;
+
+  pythonImportsCheck = [ "fortio" ];
+
+  meta = with lib; {
+    description = "A Python IO for Fortran unformatted binary files with variable-length records.";
+    homepage = "https://github.com/syrte/fortio/";
+    license = with licenses; [ gpl2Plus ];
+    maintainers = with maintainers; [ mathunje ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b4429cfa2792..b33a1c96da27 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4866,6 +4866,8 @@ self: super: with self; {
 
   formulae = callPackage ../development/python-modules/formulae { };
 
+  fortio = callPackage ../development/python-modules/fortio { };
+  
   fortiosapi = callPackage ../development/python-modules/fortiosapi { };
 
   formencode = callPackage ../development/python-modules/formencode { };
