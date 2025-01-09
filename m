From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python313Packages.dissect-fve: init at 4.0
Date: Thu, 09 Jan 2025 12:35:55 +0000
Message-ID: <372357.patch.0b9a12f8884c@nixpkgs.nixlore.dev>
In-Reply-To: <372357@nixpkgs.nixlore.dev>
References: <372357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372357/commits/0b9a12f8884cc52c9f290610e791fd7bce7f5bf6
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dissect module implementing parsers for full volume encryption implementations

https://github.com/fox-it/dissect.fve
---
 .../python-modules/dissect-fve/default.nix    | 58 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 60 insertions(+)
 create mode 100644 pkgs/development/python-modules/dissect-fve/default.nix

diff --git a/pkgs/development/python-modules/dissect-fve/default.nix b/pkgs/development/python-modules/dissect-fve/default.nix
new file mode 100644
index 000000000000..ec1137415eda
--- /dev/null
+++ b/pkgs/development/python-modules/dissect-fve/default.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  argon2-cffi,
+  buildPythonPackage,
+  dissect-cstruct,
+  dissect-util,
+  dissect-target,
+  fetchFromGitHub,
+  pycryptodome,
+  pythonOlder,
+  rich,
+  setuptools-scm,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "dissect-fve";
+  version = "4.0";
+  pyproject = true;
+
+  disabled = pythonOlder "3.9";
+
+  src = fetchFromGitHub {
+    owner = "fox-it";
+    repo = "dissect.fve";
+    tag = version;
+    hash = "sha256-R6ZrUofycEgJlwLE4/CXFZ2gTg+ETBPlBBC8+s5YN6M=";
+  };
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = [
+    argon2-cffi
+    dissect-cstruct
+    dissect-util
+    pycryptodome
+  ];
+
+  optional-dependencies = {
+    full = [
+      dissect-target
+      rich
+    ];
+  };
+
+  pythonImportsCheck = [ "dissect.fve" ];
+
+  meta = with lib; {
+    description = "Dissect module implementing parsers for full volume encryption implementations";
+    homepage = "https://github.com/fox-it/dissect.fve";
+    changelog = "https://github.com/fox-it/dissect.fve/releases/tag/${version}";
+    license = licenses.agpl3Only;
+    maintainers = with maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 446cfaf3c7eb..96846209a176 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3366,6 +3366,8 @@ self: super: with self; {
 
   dissect-ffs = callPackage ../development/python-modules/dissect-ffs { };
 
+  dissect-fve = callPackage ../development/python-modules/dissect-fve { };
+
   dissect-esedb = callPackage ../development/python-modules/dissect-esedb { };
 
   dissect-etl = callPackage ../development/python-modules/dissect-etl { };
