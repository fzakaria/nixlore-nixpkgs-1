From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.flatten-json: init at 0.1.13
Date: Tue, 26 Nov 2024 09:26:48 +0000
Message-ID: <359227.patch.a889656579a4@nixpkgs.nixlore.dev>
In-Reply-To: <359227@nixpkgs.nixlore.dev>
References: <359227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359227/commits/a889656579a4aaf6213ecc77560d85158112529e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Flatten JSON in Python

https://github.com/amirziai/flatten
---
 .../python-modules/flatten-json/default.nix   | 40 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/python-modules/flatten-json/default.nix

diff --git a/pkgs/development/python-modules/flatten-json/default.nix b/pkgs/development/python-modules/flatten-json/default.nix
new file mode 100644
index 000000000000..408eb95d572c
--- /dev/null
+++ b/pkgs/development/python-modules/flatten-json/default.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pytestCheckHook,
+  pythonOlder,
+  setuptools,
+  six,
+}:
+
+buildPythonPackage rec {
+  pname = "flatten-json";
+  version = "0.1.13";
+  pyproject = true;
+
+  disabled = pythonOlder "3.10";
+
+  src = fetchFromGitHub {
+    owner = "amirziai";
+    repo = "flatten";
+    rev = "v${version}";
+    hash = "sha256-ViOLbfJtFWkDQ5cGNYerTk2BqVg5f5B3hZ96t0uvhpk=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ six ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "flatten_json" ];
+
+  meta = {
+    description = "Flatten JSON in Python";
+    homepage = "https://github.com/amirziai/flatten";
+    changelog = "https://github.com/amirziai/flatten/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 62a1df04f4d3..8fdac4ade133 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4720,6 +4720,8 @@ self: super: with self; {
 
   flatten-dict = callPackage ../development/python-modules/flatten-dict { };
 
+  flatten-json = callPackage ../development/python-modules/flatten-json { };
+
   flax = callPackage ../development/python-modules/flax { };
 
   flaxlib = callPackage ../development/python-modules/flaxlib { };
