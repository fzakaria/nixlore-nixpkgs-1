From: "jayrovacsek" <jay@rovacsek.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/45] python3Packages.libfwnt-python: init at 20240415
Date: Mon, 29 Apr 2024 12:59:41 +0000
Message-ID: <307751.patch.08db3a3f6576@nixpkgs.nixlore.dev>
In-Reply-To: <307751@nixpkgs.nixlore.dev>
References: <307751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307751/commits/08db3a3f6576ce08ee1646a711df54bd7b827084
X-GitHub-Login: JayRovacsek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/libfwnt-python/default.nix | 33 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/development/python-modules/libfwnt-python/default.nix

diff --git a/pkgs/development/python-modules/libfwnt-python/default.nix b/pkgs/development/python-modules/libfwnt-python/default.nix
new file mode 100644
index 000000000000..786e2c5241d7
--- /dev/null
+++ b/pkgs/development/python-modules/libfwnt-python/default.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  pythonOlder,
+  setuptools,
+  ...
+}:
+buildPythonPackage rec {
+  pname = "libfwnt-python";
+  version = "20240415";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-tDdndZKwW2ymR8Gh2AMUki+mXrb4JaxTByY/+Q0+JJM=";
+  };
+
+  build-system = [ setuptools ];
+
+  disabled = pythonOlder "3.7";
+
+  pythonImportsCheck = [ "pyfwnt" ];
+
+  meta = with lib; {
+    changelog = "https://github.com/libyal/libfwnt/releases/tag/${version}";
+    description = "Python bindings module for libfwnt";
+    downloadPage = "https://github.com/libyal/libfwnt/releases";
+    homepage = "https://github.com/libyal/libfwnt";
+    license = licenses.lgpl3Plus;
+    maintainers = [ maintainers.jayrovacsek ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 34829548cdcd..469a611171f8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6649,6 +6649,8 @@ self: super: with self; {
 
   libfvde-python = callPackage ../development/python-modules/libfvde-python { };
 
+  libfwnt-python = callPackage ../development/python-modules/libfwnt-python { };
+
   libgpiod = callPackage ../development/python-modules/libgpiod {
     inherit (pkgs) libgpiod;
   };
