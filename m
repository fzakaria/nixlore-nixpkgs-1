From: "Christoph Honal" <christoph.honal@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] pythonPackages.libusb-package: init at 1.0.26.2
Date: Fri, 04 Oct 2024 11:50:52 +0000
Message-ID: <346413.patch.28f2515668c4@nixpkgs.nixlore.dev>
In-Reply-To: <346413@nixpkgs.nixlore.dev>
References: <346413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346413/commits/28f2515668c43b7f6970fe80d2cffb5048376c3c
X-GitHub-Login: vBruegge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/libusb-package/default.nix | 75 +++++++++++++++++++
 .../libusb-package/fix-pytest.patch           | 20 +++++
 .../python-modules/libusb-package/setup.py    |  6 ++
 pkgs/top-level/python-packages.nix            |  4 +
 4 files changed, 105 insertions(+)
 create mode 100644 pkgs/development/python-modules/libusb-package/default.nix
 create mode 100644 pkgs/development/python-modules/libusb-package/fix-pytest.patch
 create mode 100644 pkgs/development/python-modules/libusb-package/setup.py

diff --git a/pkgs/development/python-modules/libusb-package/default.nix b/pkgs/development/python-modules/libusb-package/default.nix
new file mode 100644
index 000000000000..b587fc701df9
--- /dev/null
+++ b/pkgs/development/python-modules/libusb-package/default.nix
@@ -0,0 +1,75 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  libusb1,
+  pytestCheckHook,
+  python,
+  pythonOlder,
+  setuptools-scm,
+  importlib-resources,
+  pyusb,
+}:
+
+buildPythonPackage rec {
+  pname = "libusb-package";
+  version = "1.0.26.2";
+  format = "setuptools";
+  disabled = pythonOlder "3.7";
+
+  src = fetchFromGitHub {
+    owner = "pyocd";
+    repo = "libusb-package";
+    rev = "v${version}";
+    hash = "sha256-bM+v3eeQQHiBKsFky51KdDYlRjFzykQFkuFKkluqkjY=";
+  };
+
+  patches = [ ./fix-pytest.patch ];
+
+  # Replace the setup to not build libusb
+  postPatch = ''
+    cp -f ${./setup.py} setup.py
+  '';
+
+  SETUPTOOLS_SCM_PRETEND_VERSION = version;
+  buildInputs = [
+    setuptools-scm
+  ];
+
+  propagatedBuildInputs = [
+    importlib-resources
+  ];
+
+  propagatedNativeBuildInputs = [
+    libusb1
+  ];
+
+  # Symlink the system libusb instead of building it
+  postInstall = ''
+    ln -fs "${libusb1}/lib/libusb-1.0.so" "$out/${python.sitePackages}/libusb_package/libusb-1.0.so"
+  '';
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    libusb1
+  ];
+
+  checkInputs = [
+    pyusb
+  ];
+
+  pytestFlagsArray = [ "test.py" ];
+
+  pythonImportsCheck = [ "libusb_package" ];
+
+  meta = with lib; {
+    homepage = "https://github.com/pyocd/libusb-package";
+    description = "Packaged libusb shared libraries for Python";
+    license = licenses.asl20;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [
+      vbruegge
+      stargate01
+    ];
+  };
+}
diff --git a/pkgs/development/python-modules/libusb-package/fix-pytest.patch b/pkgs/development/python-modules/libusb-package/fix-pytest.patch
new file mode 100644
index 000000000000..d5b4e801e9e4
--- /dev/null
+++ b/pkgs/development/python-modules/libusb-package/fix-pytest.patch
@@ -0,0 +1,20 @@
+diff --git a/test.py b/test.py
+index 93d2603e0440..078246bee35e 100644
+--- a/test.py
++++ b/test.py
+@@ -5,7 +5,7 @@ import libusb_package
+ import usb.core
+ import usb.backend.libusb1
+ 
+-def main():
++def test_main():
+     # Test get_library_path().
+     path = libusb_package.get_library_path()
+     print(f"Path to included library: {path}")
+@@ -29,6 +29,4 @@ def main():
+         except Exception as err:
+             print(f"{dev.idVendor:04x}:{dev.idProduct:04x}: error reading strings ({err})")
+ 
+-if __name__ == "__main__":
+-    main()
+ 
diff --git a/pkgs/development/python-modules/libusb-package/setup.py b/pkgs/development/python-modules/libusb-package/setup.py
new file mode 100644
index 000000000000..b19a8385ff73
--- /dev/null
+++ b/pkgs/development/python-modules/libusb-package/setup.py
@@ -0,0 +1,6 @@
+from setuptools import setup
+
+setup(
+   name='libusb_package',
+   packages=['libusb_package']
+)
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index eb1a12c33f6a..ec91175a2b11 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7297,6 +7297,10 @@ self: super: with self; {
 
   libtorrent-rasterbar = (toPythonModule (pkgs.libtorrent-rasterbar.override { python3 = python; })).python;
 
+  libusb-package = callPackage ../development/python-modules/libusb-package {
+    inherit (pkgs) libusb1;
+  };
+
   libusb1 = callPackage ../development/python-modules/libusb1 {
     inherit (pkgs) libusb1;
   };
