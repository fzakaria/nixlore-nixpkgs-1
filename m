From: "Johannes Fleck" <jfleck@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] python3Packages.phidget22: init at 1.26.20260821
Date: Wed, 07 May 2025 19:22:39 +0000
Message-ID: <405028.patch.7f1c504836fe@nixpkgs.nixlore.dev>
In-Reply-To: <405028@nixpkgs.nixlore.dev>
References: <405028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405028/commits/7f1c504836fee80a02908957b884e98a8061f032
X-GitHub-Login: Bohreromir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../python-modules/phidget22/default.nix      | 37 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/python-modules/phidget22/default.nix

diff --git a/pkgs/development/python-modules/phidget22/default.nix b/pkgs/development/python-modules/phidget22/default.nix
new file mode 100644
index 000000000000..dea2f49ee0a8
--- /dev/null
+++ b/pkgs/development/python-modules/phidget22/default.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  libphidget22,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "phidget22";
+  version = "1.26.20260821";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-UCBU5bFJ72/hjmqfnL9jaCAqA0b2ofnVg2SO0+tUWWU=";
+  };
+
+  postPatch = ''
+    substituteInPlace Phidget22/_phidget_support.py \
+      --replace-fail 'cdll.LoadLibrary("libphidget22.so.0")' \
+                     'cdll.LoadLibrary("${lib.getLib libphidget22}/lib/libphidget22.so.0")'
+  '';
+
+  build-system = [ setuptools ];
+
+  pythonImportsCheck = [ "Phidget22" ];
+
+  meta = {
+    description = "Python bindings to the native C library for Phidget devices";
+    homepage = "https://www.phidgets.com/docs/Language_-_Python";
+    changelog = "https://www.phidgets.com/?view=changelog";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ bohreromir ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index fc262b211880..4812e6522c41 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13782,6 +13782,8 @@ self: super: with self; {
 
   phe = callPackage ../development/python-modules/phe { };
 
+  phidget22 = callPackage ../development/python-modules/phidget22 { };
+
   phik = callPackage ../development/python-modules/phik { };
 
   philipstv = callPackage ../development/python-modules/philipstv { };
