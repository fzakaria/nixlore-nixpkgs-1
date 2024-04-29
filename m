From: "jayrovacsek" <jay@rovacsek.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 44/45] python3Packages.dfvfs: init at 20240115
Date: Mon, 29 Apr 2024 13:00:03 +0000
Message-ID: <307751.patch.6e292e54b7da@nixpkgs.nixlore.dev>
In-Reply-To: <307751@nixpkgs.nixlore.dev>
References: <307751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307751/commits/6e292e54b7da98b8501a1e7fc61178f245caba0e
X-GitHub-Login: JayRovacsek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/dfvfs/default.nix          | 112 ++++++++++++++++++
 .../dfvfs/no-xattr-dependency.patch           |  21 ++++
 pkgs/top-level/python-packages.nix            |   2 +
 3 files changed, 135 insertions(+)
 create mode 100644 pkgs/development/python-modules/dfvfs/default.nix
 create mode 100644 pkgs/development/python-modules/dfvfs/no-xattr-dependency.patch

diff --git a/pkgs/development/python-modules/dfvfs/default.nix b/pkgs/development/python-modules/dfvfs/default.nix
new file mode 100644
index 000000000000..aa50f5cc4407
--- /dev/null
+++ b/pkgs/development/python-modules/dfvfs/default.nix
@@ -0,0 +1,112 @@
+{
+  lib,
+  attr,
+  buildPythonPackage,
+  cffi,
+  dfdatetime,
+  dtfabric,
+  fetchPypi,
+  libbde-python,
+  libcaes-python,
+  libewf-python,
+  libfcrypto-python,
+  libfsapfs-python,
+  libfsext-python,
+  libfsfat-python,
+  libfshfs-python,
+  libfsntfs-python,
+  libfsxfs-python,
+  libfvde-python,
+  libfwnt-python,
+  libluksde-python,
+  libmodi-python,
+  libphdi-python,
+  libqcow-python,
+  libsigscan-python,
+  libsmdev-python,
+  libsmraw-python,
+  libvhdi-python,
+  libvmdk-python,
+  libvsapm-python,
+  libvsgpt-python,
+  libvshadow-python,
+  libvslvm-python,
+  pythonOlder,
+  pytsk3,
+  pyxattr,
+  pyyaml,
+  setuptools,
+  stdenv,
+  ...
+}:
+buildPythonPackage rec {
+  pname = "dfvfs";
+  version = "20240115";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-FkOB26OdxD9j82oaQFqtGYxKdjGQRLZNCFDq7dOKt7s=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    cffi
+    dfdatetime
+    dtfabric
+    libbde-python
+    libcaes-python
+    libewf-python
+    libfcrypto-python
+    libfsapfs-python
+    libfsext-python
+    libfsfat-python
+    libfshfs-python
+    libfsntfs-python
+    libfsxfs-python
+    libfvde-python
+    libfwnt-python
+    libluksde-python
+    libmodi-python
+    libphdi-python
+    libqcow-python
+    libsigscan-python
+    libsmdev-python
+    libsmraw-python
+    libvhdi-python
+    libvmdk-python
+    libvsapm-python
+    libvsgpt-python
+    libvshadow-python
+    libvslvm-python
+    pytsk3
+    # This is required to support the darwin architecture for pyxattr
+    (pyxattr.overrideAttrs (old: rec {
+      buildInputs = lib.optional stdenv.isLinux attr;
+      meta.platforms = old.meta.platforms ++ [
+        "aarch64-darwin"
+        "x86_64-darwin"
+      ];
+      hardeningDisable = lib.optional stdenv.isDarwin "strictoverflow";
+    }))
+    pyyaml
+  ];
+
+  disabled = pythonOlder "3.8";
+
+  # This is required only as the build process incorrectly assumes xattr
+  # is not installed, despite it being included in dependencies.
+  patches = [ ./no-xattr-dependency.patch ];
+
+  pythonImportsCheck = [ pname ];
+
+  meta = with lib; {
+    changelog = "https://github.com/log2timeline/dfvfs/releases/tag/${version}";
+    description = "dfVFS, or Digital Forensics Virtual File System, provides read-only access to file-system objects from various storage media types and file formats. The goal of dfVFS is to provide a generic interface for accessing file-system objects, for which it uses several back-ends that provide the actual implementation of the various storage media types, volume systems and file systems.";
+    downloadPage = "https://github.com/log2timeline/dfvfs/releases";
+    homepage = "https://github.com/log2timeline/dfvfs";
+    license = licenses.asl20;
+    maintainers = [ maintainers.jayrovacsek ];
+  };
+}
diff --git a/pkgs/development/python-modules/dfvfs/no-xattr-dependency.patch b/pkgs/development/python-modules/dfvfs/no-xattr-dependency.patch
new file mode 100644
index 000000000000..8309b5fd904d
--- /dev/null
+++ b/pkgs/development/python-modules/dfvfs/no-xattr-dependency.patch
@@ -0,0 +1,21 @@
+From 3c296e00498e56382fcfa8963df2b8fb9fc97f81 Mon Sep 17 00:00:00 2001
+From: jayrovacsek <jay@rovacsek.com>
+Date: Sat, 6 Apr 2024 07:35:59 +1100
+Subject: [PATCH] no xattr dependency
+
+---
+ requirements.txt | 1 -
+ 1 file changed, 1 deletion(-)
+
+diff --git a/requirements.txt b/requirements.txt
+index af72d9a..0d32e6e 100644
+--- a/requirements.txt
++++ b/requirements.txt
+@@ -28,4 +28,3 @@ libvsgpt-python >= 20211115
+ libvshadow-python >= 20160109
+ libvslvm-python >= 20160109
+ pytsk3 >= 20210419
+-xattr >= 0.7.2 ; platform_system != "Windows"
+-- 
+2.43.2
+
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 34889ae34a50..9e9724d918b3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2968,6 +2968,8 @@ self: super: with self; {
 
   dfdiskcache = callPackage ../development/python-modules/dfdiskcache { };
 
+  dfvfs = callPackage ../development/python-modules/dfvfs { };
+
   dfwinreg = callPackage ../development/python-modules/dfwinreg { };
 
   diagrams = callPackage ../development/python-modules/diagrams { };
