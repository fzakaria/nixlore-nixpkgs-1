From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] py2vega: init at 0.6.1
Date: Thu, 24 Apr 2025 14:50:26 +0000
Message-ID: <401469.patch.94bd5a401886@nixpkgs.nixlore.dev>
In-Reply-To: <401469@nixpkgs.nixlore.dev>
References: <401469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401469/commits/94bd5a4018861c3164b635638658f0b02d71cef4
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/py2vega/default.nix        | 42 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/development/python-modules/py2vega/default.nix

diff --git a/pkgs/development/python-modules/py2vega/default.nix b/pkgs/development/python-modules/py2vega/default.nix
new file mode 100644
index 000000000000..a4160ef62934
--- /dev/null
+++ b/pkgs/development/python-modules/py2vega/default.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pytestCheckHook,
+  setuptools,
+  gast,
+}:
+
+buildPythonPackage rec {
+  pname = "py2vega";
+  version = "0.6.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "QuantStack";
+    repo = "py2vega";
+    tag = version;
+    hash = "sha256-M6vrObEj4cB53nvEi1oQdVWABlqGwG3xc2unY44Yhuc=";
+  };
+
+  pythonRelaxDeps = [ "gast" ];
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    gast
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  meta = {
+    description = "Python to Vega-expression transpiler";
+    homepage = "https://github.com/QuantStack/py2vega";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ flokli ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a475f5d8798c..19999aa3fcad 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11747,6 +11747,8 @@ self: super: with self; {
 
   py2bit = callPackage ../development/python-modules/py2bit { };
 
+  py2vega = callPackage ../development/python-modules/py2vega { };
+
   py3buddy = callPackage ../development/python-modules/py3buddy { };
 
   py3dns = callPackage ../development/python-modules/py3dns { };
