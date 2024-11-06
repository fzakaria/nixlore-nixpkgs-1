From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python312Packages.bidsschematools: init at 0.11.3
Date: Wed, 06 Nov 2024 01:35:54 +0000
Message-ID: <353943.patch.833eebc021af@nixpkgs.nixlore.dev>
In-Reply-To: <353943@nixpkgs.nixlore.dev>
References: <353943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353943/commits/833eebc021af388fd917d74bb68bb6c76c6caa96
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../bidsschematools/default.nix               | 45 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/bidsschematools/default.nix

diff --git a/pkgs/development/python-modules/bidsschematools/default.nix b/pkgs/development/python-modules/bidsschematools/default.nix
new file mode 100644
index 000000000000..c27bbfd85f3d
--- /dev/null
+++ b/pkgs/development/python-modules/bidsschematools/default.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  buildPythonPackage,
+  pythonOlder,
+  fetchPypi,
+  setuptools,
+  click,
+  pyyaml,
+  jsonschema,
+}:
+
+buildPythonPackage rec {
+  pname = "bidsschematools";
+  version = "0.11.3";
+  pyproject = true;
+
+  disabled = pythonOlder "3.9";
+
+  src = fetchPypi {
+    pname = "bidsschematools";
+    inherit version;
+    hash = "sha256-GvR3pOXXmdpjH2xdL+trhLW6ZdsTpEWUdNUlVQ4gFXo=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    click
+    pyyaml
+    jsonschema
+  ];
+
+  pythonImportsCheck = [
+    "bidsschematools"
+  ];
+
+  meta = {
+    description = "Python tools for working with the BIDS schema";
+    homepage = "https://github.com/bids-standard/bids-specification/tree/master/tools/schemacode";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ wegank ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6f9e572d92a3..f0ef277cf7b7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1601,6 +1601,8 @@ self: super: with self; {
 
   bids-validator = callPackage ../development/python-modules/bids-validator { };
 
+  bidsschematools = callPackage ../development/python-modules/bidsschematools { };
+
   biliass = callPackage ../development/python-modules/biliass { };
 
   bilibili-api-python = callPackage ../development/python-modules/bilibili-api-python { };
