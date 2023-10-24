From: "Christoph Honal" <christoph.honal@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] pythonPackages.libusb-package: init at 1.0.26.2
Date: Tue, 24 Oct 2023 12:48:17 +0000
Message-ID: <263132.patch.a80fd73f3be9@nixpkgs.nixlore.dev>
In-Reply-To: <263132@nixpkgs.nixlore.dev>
References: <263132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263132/commits/a80fd73f3be97a79edfcb09dc5901b4d20005c67
X-GitHub-Login: vBruegge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/libusb-package/default.nix | 71 +++++++++++++++++++
 .../libusb-package/fix-pytest.patch           | 20 ++++++
 .../python-modules/libusb-package/setup.py    |  6 ++
 pkgs/top-level/python-packages.nix            |  4 ++
 4 files changed, 101 insertions(+)
 create mode 100644 pkgs/development/python-modules/libusb-package/default.nix
 create mode 100644 pkgs/development/python-modules/libusb-package/fix-pytest.patch
 create mode 100644 pkgs/development/python-modules/libusb-package/setup.py

diff --git a/pkgs/development/python-modules/libusb-package/default.nix b/pkgs/development/python-modules/libusb-package/default.nix
new file mode 100644
index 000000000000..17fa979a5f05
--- /dev/null
+++ b/pkgs/development/python-modules/libusb-package/default.nix
@@ -0,0 +1,71 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, libusb1
+, pytestCheckHook
+, python
+, pythonOlder
+, setuptools-scm
+, importlib-resources
+, pyusb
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
+    maintainers = with maintainers; [ vbruegge stargate01 ];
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
index 469f7539c664..15fa274e9185 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6242,6 +6242,10 @@ self: super: with self; {
 
   libtorrent-rasterbar = (toPythonModule (pkgs.libtorrent-rasterbar.override { inherit python; })).python;
 
+  libusb-package = callPackage ../development/python-modules/libusb-package {
+    inherit (pkgs) libusb1;
+  };
+
   libusb1 = callPackage ../development/python-modules/libusb1 {
     inherit (pkgs) libusb1;
   };
