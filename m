From: "Florian Franzen" <Florian.Franzen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/14] python312Packages.pyunormalize: init at 16.0.0
Date: Mon, 13 Jan 2025 21:43:25 +0000
Message-ID: <373563.patch.563e494e12e4@nixpkgs.nixlore.dev>
In-Reply-To: <373563@nixpkgs.nixlore.dev>
References: <373563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373563/commits/563e494e12e418e2e9f521450537491ba862c93e
X-GitHub-Login: hellwolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyunormalize/default.nix   | 37 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyunormalize/default.nix

diff --git a/pkgs/development/python-modules/pyunormalize/default.nix b/pkgs/development/python-modules/pyunormalize/default.nix
new file mode 100644
index 000000000000..450eb8ebd4e2
--- /dev/null
+++ b/pkgs/development/python-modules/pyunormalize/default.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  # nativeCheckInputs
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "pyunormalize";
+  version = "16.0.0";
+  pyproject = true;
+
+  # No tags on GitHub
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-Lh37tKEYFUrib3BxBCalKjZLkmyRkfdkYB9ajLEnYfc=";
+  };
+
+  build-system = [ setuptools ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  # The pypi archive does not contain the tests.
+  # NOTE: one should review this for each future update.
+  doCheck = false;
+
+  pythonImportsCheck = [ "pyunormalize" ];
+
+  meta = {
+    description = "Unicode normalization forms (NFC, NFKC, NFD, NFKD) independent of the Python core Unicode database";
+    homepage = "https://github.com/mlodewijck/pyunormalize";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ hellwolf ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 57e70a20c110..59f2aaca1845 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10843,6 +10843,8 @@ self: super: with self; {
 
   pyunpack = callPackage ../development/python-modules/pyunpack { };
 
+  pyunormalize = callPackage ../development/python-modules/pyunormalize { };
+
   pyutil = callPackage ../development/python-modules/pyutil { };
 
   pyzbar = callPackage ../development/python-modules/pyzbar { };
