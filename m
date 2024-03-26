From: "PerchunPak" <git@perchun.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.examples: init at 1.0.2
Date: Tue, 26 Mar 2024 22:39:42 +0000
Message-ID: <299322.patch.8e2193c6964a@nixpkgs.nixlore.dev>
In-Reply-To: <299322@nixpkgs.nixlore.dev>
References: <299322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299322/commits/8e2193c6964a550fd7a4d1e79c5736242b5b37cf
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/examples/default.nix       | 40 +++++++++++++++++++
 .../examples/update-poetry.patch              | 24 +++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 66 insertions(+)
 create mode 100644 pkgs/development/python-modules/examples/default.nix
 create mode 100644 pkgs/development/python-modules/examples/update-poetry.patch

diff --git a/pkgs/development/python-modules/examples/default.nix b/pkgs/development/python-modules/examples/default.nix
new file mode 100644
index 000000000000..5b99fc4f8718
--- /dev/null
+++ b/pkgs/development/python-modules/examples/default.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  poetry-core,
+  pytestCheckHook,
+}:
+buildPythonPackage {
+  pname = "examples";
+  version = "0-unstable-2021-05-26";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "timothycrosley";
+    repo = "examples";
+    # no commits for 3 years and I don't know what revision
+    # uses version on PyPI so I am packaging last commit
+    rev = "2667ad2793c008d4f4c1c62851c99bf7d0d36290";
+    hash = "sha256-4u5SiM9QOMLYFG6thX5bu6Hw2n0MFUvJlkaiUw/CyA4=";
+  };
+
+  build-system = [
+    poetry-core
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  patches = [
+    ./update-poetry.patch
+  ];
+
+  meta = {
+    homepage = "https://github.com/timothycrosley/examples";
+    description = "Tests and Documentation Done by Example";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ perchun ];
+  };
+}
diff --git a/pkgs/development/python-modules/examples/update-poetry.patch b/pkgs/development/python-modules/examples/update-poetry.patch
new file mode 100644
index 000000000000..a2394dd7c0b3
--- /dev/null
+++ b/pkgs/development/python-modules/examples/update-poetry.patch
@@ -0,0 +1,24 @@
+diff --git a/pyproject.toml b/pyproject.toml
+index 3f162ee..00d5d1f 100644
+--- a/pyproject.toml
++++ b/pyproject.toml
+@@ -8,7 +8,7 @@ readme = "README.md"
+ 
+ [tool.poetry.dependencies]
+ python = "^3.6"
+-pydantic = ">=0.32.2<2.0.0"
++pydantic = ">=0.32.2,<2.0.0"
+ 
+ [tool.poetry.dev-dependencies]
+ vulture = "^1.0"
+@@ -34,8 +34,8 @@ name = "material"
+ palette = {primary = "orange", accent = "blue"}
+ 
+ [build-system]
+-requires = ["poetry>=0.12"]
+-build-backend = "poetry.masonry.api"
++requires = ["poetry-core>=1.2.0"]
++build-backend = "poetry.core.masonry.api"
+ 
+ [tool.black]
+ line-length = 100
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 40bc928f4361..e9d55a3b6bfa 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4204,6 +4204,8 @@ self: super: with self; {
     python3Packages = self;
   });
 
+  examples = callPackage ../development/python-modules/examples { };
+
   exdown = callPackage ../development/python-modules/exdown { };
 
   exceptiongroup = callPackage ../development/python-modules/exceptiongroup { };
