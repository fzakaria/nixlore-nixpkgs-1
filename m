From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.pyctcdecode: init at 0.5.0
Date: Fri, 23 May 2025 23:50:31 +0000
Message-ID: <410349.patch.b02e2a69fe2f@nixpkgs.nixlore.dev>
In-Reply-To: <410349@nixpkgs.nixlore.dev>
References: <410349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410349/commits/b02e2a69fe2f497330fa20cc7d9c13ccd4661877
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: lucasew <lucas59356@gmail.com>
---
 .../python-modules/pyctcdecode/default.nix    | 34 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyctcdecode/default.nix

diff --git a/pkgs/development/python-modules/pyctcdecode/default.nix b/pkgs/development/python-modules/pyctcdecode/default.nix
new file mode 100644
index 000000000000..ae130406cf5b
--- /dev/null
+++ b/pkgs/development/python-modules/pyctcdecode/default.nix
@@ -0,0 +1,34 @@
+{
+  buildPythonPackage,
+  fetchPypi,
+  unittestCheckHook,
+  lib,
+  numpy,
+  pygtrie,
+  kenlm,
+}:
+
+buildPythonPackage rec {
+  pname = "pyctcdecode";
+  version = "0.5.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-87yzE+Q8oWpUk4s+d7CzdTKGU7upMmaCQ9t0X95ROiw=";
+  };
+
+  propagatedBuildInputs = [
+    numpy
+    pygtrie
+    kenlm
+  ];
+
+  nativeCheckInputs = [ unittestCheckHook ];
+
+  meta = {
+    description = "CTC beam search decoder for speech recognition";
+    homepage = "https://github.com/kensho-technologies/pyctcdecode";
+    maintainers = [ lib.maintainers.lucasew ];
+    license = lib.licenses.asl20;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f5cd46aedd04..53fa6b61120e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12163,6 +12163,8 @@ self: super: with self; {
 
   pyct = callPackage ../development/python-modules/pyct { };
 
+  pyctcdecode = callPackage ../development/python-modules/pyctcdecode { };
+
   pyctr = callPackage ../development/python-modules/pyctr { };
 
   pycuda = callPackage ../development/python-modules/pycuda { inherit (pkgs.stdenv) mkDerivation; };
