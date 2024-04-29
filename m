From: "jayrovacsek" <jay@rovacsek.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/45] python3Packages.libfsntfs-python: init at 20240119
Date: Mon, 29 Apr 2024 12:59:38 +0000
Message-ID: <307751.patch.18c78ff39188@nixpkgs.nixlore.dev>
In-Reply-To: <307751@nixpkgs.nixlore.dev>
References: <307751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307751/commits/18c78ff3918899a049a902adf31261208bd329cc
X-GitHub-Login: JayRovacsek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libfsntfs-python/default.nix              | 33 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/development/python-modules/libfsntfs-python/default.nix

diff --git a/pkgs/development/python-modules/libfsntfs-python/default.nix b/pkgs/development/python-modules/libfsntfs-python/default.nix
new file mode 100644
index 000000000000..76e994bec633
--- /dev/null
+++ b/pkgs/development/python-modules/libfsntfs-python/default.nix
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
+  pname = "libfsntfs-python";
+  version = "20240119";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-Ts400b8VQpDLHlGJvHokUsHiS/OhGTtB27Sn2foqAUY=";
+  };
+
+  build-system = [ setuptools ];
+
+  disabled = pythonOlder "3.7";
+
+  pythonImportsCheck = [ "pyfsntfs" ];
+
+  meta = with lib; {
+    changelog = "https://github.com/libyal/libfsntfs/releases/tag/${version}";
+    description = "Python bindings module for libfsntfs";
+    homepage = "https://github.com/libyal/libfsntfs";
+    downloadPage = "https://github.com/libyal/libfsntfs/releases";
+    license = licenses.lgpl3Plus;
+    maintainers = [ maintainers.jayrovacsek ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index aa345d00ca8e..dc0e0a1f93ff 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6643,6 +6643,8 @@ self: super: with self; {
 
   libfshfs-python = callPackage ../development/python-modules/libfshfs-python { };
 
+  libfsntfs-python = callPackage ../development/python-modules/libfsntfs-python { };
+
   libgpiod = callPackage ../development/python-modules/libgpiod {
     inherit (pkgs) libgpiod;
   };
