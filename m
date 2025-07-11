From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.pymetasploit3: init at 1.0.6
Date: Fri, 11 Jul 2025 10:01:32 +0000
Message-ID: <424279.patch.8d380afd16c7@nixpkgs.nixlore.dev>
In-Reply-To: <424279@nixpkgs.nixlore.dev>
References: <424279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424279/commits/8d380afd16c786609742986f967dc92c170d77cc
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Library for Metasploit framework

https://pypi.org/project/pymetasploit3/
---
 .../python-modules/pymetasploit3/default.nix  | 44 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/python-modules/pymetasploit3/default.nix

diff --git a/pkgs/development/python-modules/pymetasploit3/default.nix b/pkgs/development/python-modules/pymetasploit3/default.nix
new file mode 100644
index 000000000000..eb26c25594f3
--- /dev/null
+++ b/pkgs/development/python-modules/pymetasploit3/default.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  msgpack,
+  pytestCheckHook,
+  requests,
+  retry,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "pymetasploit3";
+  version = "1.0.6";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-y4YBQo6va+/NEuE+CWeueo0aEIHEnEZYBr1WH90qHxQ=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    msgpack
+    requests
+    retry
+  ];
+
+  # No tests available on PyPI
+  doCheck = false;
+
+  pythonImportsCheck = [ "pymetasploit3" ];
+
+  meta = {
+    description = "Library for Metasploit framework";
+    homepage = "https://pypi.org/project/pymetasploit3/";
+    license = with lib.licenses; [
+      gpl2Only
+      mit
+    ];
+    maintainers = with lib.maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 98a11e205415..962212f6326d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13132,6 +13132,8 @@ self: super: with self; {
 
   pymetar = callPackage ../development/python-modules/pymetar { };
 
+  pymetasploit3 = callPackage ../development/python-modules/pymetasploit3 { };
+
   pymeteireann = callPackage ../development/python-modules/pymeteireann { };
 
   pymeteoclimatic = callPackage ../development/python-modules/pymeteoclimatic { };
