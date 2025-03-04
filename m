From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] python312Packages.dvc-webhdfs: init at 3.1.0
Date: Tue, 04 Mar 2025 07:54:24 +0000
Message-ID: <386940.patch.71dc2f1520ce@nixpkgs.nixlore.dev>
In-Reply-To: <386940@nixpkgs.nixlore.dev>
References: <386940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386940/commits/71dc2f1520cefc23c3f36b44c76dacf717235b38
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Webhdfs plugin for dvc

https://pypi.org/project/dvc-webhdfs/
---
 .../python-modules/dvc-webhdfs/default.nix    | 51 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 53 insertions(+)
 create mode 100644 pkgs/development/python-modules/dvc-webhdfs/default.nix

diff --git a/pkgs/development/python-modules/dvc-webhdfs/default.nix b/pkgs/development/python-modules/dvc-webhdfs/default.nix
new file mode 100644
index 000000000000..dca09753e56b
--- /dev/null
+++ b/pkgs/development/python-modules/dvc-webhdfs/default.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  buildPythonPackage,
+  dvc-objects,
+  fetchPypi,
+  fsspec,
+  pythonOlder,
+  requests-kerberos,
+  setuptools-scm,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "dvc-webhdfs";
+  version = "3.1.0";
+  pyproject = true;
+
+  disabled = pythonOlder "3.9";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-bolIQ9Fc52agXGFt7anZvDYSSOk7+eozi5lublHqD+o=";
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
+    fsspec
+  ];
+
+  optional-dependencies = {
+    kerberos = [ requests-kerberos ];
+  };
+
+  # Circular dependency
+  # pythonImportsCheck = [ "dvc_webhdfs" ];
+
+  meta = {
+    description = "Webhdfs plugin for dvc";
+    homepage = "https://pypi.org/project/dvc-webhdfs/";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 36d52a31f784..e4eb7003f2c6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4054,6 +4054,8 @@ self: super: with self; {
 
   dvc-webdav = callPackage ../development/python-modules/dvc-webdav {  };
 
+  dvc-webhdfs = callPackage ../development/python-modules/dvc-webhdfs {  };
+
   dvclive = callPackage ../development/python-modules/dvclive {  };
 
   dwdwfsapi = callPackage ../development/python-modules/dwdwfsapi { };
