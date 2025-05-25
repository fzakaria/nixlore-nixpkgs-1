From: "Brian McGillion" <bmg.avoin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] libusb-package: init at 1.0.26.3
Date: Sun, 25 May 2025 16:42:57 +0000
Message-ID: <410846.patch.14918d8f887b@nixpkgs.nixlore.dev>
In-Reply-To: <410846@nixpkgs.nixlore.dev>
References: <410846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410846/commits/14918d8f887b0135a6af32ac3c09bc6e6f3f2ae8
X-GitHub-Login: brianmcgillion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a helper library for usb access from python scripts. It is added
here in support of the cflib (crazyflie library) used to controll the
small crazyflie nano drones.

Signed-off-by: Brian McGillion <bmg.avoin@gmail.com>
---
 .../python-modules/libusb-package/default.nix | 43 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 ++
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/libusb-package/default.nix

diff --git a/pkgs/development/python-modules/libusb-package/default.nix b/pkgs/development/python-modules/libusb-package/default.nix
new file mode 100644
index 000000000000..7cc3d6602712
--- /dev/null
+++ b/pkgs/development/python-modules/libusb-package/default.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  setuptools-scm,
+  tomli,
+  importlib-resources,
+  libusb1,
+}:
+
+buildPythonPackage rec {
+  pname = "libusb-package";
+  version = "1.0.26.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "pyocd";
+    repo = "libusb-package";
+    tag = "v${version}";
+    hash = "sha256-4zTyaidpSlledTcEztWzRgwj43oNV7xWrhMXCE9Qz3k=";
+  };
+
+  build-system = [
+    setuptools
+    setuptools-scm
+    tomli
+  ];
+
+  dependencies = [
+    importlib-resources
+    libusb1
+  ];
+
+  meta = {
+    description = "Python package for simplified libusb distribution and usage with pyOCD";
+    homepage = "https://github.com/pyocd/libusb-package";
+    changelog = "https://github.com/pyocd/libusb-package/releases/tag/v${version}";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.brianmcgillion ];
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c4c9004ae04d..a7a1e6b8d340 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8041,6 +8041,10 @@ self: super: with self; {
   libtorrent-rasterbar =
     (toPythonModule (pkgs.libtorrent-rasterbar.override { python3 = python; })).python;
 
+  libusb-package = callPackage ../development/python-modules/libusb-package {
+    inherit (pkgs) libusb1;
+  };
+
   libusb1 = callPackage ../development/python-modules/libusb1 { inherit (pkgs) libusb1; };
 
   libusbsio = callPackage ../development/python-modules/libusbsio { inherit (pkgs) libusbsio; };
