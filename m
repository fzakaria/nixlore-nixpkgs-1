From: "Benjamin Hajdukiewicz" <70604257+katanallama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] visions init at 0.7.6
Date: Thu, 11 Apr 2024 13:00:45 +0000
Message-ID: <303350.patch.5b40bf5a50a7@nixpkgs.nixlore.dev>
In-Reply-To: <303350@nixpkgs.nixlore.dev>
References: <303350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303350/commits/5b40bf5a50a7cfdf675a23c14927a965c69a072e
X-GitHub-Login: katanallama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/visions/default.nix        | 61 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 63 insertions(+)
 create mode 100644 pkgs/development/python-modules/visions/default.nix

diff --git a/pkgs/development/python-modules/visions/default.nix b/pkgs/development/python-modules/visions/default.nix
new file mode 100644
index 000000000000..39a4a88f55ec
--- /dev/null
+++ b/pkgs/development/python-modules/visions/default.nix
@@ -0,0 +1,61 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, pythonOlder
+, pytestCheckHook
+, attrs
+, imagehash
+, matplotlib
+, multimethod
+, networkx
+, numpy
+, pandas
+, pillow
+, pydot
+, pygraphviz
+, shapely
+,
+}:
+buildPythonPackage rec {
+  pname = "visions";
+  version = "0.7.6";
+  disabled = pythonOlder "3.8";
+
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "dylan-profiler";
+    repo = "visions";
+    rev =
+      "5fe9dd0c2a5ada0162a005c880bac5296686a5aa"; # no tagged release for 0.7.6
+    hash = "sha256-SZzDXm+faAvrfSOT0fwwAf9IH7upNybwKxbjw1CrHj8=";
+  };
+
+  propagatedBuildInputs = [ attrs multimethod networkx numpy pandas ];
+
+  nativeCheckInputs = [ pytestCheckHook imagehash ]
+    ++ passthru.optional-dependencies.type-geometry
+    ++ passthru.optional-dependencies.type-image-path
+    ++ passthru.optional-dependencies.plotting;
+
+  disabledTests = [
+    "test_create_spark_session"
+    "test_import_spark_session"
+    "test_spark_backend"
+  ];
+
+  pythonImportsCheck = [ "visions" ];
+
+  passthru.optional-dependencies = {
+    type-geometry = [ shapely ];
+    type-image-path = [ imagehash pillow ];
+    plotting = [ matplotlib pydot pygraphviz ];
+  };
+
+  meta = with lib; {
+    description = "Type system for data analysis in Python";
+    homepage = "https://github.com/dylan-profiler/visions";
+    license = licenses.bsdOriginal;
+    maintainers = with maintainers; [ katanallama ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f33225e8e8eb..99d39b877e63 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16486,6 +16486,8 @@ self: super: with self; {
 
   virtualenvwrapper = callPackage ../development/python-modules/virtualenvwrapper { };
 
+  visions = callPackage ../development/python-modules/visions { };
+
   visitor = callPackage ../development/python-modules/visitor { };
 
   vispy = callPackage ../development/python-modules/vispy { };
