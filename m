From: "Ivan Mincik" <ivan.mincik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qgis: fix sip and pyqt5-sip compatibility
Date: Fri, 15 Dec 2023 09:35:58 +0000
Message-ID: <274408.patch.86a1ba7ba1c5@nixpkgs.nixlore.dev>
In-Reply-To: <274408@nixpkgs.nixlore.dev>
References: <274408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274408/commits/86a1ba7ba1c5bb2c4c3efcf02debfc00424cb652
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/gis/qgis/pyqt5-sip.nix     | 31 ++++++++++++++++++++
 pkgs/applications/gis/qgis/unwrapped-ltr.nix |  4 ++-
 pkgs/applications/gis/qgis/unwrapped.nix     |  3 ++
 3 files changed, 37 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/applications/gis/qgis/pyqt5-sip.nix

diff --git a/pkgs/applications/gis/qgis/pyqt5-sip.nix b/pkgs/applications/gis/qgis/pyqt5-sip.nix
new file mode 100644
index 000000000000..899ef4954445
--- /dev/null
+++ b/pkgs/applications/gis/qgis/pyqt5-sip.nix
@@ -0,0 +1,31 @@
+# FIX sip and pyqt5_sip compatibility. See: https://github.com/NixOS/nixpkgs/issues/273561
+# Remove this fix in NixOS 24.05.
+
+{ lib
+, buildPythonPackage
+, fetchPypi
+}:
+
+buildPythonPackage rec {
+  pname = "pyqt5-sip";
+  version = "12.12.1";
+
+  src = fetchPypi {
+    pname = "PyQt5_sip";
+    inherit version;
+    hash = "sha256-j9xuAUir0S2Xeh04KOe3mq6VjoPGy1ra5hSRbYiKaxA=";
+  };
+
+  # There is no test code and the check phase fails with:
+  # > error: could not create 'PyQt5/sip.cpython-38-x86_64-linux-gnu.so': No such file or directory
+  doCheck = false;
+  pythonImportsCheck = ["PyQt5.sip"];
+
+  meta = with lib; {
+    description = "Python bindings for Qt5";
+    homepage    = "https://www.riverbankcomputing.com/software/sip/";
+    license     = licenses.gpl3Only;
+    platforms   = platforms.mesaPlatforms;
+    maintainers = with maintainers; [ sander ];
+  };
+}
diff --git a/pkgs/applications/gis/qgis/unwrapped-ltr.nix b/pkgs/applications/gis/qgis/unwrapped-ltr.nix
index ba587bb76365..a7341be2bffd 100644
--- a/pkgs/applications/gis/qgis/unwrapped-ltr.nix
+++ b/pkgs/applications/gis/qgis/unwrapped-ltr.nix
@@ -46,11 +46,13 @@
 }:
 
 let
-
   py = python3.override {
     packageOverrides = self: super: {
       pyqt5 = super.pyqt5.override {
         withLocation = true;
+        # FIX sip and pyqt5_sip compatibility. See: https://github.com/NixOS/nixpkgs/issues/273561
+        # Remove this fix in NixOS 24.05.
+        pyqt5_sip = python3.pkgs.callPackage ./pyqt5-sip.nix { };
       };
     };
   };
diff --git a/pkgs/applications/gis/qgis/unwrapped.nix b/pkgs/applications/gis/qgis/unwrapped.nix
index 8bc888bca918..33b0aa7e20a8 100644
--- a/pkgs/applications/gis/qgis/unwrapped.nix
+++ b/pkgs/applications/gis/qgis/unwrapped.nix
@@ -52,6 +52,9 @@ let
     packageOverrides = self: super: {
       pyqt5 = super.pyqt5.override {
         withLocation = true;
+        # FIX sip and pyqt5_sip compatibility. See: https://github.com/NixOS/nixpkgs/issues/273561
+        # Remove this fix in NixOS 24.05.
+        pyqt5_sip = python3.pkgs.callPackage ./pyqt5-sip.nix { };
       };
     };
   };
