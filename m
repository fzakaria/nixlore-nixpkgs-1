From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] python313Packages.dvc-webdav: init at 3.0.0
Date: Tue, 04 Mar 2025 07:54:22 +0000
Message-ID: <386940.patch.c493d93f9eea@nixpkgs.nixlore.dev>
In-Reply-To: <386940@nixpkgs.nixlore.dev>
References: <386940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386940/commits/c493d93f9eeaa176e89e7dc7f357ffa40ac92ffd
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Webdav plugin for dvc

https://pypi.org/project/dvc-webdav/
---
 .../python-modules/dvc-webdav/default.nix     | 46 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/development/python-modules/dvc-webdav/default.nix

diff --git a/pkgs/development/python-modules/dvc-webdav/default.nix b/pkgs/development/python-modules/dvc-webdav/default.nix
new file mode 100644
index 000000000000..876904dc6b2e
--- /dev/null
+++ b/pkgs/development/python-modules/dvc-webdav/default.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  buildPythonPackage,
+  dvc-objects,
+  fetchPypi,
+  pythonOlder,
+  setuptools-scm,
+  setuptools,
+  webdav4,
+}:
+
+buildPythonPackage rec {
+  pname = "dvc-webdav";
+  version = "3.0.0";
+  pyproject = true;
+
+  disabled = pythonOlder "3.9";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-Zefu8uvINBWo3b3LV5vyGaN5fGfnpi1FaMXILeK2pQg=";
+  };
+
+  # Prevent circular dependency
+  pythonRemoveDeps = [ "dvc" ];
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = [
+    dvc-objects
+    webdav4
+  ];
+
+  # Circular dependency
+  # pythonImportsCheck = [ "dvc_webdav" ];
+
+  meta = {
+    description = "Webdav plugin for dvc";
+    homepage = "https://pypi.org/project/dvc-webdav/";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 755147a1865e..36d52a31f784 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4052,6 +4052,8 @@ self: super: with self; {
 
   dvc-task = callPackage ../development/python-modules/dvc-task {  };
 
+  dvc-webdav = callPackage ../development/python-modules/dvc-webdav {  };
+
   dvclive = callPackage ../development/python-modules/dvclive {  };
 
   dwdwfsapi = callPackage ../development/python-modules/dwdwfsapi { };
