From: "Pyrox" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/34] python3Packages.darkgraylib: init at 2.0.1
Date: Sat, 09 Nov 2024 20:02:20 +0000
Message-ID: <354836.patch.6db69ed7a198@nixpkgs.nixlore.dev>
In-Reply-To: <354836@nixpkgs.nixlore.dev>
References: <354836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354836/commits/6db69ed7a1982f405218dd554eaac560efe5d17a
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/darkgraylib/default.nix    | 58 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 60 insertions(+)
 create mode 100644 pkgs/development/python-modules/darkgraylib/default.nix

diff --git a/pkgs/development/python-modules/darkgraylib/default.nix b/pkgs/development/python-modules/darkgraylib/default.nix
new file mode 100644
index 000000000000..b61e1ccc383d
--- /dev/null
+++ b/pkgs/development/python-modules/darkgraylib/default.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  toml,
+  pygments,
+  pytestCheckHook,
+  pytest-kwparametrize,
+  gitMinimal,
+}:
+
+buildPythonPackage rec {
+  pname = "darkgraylib";
+  version = "2.0.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "akaihola";
+    repo = "darkgraylib";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-095k+ExvOMfGQdoVEI4EnAvFWzw81wYsBO9ATYH/V8E=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    toml
+  ];
+
+  optional-dependencies = {
+    color = [ pygments ];
+  };
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-kwparametrize
+    gitMinimal
+  ] ++ optional-dependencies.color;
+
+  disabledTestPaths = [
+    "src/darkgraylib/*.py"
+    "src/darkgraylib/highlighting/*.py"
+    "src/darkgraylib/testtools/*.py"
+  ];
+
+  pythonImportsCheck = [ "darkgraylib" ];
+
+  meta = {
+    changelog = "https://github.com/akaihola/darkgraylib/releases/tag/v${version}";
+    description = "Common supporting code for Darker and Graylint";
+    homepage = "https://github.com/akaihola/darkgraylib";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ pyrox0 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e20af97b1d01..84ed0e5b1352 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2910,6 +2910,8 @@ self: super: with self; {
 
   darkdetect = callPackage ../development/python-modules/darkdetect { };
 
+  darkgraylib = callPackage ../development/python-modules/darkgraylib { };
+
   dasbus = callPackage ../development/python-modules/dasbus { };
 
   dash = callPackage ../development/python-modules/dash { };
