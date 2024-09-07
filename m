From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python312Packages.mistral-common: init at 1.3.4
Date: Sat, 07 Sep 2024 15:11:27 +0000
Message-ID: <340321.patch.2d2483868184@nixpkgs.nixlore.dev>
In-Reply-To: <340321@nixpkgs.nixlore.dev>
References: <340321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340321/commits/2d24838681847cde75cf37c76b3fce9115f79113
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mistral-common/default.nix | 53 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/development/python-modules/mistral-common/default.nix

diff --git a/pkgs/development/python-modules/mistral-common/default.nix b/pkgs/development/python-modules/mistral-common/default.nix
new file mode 100644
index 000000000000..12c514d3b559
--- /dev/null
+++ b/pkgs/development/python-modules/mistral-common/default.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  poetry-core,
+
+  # dependencies
+  jsonschema,
+  pydantic,
+  sentencepiece,
+  tiktoken,
+  typing-extensions,
+
+  # tests
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "mistral-common";
+  version = "1.3.4";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "mistralai";
+    repo = "mistral-common";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-53XI9boxtM1d6YBZfJbgt7kMb+GCC4b+7/SP+OqwIAQ=";
+  };
+
+  build-system = [ poetry-core ];
+
+  dependencies = [
+    jsonschema
+    pydantic
+    sentencepiece
+    tiktoken
+    typing-extensions
+  ];
+
+  pythonImportsCheck = [ "mistral_common" ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  meta = {
+    description = "A set of tools to help you work with Mistral models";
+    homepage = "https://github.com/mistralai/mistral-common";
+    changelog = "https://github.com/mistralai/mistral-common/releases/tag/v${version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 584ca15af3d4..d8530464642c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7927,6 +7927,8 @@ self: super: with self; {
 
   misoc = callPackage ../development/python-modules/misoc { };
 
+  mistral-common = callPackage ../development/python-modules/mistral-common { };
+
   mistletoe = callPackage ../development/python-modules/mistletoe { };
 
   mistune = callPackage ../development/python-modules/mistune { };
