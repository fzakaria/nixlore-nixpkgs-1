From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.custom-json-diff: init at 2.1.6
Date: Mon, 30 Jun 2025 17:12:50 +0000
Message-ID: <421298.patch.b1da3802fff1@nixpkgs.nixlore.dev>
In-Reply-To: <421298@nixpkgs.nixlore.dev>
References: <421298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421298/commits/b1da3802fff122c4a118213ff5966734d8cc972d
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 .../custom-json-diff/default.nix              | 52 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 54 insertions(+)
 create mode 100644 pkgs/development/python-modules/custom-json-diff/default.nix

diff --git a/pkgs/development/python-modules/custom-json-diff/default.nix b/pkgs/development/python-modules/custom-json-diff/default.nix
new file mode 100644
index 000000000000..40f3769fd8e1
--- /dev/null
+++ b/pkgs/development/python-modules/custom-json-diff/default.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  jinja2,
+  json-flatten,
+  packageurl-python,
+  semver,
+  toml,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "custom-json-diff";
+  version = "2.1.6";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "appthreat";
+    repo = "custom-json-diff";
+    tag = "v${version}";
+    hash = "sha256-09kSj4fJHQHyzsCk0bSVlwAgkyzWOSjRKxU1rcMXacQ=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    jinja2
+    json-flatten
+    packageurl-python
+    semver
+    toml
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [
+    "custom_json_diff"
+  ];
+
+  meta = {
+    description = "Utility to compare json documents containing dynamically-generated fields";
+    homepage = "https://github.com/appthreat/custom-json-diff";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ ethancedwards8 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ced7ec904600..df522b8011fd 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3124,6 +3124,8 @@ self: super: with self; {
 
   curvefitgui = callPackage ../development/python-modules/curvefitgui { };
 
+  custom-json-diff = callPackage ../development/python-modules/custom-json-diff { };
+
   customtkinter = callPackage ../development/python-modules/customtkinter { };
 
   cut-cross-entropy = callPackage ../development/python-modules/cut-cross-entropy { };
