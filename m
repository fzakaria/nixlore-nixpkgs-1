From: "tahanonu" <tochipreciousahan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.genson: init at 1.3.0
Date: Fri, 16 Aug 2024 20:54:45 +0000
Message-ID: <335221.patch.7f6ba9f71c47@nixpkgs.nixlore.dev>
In-Reply-To: <335221@nixpkgs.nixlore.dev>
References: <335221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335221/commits/7f6ba9f71c47053d94cecacca089b72d38156e74
X-GitHub-Login: Tochiaha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release: https://github.com/wolverdude/GenSON/releases/tag/v1.3.0
---
 .../python-modules/genson/default.nix         | 42 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/development/python-modules/genson/default.nix

diff --git a/pkgs/development/python-modules/genson/default.nix b/pkgs/development/python-modules/genson/default.nix
new file mode 100644
index 000000000000..40643f85e07b
--- /dev/null
+++ b/pkgs/development/python-modules/genson/default.nix
@@ -0,0 +1,42 @@
+{
+  buildPythonPackage,
+  coverage,
+  fetchPypi,
+  jsonschema,
+  lib,
+  pytestCheckHook,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "genson";
+  version = "1.3.0";
+  pyproject = true;
+
+  # Using Python repository source due to missing genson.schema in setup tools.
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-4C25rC4/0p5ltShvcTV2LizYqYZTfAdbBvxfFRcwjjc=";
+  };
+
+  build-system = [ setuptools ];
+
+  nativeCheckInputs = [
+    jsonschema
+    pytestCheckHook
+  ];
+
+  disabledTests = [
+    "test_no_input"
+  ];
+
+  pythonImportsCheck = [ "genson" ];
+
+  meta = {
+    description = "GenSON a JSON Schema generator built in Python";
+    homepage = "https://github.com/wolverdude/GenSON";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ tochiaha ];
+    mainProgram = "genson";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d0625948c0b7..03c2b176ee22 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4881,6 +4881,8 @@ self: super: with self; {
 
   gensim = callPackage ../development/python-modules/gensim { };
 
+  genson = callPackage ../development/python-modules/genson { };
+
   gentools = callPackage ../development/python-modules/gentools { };
 
   genzshcomp = callPackage ../development/python-modules/genzshcomp { };
