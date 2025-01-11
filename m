From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] python312Packages.lazr-delegates: refactor
Date: Sat, 11 Jan 2025 08:00:06 +0000
Message-ID: <372858.patch.07d8df17c43a@nixpkgs.nixlore.dev>
In-Reply-To: <372858@nixpkgs.nixlore.dev>
References: <372858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372858/commits/07d8df17c43a6784a329db433a909fbd4777cb41
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/lazr-delegates/default.nix | 37 +++++++++++++++++++
 .../python-modules/lazr/delegates.nix         | 37 -------------------
 pkgs/top-level/python-packages.nix            |  2 +-
 3 files changed, 38 insertions(+), 38 deletions(-)
 create mode 100644 pkgs/development/python-modules/lazr-delegates/default.nix
 delete mode 100644 pkgs/development/python-modules/lazr/delegates.nix

diff --git a/pkgs/development/python-modules/lazr-delegates/default.nix b/pkgs/development/python-modules/lazr-delegates/default.nix
new file mode 100644
index 000000000000..a2a922b8ddf2
--- /dev/null
+++ b/pkgs/development/python-modules/lazr-delegates/default.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  zope-interface,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "lazr-delegates";
+  version = "2.1.1";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "lazr_delegates";
+    inherit version;
+    hash = "sha256-rs6yYW5Rtz8yf78SxOwrfXZwy4IL1eT2hRIV+3lsAtw=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ zope-interface ];
+
+  pythonImportsCheck = [ "lazr.delegates" ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonNamespaces = [ "lazr" ];
+
+  meta = {
+    description = "Easily write objects that delegate behavior";
+    homepage = "https://launchpad.net/lazr.delegates";
+    changelog = "https://git.launchpad.net/lazr.delegates/tree/NEWS.rst?h=${version}";
+    license = lib.licenses.lgpl3Only;
+  };
+}
diff --git a/pkgs/development/python-modules/lazr/delegates.nix b/pkgs/development/python-modules/lazr/delegates.nix
deleted file mode 100644
index 22e8de879666..000000000000
--- a/pkgs/development/python-modules/lazr/delegates.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchPypi,
-  setuptools,
-  zope-interface,
-  pytestCheckHook,
-}:
-
-buildPythonPackage rec {
-  pname = "lazr-delegates";
-  version = "2.1.1";
-  pyproject = true;
-
-  src = fetchPypi {
-    pname = "lazr_delegates";
-    inherit version;
-    hash = "sha256-rs6yYW5Rtz8yf78SxOwrfXZwy4IL1eT2hRIV+3lsAtw=";
-  };
-
-  nativeBuildInputs = [ setuptools ];
-
-  propagatedBuildInputs = [ zope-interface ];
-
-  pythonImportsCheck = [ "lazr.delegates" ];
-
-  nativeCheckInputs = [ pytestCheckHook ];
-
-  pythonNamespaces = [ "lazr" ];
-
-  meta = with lib; {
-    description = "Easily write objects that delegate behavior";
-    homepage = "https://launchpad.net/lazr.delegates";
-    changelog = "https://git.launchpad.net/lazr.delegates/tree/NEWS.rst?h=${version}";
-    license = licenses.lgpl3Only;
-  };
-}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index abe85e67370d..6401fa0b5ef3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7151,7 +7151,7 @@ self: super: with self; {
 
   lazr-config = callPackage ../development/python-modules/lazr/config.nix { };
 
-  lazr-delegates = callPackage ../development/python-modules/lazr/delegates.nix { };
+  lazr-delegates = callPackage ../development/python-modules/lazr-delegates { };
 
   lazr-restfulclient = callPackage ../development/python-modules/lazr-restfulclient { };
 
