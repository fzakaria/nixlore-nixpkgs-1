From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] python312Packages.lazr-config: refactor
Date: Sat, 11 Jan 2025 08:00:08 +0000
Message-ID: <372858.patch.3521f95be742@nixpkgs.nixlore.dev>
In-Reply-To: <372858@nixpkgs.nixlore.dev>
References: <372858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372858/commits/3521f95be7428d87b577cd0d6c451829507f5027
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/lazr-config/default.nix    | 47 +++++++++++++++++++
 .../python-modules/lazr/config.nix            | 47 -------------------
 pkgs/top-level/python-packages.nix            |  2 +-
 3 files changed, 48 insertions(+), 48 deletions(-)
 create mode 100644 pkgs/development/python-modules/lazr-config/default.nix
 delete mode 100644 pkgs/development/python-modules/lazr/config.nix

diff --git a/pkgs/development/python-modules/lazr-config/default.nix b/pkgs/development/python-modules/lazr-config/default.nix
new file mode 100644
index 000000000000..acde7d6b1c34
--- /dev/null
+++ b/pkgs/development/python-modules/lazr-config/default.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchgit,
+  setuptools,
+  lazr-delegates,
+  zope-interface,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "lazr-config";
+  version = "3.1";
+  pyproject = true;
+
+  src = fetchgit {
+    url = "https://git.launchpad.net/lazr.config";
+    rev = "3c659114e8e947fbd46954336f5577351d786de9";
+    hash = "sha256-eYJY4JRoqTMG4j1jyiYrI8xEKdJ+wQYVVU/6OqVIodk=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    lazr-delegates
+    zope-interface
+  ];
+
+  pythonImportsCheck = [ "lazr.config" ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  # change the directory to avoid a namespace-related problem
+  # ModuleNotFoundError: No module named 'lazr.delegates'
+  preCheck = ''
+    cd $out
+  '';
+
+  pythonNamespaces = [ "lazr" ];
+
+  meta = {
+    description = "Create configuration schemas, and process and validate configurations";
+    homepage = "https://launchpad.net/lazr.config";
+    changelog = "https://git.launchpad.net/lazr.config/tree/NEWS.rst?h=${version}";
+    license = lib.licenses.lgpl3Only;
+  };
+}
diff --git a/pkgs/development/python-modules/lazr/config.nix b/pkgs/development/python-modules/lazr/config.nix
deleted file mode 100644
index 5530bf290155..000000000000
--- a/pkgs/development/python-modules/lazr/config.nix
+++ /dev/null
@@ -1,47 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchgit,
-  setuptools,
-  lazr-delegates,
-  zope-interface,
-  pytestCheckHook,
-}:
-
-buildPythonPackage rec {
-  pname = "lazr-config";
-  version = "3.1";
-  pyproject = true;
-
-  src = fetchgit {
-    url = "https://git.launchpad.net/lazr.config";
-    rev = "3c659114e8e947fbd46954336f5577351d786de9";
-    hash = "sha256-eYJY4JRoqTMG4j1jyiYrI8xEKdJ+wQYVVU/6OqVIodk=";
-  };
-
-  nativeBuildInputs = [ setuptools ];
-
-  propagatedBuildInputs = [
-    lazr-delegates
-    zope-interface
-  ];
-
-  pythonImportsCheck = [ "lazr.config" ];
-
-  nativeCheckInputs = [ pytestCheckHook ];
-
-  # change the directory to avoid a namespace-related problem
-  # ModuleNotFoundError: No module named 'lazr.delegates'
-  preCheck = ''
-    cd $out
-  '';
-
-  pythonNamespaces = [ "lazr" ];
-
-  meta = with lib; {
-    description = "Create configuration schemas, and process and validate configurations";
-    homepage = "https://launchpad.net/lazr.config";
-    changelog = "https://git.launchpad.net/lazr.config/tree/NEWS.rst?h=${version}";
-    license = licenses.lgpl3Only;
-  };
-}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6401fa0b5ef3..de8b25b2ab39 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7149,7 +7149,7 @@ self: super: with self; {
 
   layoutparser = callPackage ../development/python-modules/layoutparser { };
 
-  lazr-config = callPackage ../development/python-modules/lazr/config.nix { };
+  lazr-config = callPackage ../development/python-modules/lazr-config { };
 
   lazr-delegates = callPackage ../development/python-modules/lazr-delegates { };
 
