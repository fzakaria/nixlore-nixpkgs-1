From: "Ksenia Portu" <ksenia.portu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] python311Packages.varname: init 0.13.0
Date: Fri, 19 Apr 2024 15:06:09 +0000
Message-ID: <305326.patch.d17bddfef7a2@nixpkgs.nixlore.dev>
In-Reply-To: <305326@nixpkgs.nixlore.dev>
References: <305326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305326/commits/d17bddfef7a2c4b9f719396321c4ec917010368d
X-GitHub-Login: ksenia-portu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/varname/default.nix        | 30 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/development/python-modules/varname/default.nix

diff --git a/pkgs/development/python-modules/varname/default.nix b/pkgs/development/python-modules/varname/default.nix
new file mode 100644
index 000000000000..2c3a3aa37c1c
--- /dev/null
+++ b/pkgs/development/python-modules/varname/default.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  pythonPackages,
+  executing,
+  setuptools-scm,
+}:
+
+pythonPackages.buildPythonPackage rec {
+  pname = "varname";
+  version = "0.13.0";
+  name = "${pname}-${version}";
+
+  src = pythonPackages.fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-ZOkFICn9TUloasZEOp7RgsLBSWhuQqzvaeuqOieBG+s=";
+  };
+
+  propagatedBuildInputs = with pythonPackages; [
+    setuptools-scm
+    executing
+  ];
+
+  doCheck = false;
+
+  meta = with lib; {
+    homepage = "https://github.com/pwwang/python-varname";
+    description = "Dark magics about variable names in python.";
+    license = licenses.mit;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3cadc417f763..4feb90f7960e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16475,6 +16475,8 @@ self: super: with self; {
 
   varint = callPackage ../development/python-modules/varint { };
 
+  varname = callPackage ../development/python-modules/varname { };
+
   vat-moss = callPackage ../development/python-modules/vat-moss { };
 
   vcard = callPackage ../development/python-modules/vcard { };
