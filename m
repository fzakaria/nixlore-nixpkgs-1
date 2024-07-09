From: "Andrei Lapshin" <alapshin@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.beancount-plugin-utils: init at 0.0.4
Date: Tue, 09 Jul 2024 18:04:25 +0000
Message-ID: <325902.patch.9cdb9a699879@nixpkgs.nixlore.dev>
In-Reply-To: <325902@nixpkgs.nixlore.dev>
References: <325902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325902/commits/9cdb9a69987984af967beae0c120c71f2c4bc1b4
X-GitHub-Login: alapshin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../beancount-plugin-utils/default.nix        | 44 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/python-modules/beancount-plugin-utils/default.nix

diff --git a/pkgs/development/python-modules/beancount-plugin-utils/default.nix b/pkgs/development/python-modules/beancount-plugin-utils/default.nix
new file mode 100644
index 000000000000..01fb3178182c
--- /dev/null
+++ b/pkgs/development/python-modules/beancount-plugin-utils/default.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  beancount,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pytest-bdd,
+  pytestCheckHook,
+  regex,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "beancount-plugin-utils";
+  version = "0.0.4";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Akuukis";
+    repo = "beancount_plugin_utils";
+    rev = "v${version}";
+    hash = "sha256-oyfL2K/sS4zZ7cq1P36h0dTcW1m5GUyQ9+IyZGfpb2E=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ beancount ];
+
+  nativeCheckInputs = [
+    pytest-bdd
+    pytestCheckHook
+    regex
+  ];
+
+  pytestFlagsArray = [ "--fixtures tests/" ];
+
+  pythonImportsCheck = [ "beancount" ];
+
+  meta = with lib; {
+    homepage = "https://github.com/Akuukis/beancount_plugin_utils";
+    description = "Utils for beancount plugin writers - BeancountError, mark, metaset, etc";
+    license = licenses.agpl3Only;
+    maintainers = with maintainers; [ alapshin ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e97f3474650c..88e9be70043a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1559,6 +1559,8 @@ self: super: with self; {
 
   beancount-docverif = callPackage ../development/python-modules/beancount-docverif { };
 
+  beancount-plugin-utils = callPackage ../development/python-modules/beancount-plugin-utils { };
+
   beanhub-cli = callPackage ../development/python-modules/beanhub-cli { };
 
   beanhub-extract = callPackage ../development/python-modules/beanhub-extract { };
