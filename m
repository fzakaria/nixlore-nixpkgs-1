From: "phaer" <hello@phaer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.tinyhtml5: init at 2.0.0
Date: Tue, 28 Jan 2025 23:53:42 +0000
Message-ID: <377642.patch.bcaef6fb9eca@nixpkgs.nixlore.dev>
In-Reply-To: <377642@nixpkgs.nixlore.dev>
References: <377642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377642/commits/bcaef6fb9ecaf0152d3dd3063305091583d2b631
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/tinyhtml5/default.nix      | 33 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/development/python-modules/tinyhtml5/default.nix

diff --git a/pkgs/development/python-modules/tinyhtml5/default.nix b/pkgs/development/python-modules/tinyhtml5/default.nix
new file mode 100644
index 000000000000..2bd9a67b600f
--- /dev/null
+++ b/pkgs/development/python-modules/tinyhtml5/default.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  buildPythonPackage,
+  pythonOlder,
+  fetchPypi,
+  webencodings,
+  pytestCheckHook,
+  flit-core,
+}:
+
+buildPythonPackage rec {
+  pname = "tinyhtml5";
+  version = "2.0.0";
+  pyproject = true;
+
+  disabled = pythonOlder "3.9";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-CG+ZiDPaJMMAxBTZ/oHZs2j9BMudJZagCEIcvHBfz8w=";
+  };
+
+  build-system = [ flit-core ];
+  dependencies = [ webencodings ];
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  meta = with lib; {
+    description = "HTML parser based on the WHATWG HTML specification";
+    homepage = "https://github.com/CourtBouillon/tinyhtml5";
+    license = licenses.mit;
+    maintainers = with maintainers; [ phaer ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3ef71be85705..abbfc9303ded 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16258,6 +16258,8 @@ self: super: with self; {
 
   tinygrad = callPackage ../development/python-modules/tinygrad { };
 
+  tinyhtml5 = callPackage ../development/python-modules/tinyhtml5 { };
+
   tinyobjloader-py = callPackage ../development/python-modules/tinyobjloader-py { };
 
   tinyrecord = callPackage ../development/python-modules/tinyrecord { };
