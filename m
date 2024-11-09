From: "Pyrox" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/34] python3Packages.typeid-python: init at 0.3.1
Date: Sat, 09 Nov 2024 20:02:30 +0000
Message-ID: <354836.patch.b48ae9285768@nixpkgs.nixlore.dev>
In-Reply-To: <354836@nixpkgs.nixlore.dev>
References: <354836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354836/commits/b48ae92857683e67ba4f6aea8f46788ca176f87c
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/typeid-python/default.nix  | 52 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 54 insertions(+)
 create mode 100644 pkgs/development/python-modules/typeid-python/default.nix

diff --git a/pkgs/development/python-modules/typeid-python/default.nix b/pkgs/development/python-modules/typeid-python/default.nix
new file mode 100644
index 000000000000..bd8b0d10770b
--- /dev/null
+++ b/pkgs/development/python-modules/typeid-python/default.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  poetry-core,
+  uuid6,
+  pytestCheckHook,
+  requests,
+  pyyaml,
+}:
+
+buildPythonPackage rec {
+  pname = "typeid-python";
+  version = "0.3.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "akhundMurad";
+    repo = "typeid-python";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-L1t2jcUWW/vCfSPHvxZgBBguNvrtWexCRAphoQBnAFM=";
+  };
+
+  build-system = [
+    poetry-core
+  ];
+
+  dependencies = [
+    uuid6
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    requests
+    pyyaml
+  ];
+
+  disabledTestPaths = [
+    # Requires network access
+    "tests/test_spec.py"
+  ];
+
+  pythonImportsCheck = [ "typeid" ];
+
+  meta = {
+    changelog = "https://github.com/akhundMurad/typeid-python/releases/tag/v${version}";
+    description = "Type-safe, K-sortable, and globally unique identifiers inspired by Stripe IDs";
+    homepage = "https://github.com/akhundMurad/typeid-python";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ pyrox0 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f83ca1218f9b..6c73f5f5f2e4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16578,6 +16578,8 @@ self: super: with self; {
 
   typeguard = callPackage ../development/python-modules/typeguard { };
 
+  typeid-python = callPackage ../development/python-modules/typeid-python { };
+
   typepy = callPackage ../development/python-modules/typepy { };
 
   typer = callPackage ../development/python-modules/typer { };
