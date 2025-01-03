From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] python3Packages.scim2-models: init at 0.3.0
Date: Fri, 03 Jan 2025 13:39:07 +0000
Message-ID: <370603.patch.c6029e808fc0@nixpkgs.nixlore.dev>
In-Reply-To: <370603@nixpkgs.nixlore.dev>
References: <370603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370603/commits/c6029e808fc00f1b38e146d5287b3971955c70e8
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/scim2-models/default.nix   | 40 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/python-modules/scim2-models/default.nix

diff --git a/pkgs/development/python-modules/scim2-models/default.nix b/pkgs/development/python-modules/scim2-models/default.nix
new file mode 100644
index 000000000000..ada6c553129d
--- /dev/null
+++ b/pkgs/development/python-modules/scim2-models/default.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  buildPythonPackage,
+  pythonOlder,
+  fetchPypi,
+  hatchling,
+  pydantic,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "scim2-models";
+  version = "0.3.0";
+
+  pyproject = true;
+
+  disabled = pythonOlder "3.9";
+
+  src = fetchPypi {
+    inherit version;
+    pname = "scim2_models";
+    hash = "sha256-odtiOF54IOZ8lP11gkaBU5frOzvRvKeXoqPvNG6B2Cc=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [ pydantic ] ++ pydantic.optional-dependencies.email;
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "scim2_models" ];
+
+  meta = with lib; {
+    description = "SCIM2 models serialization and validation with pydantic";
+    homepage = "https://github.com/python-scim/scim2-models";
+    changelog = "https://github.com/python-scim/scim2-models/releases/tag/${version}";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ erictapen ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 959365d03a30..2ae5ee5c028a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14435,6 +14435,8 @@ self: super: with self; {
 
   scim2-filter-parser = callPackage ../development/python-modules/scim2-filter-parser { };
 
+  scim2-models = callPackage ../development/python-modules/scim2-models { };
+
   scikit-bio = callPackage ../development/python-modules/scikit-bio { };
 
   scikit-build = callPackage ../development/python-modules/scikit-build { };
