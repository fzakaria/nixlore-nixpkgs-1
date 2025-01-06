From: "Andrei Lapshin" <alapshin@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] python313Package.beangulp: init at 0.2.0
Date: Mon, 06 Jan 2025 20:10:22 +0000
Message-ID: <371541.patch.ec096a0f4190@nixpkgs.nixlore.dev>
In-Reply-To: <371541@nixpkgs.nixlore.dev>
References: <371541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371541/commits/ec096a0f4190353749011a8036d2a30d9371d36a
X-GitHub-Login: alapshin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/beangulp/default.nix       | 58 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 60 insertions(+)
 create mode 100644 pkgs/development/python-modules/beangulp/default.nix

diff --git a/pkgs/development/python-modules/beangulp/default.nix b/pkgs/development/python-modules/beangulp/default.nix
new file mode 100644
index 000000000000..6299ca35159a
--- /dev/null
+++ b/pkgs/development/python-modules/beangulp/default.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  beancount,
+  beautifulsoup4,
+  buildPythonPackage,
+  chardet,
+  click,
+  fetchFromGitHub,
+  lxml,
+  petl,
+  python-magic,
+  pytestCheckHook,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "beangulp";
+  version = "0.2.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "beancount";
+    repo = "beangulp";
+    tag = "v${version}";
+    hash = "sha256-h7xLHwEyS+tOI7v6Erp12VfVnxOf4930++zghhC3in4=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    beancount
+    beautifulsoup4
+    chardet
+    click
+    lxml
+    python-magic
+  ];
+
+  nativeCheckInputs = [
+    petl
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [
+    "beangulp"
+  ];
+
+  meta = {
+    homepage = "https://github.com/beancount/beangulp";
+    description = "Importers framework for Beancount";
+    longDescription = ''
+      Beangulp provides a framework for importing transactions into a Beancoount
+      ledger from account statements and other documents and for managing documents.
+    '';
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [ alapshin ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7522087f2c5f..dddc5a4f5e0a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1597,6 +1597,8 @@ self: super: with self; {
 
   beancount-plugin-utils = callPackage ../development/python-modules/beancount-plugin-utils { };
 
+  beangulp = callPackage ../development/python-modules/beangulp { };
+
   beanhub-cli = callPackage ../development/python-modules/beanhub-cli { };
 
   beanhub-extract = callPackage ../development/python-modules/beanhub-extract { };
